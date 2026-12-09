import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:hackathon_serverpod_client/hackathon_serverpod_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

// When you are running the app on a physical device, you need to set the
// server URL to the IP address of your computer. You can find the IP
// address by running `ipconfig` on Windows or `ifconfig` on Mac/Linux.
//
// You can set the variable when running or building your app like this:
// E.g. `flutter run --dart-define=SERVER_URL=https://api.example.com/`.
//
// Otherwise, the server URL is fetched from the assets/config.json file or
// defaults to http://$localhost:8080/ if not found.
final serverUrl = getServerUrl();

/// Sets up a global client object that can be used to talk to the server from
/// anywhere in our app. The client is generated from your server code
/// and is set up to connect to a Serverpod running on a local server on
/// the default port. You will need to modify this to connect to staging or
/// production servers.
/// In a larger app, you may want to use the dependency injection of your choice
/// instead of using a global client object. This is just a simple example.
late final Client client;

/// The "Web application" OAuth client from Google Cloud Console. Not a secret:
/// its secret lives in the server's passwords.yaml. Android and iOS use it too,
/// as the server client, and are recognised by their own package and SHA-1.
///
/// A build for another server, whose Google project is not the team's (the
/// Play build on the Contabo VPS), passes its own with
/// `--dart-define=GOOGLE_WEB_CLIENT_ID=...`.
const googleWebClientId = String.fromEnvironment(
  'GOOGLE_WEB_CLIENT_ID',
  defaultValue:
      '266308220325-jvpioj5f1pldrqqj7ika3ujqrfmb22n5.apps.googleusercontent.com',
);

/// Where Google sends the web app back: Serverpod's `/auth/callback` route
/// when Serverpod serves the app, or under `flutter run` (debug), where
/// Flutter's dev server serves it, the static copy in `web/auth/`. Either
/// URI has to be registered in Google Cloud Console.
String get googleWebRedirectUri => kDebugMode
    ? '${Uri.base.origin}/auth/callback.html'
    : '${Uri.base.origin}/auth/callback';

Future<void> initializeClient() async {
  client = Client(await serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  unawaited(client.auth.initialize());
  // The web signs in through its own window (data/google_popup.dart), so only
  // the phones set up the Google SDK.
  if (!kIsWeb) {
    unawaited(
      client.auth.initializeGoogleSignIn(serverClientId: googleWebClientId),
    );
  }
}
