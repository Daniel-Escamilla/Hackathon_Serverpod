import 'dart:convert';

import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:serverpod/serverpod.dart' hide Message;
import 'package:serverpod_auth_idp_server/providers/email.dart';

/// Sends the email sign-up and password-reset codes through an SMTP server
/// of our own, for a server that is not on Serverpod Cloud.
///
/// Turned on by the `smtpPassword` password (in production, the
/// `SERVERPOD_PASSWORD_smtpPassword` environment variable). The other keys are
/// optional:
///
/// | Key            | Default                  |
/// |----------------|--------------------------|
/// | `smtpHost`     | `smtp.hostinger.com`     |
/// | `smtpPort`     | `465` (implicit TLS)     |
/// | `smtpUsername` | required with a password |
/// | `smtpFrom`     | `smtpUsername`           |
///
/// Like the Cloud sender, it never throws: a failure is logged, so a mail
/// outage neither breaks sign-up nor reveals on password reset whether an
/// account exists.
class SmtpEmailSender {
  SmtpEmailSender._(this._server, this._from, this._appName);

  /// The sender configured from [pod]'s passwords, or `null` when
  /// `smtpPassword` is not set.
  static SmtpEmailSender? fromPasswords(
    Serverpod pod, {
    required String appName,
  }) {
    final password = pod.getPassword('smtpPassword');
    if (password == null || password.isEmpty) return null;
    final username = pod.getPassword('smtpUsername');
    if (username == null || username.isEmpty) {
      throw StateError('smtpPassword is set but smtpUsername is not.');
    }
    final port = int.parse(pod.getPassword('smtpPort') ?? '465');
    final server = SmtpServer(
      pod.getPassword('smtpHost') ?? 'smtp.hostinger.com',
      port: port,
      ssl: port == 465,
      username: username,
      password: password,
    );
    return SmtpEmailSender._(
      server,
      pod.getPassword('smtpFrom') ?? username,
      appName,
    );
  }

  final SmtpServer _server;
  final String _from;
  final String _appName;

  /// The email provider config that sends its codes through this server.
  EmailIdpConfigFromPasswords config() => EmailIdpConfigFromPasswords(
    sendRegistrationVerificationCode:
        (
          session, {
          required email,
          required accountRequestId,
          required verificationCode,
          required transaction,
        }) => _send(
          session,
          to: email,
          subject: 'Your $_appName code: $verificationCode',
          intro: 'Welcome to $_appName! Enter this code to finish signing up:',
          code: verificationCode,
        ),
    sendPasswordResetVerificationCode:
        (
          session, {
          required email,
          required passwordResetRequestId,
          required verificationCode,
          required transaction,
        }) => _send(
          session,
          to: email,
          subject: 'Reset your $_appName password',
          intro: 'Enter this code in $_appName to choose a new password:',
          code: verificationCode,
        ),
  );

  Future<void> _send(
    Session session, {
    required String to,
    required String subject,
    required String intro,
    required String code,
  }) async {
    final ignore = "If you didn't ask for this, you can ignore this email.";
    final message = Message()
      ..from = Address(_from, _appName)
      ..recipients.add(to)
      ..subject = subject
      ..text = '$intro\n\n$code\n\n$ignore\n'
      ..html =
          '<div style="font-family:sans-serif;max-width:420px">'
          '<p>${htmlEscape.convert(intro)}</p>'
          '<p style="font-size:28px;font-weight:bold;letter-spacing:4px">'
          '${htmlEscape.convert(code)}</p>'
          '<p style="color:#777">${htmlEscape.convert(ignore)}</p></div>';
    try {
      await send(message, _server);
    } catch (e, stackTrace) {
      session.log(
        'Failed to send an auth code email to $to over SMTP.',
        level: LogLevel.error,
        exception: e,
        stackTrace: stackTrace,
      );
    }
  }
}
