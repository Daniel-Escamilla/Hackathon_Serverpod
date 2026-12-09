import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../groups/group_endpoint.dart';

/// What a deleted person's old memberships show instead of their name: a
/// neutral mark rather than display text, which belongs to the app.
const deletedMemberName = '—';

/// The signed-in user's own account.
class AccountEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Deletes the signed-in user's account, as Google Play requires an app
  /// with accounts to offer from inside it.
  ///
  /// They first leave their home exactly as "leave" does, so the admin role
  /// passes on. Their membership rows are kept, because the home's history
  /// and the others' balances add up through them, but they no longer say who
  /// it was: no name, no picture, and a random id in place of theirs. Then
  /// the auth user goes, and with it, by cascade, the email account and
  /// password, the Google link and every session and refresh token.
  Future<void> deleteAccount(Session session) async {
    final authUserId = session.authenticated!.authUserId;

    final active = await GroupMember.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId) & t.leftAt.equals(null),
    );
    if (active != null) {
      await GroupEndpoint().leaveGroup(session);
    }

    await session.db.transaction((transaction) async {
      final memberships = await GroupMember.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
        transaction: transaction,
      );
      for (final member in memberships) {
        await GroupMember.db.updateRow(
          session,
          member.copyWith(
            authUserId: const Uuid().v4obj(),
            displayName: deletedMemberName,
            avatarEmoji: null,
            avatarColor: null,
          ),
          transaction: transaction,
        );
      }

      try {
        await const AuthUsers().delete(
          session,
          authUserId: authUserId,
          transaction: transaction,
        );
      } on AuthUserNotFoundException {
        // Nothing left to delete; the memberships above are still scrubbed.
      }
    });

    await session.messages.authenticationRevoked(
      authUserId.uuid,
      RevokedAuthenticationUser(),
    );
  }
}
