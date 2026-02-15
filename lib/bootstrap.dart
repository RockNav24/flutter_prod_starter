import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart'; // TODO: Uncomment after running `flutterfire configure`

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  FlutterError.onError = (details) {
    // TODO: Setup crash reporting (e.g. Firebase Crashlytics)
    FlutterError.presentError(details);
  };

  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      // TODO: initialize Firebase here
      // await Firebase.initializeApp(
      //   options: DefaultFirebaseOptions.currentPlatform,
      // );

      runApp(
        ProviderScope(
          child: await builder(),
        ),
      );
    },
    (error, stackTrace) {
      // TODO: Report error to crash reporting service
      debugPrint('Error: $error');
      debugPrint('StackTrace: $stackTrace');
    },
  );
}
