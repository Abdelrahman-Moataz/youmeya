import 'package:flutter/foundation.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:youmeya/consent/consent.dart';
import 'package:youmeya/controllers/locale_controller.dart';
import 'package:youmeya/l10n/l10n.dart';
import 'package:youmeya/view/nav_bar/nav_bar.dart';
import 'package:youmeya/view/splash_screen/splash_screen.dart';

/// Firebase project: youmeya-478a9.
///
/// Web config comes from the "youmeya-web" app registered in the project.
const FirebaseOptions _webOptions = FirebaseOptions(
  apiKey: "AIzaSyA1tzNLH38wLBrrEJOWSTaEBCqkRXvMalc",
  appId: "1:158409675408:web:a5b65ab4261268b6f67e15",
  messagingSenderId: "158409675408",
  projectId: "youmeya-478a9",
  authDomain: "youmeya-478a9.firebaseapp.com",
  storageBucket: "youmeya-478a9.appspot.com",
);

const FirebaseOptions _androidOptions = FirebaseOptions(
  apiKey: "AIzaSyDd47DBU0-yZmDQCeVi8bVPEhS2gfd8l1Y",
  appId: "1:158409675408:android:e3f5aa689da01188f67e15",
  messagingSenderId: "158409675408",
  projectId: "youmeya-478a9",
  storageBucket: "youmeya-478a9.appspot.com",
);

const FirebaseOptions _iosOptions = FirebaseOptions(
  apiKey: "AIzaSyCDHTla8kgFpCoSan3XCj0i5IK-Kixjs3w",
  appId: "1:158409675408:ios:3acfc6e2d48eae20f67e15",
  messagingSenderId: "158409675408",
  projectId: "youmeya-478a9",
  storageBucket: "youmeya-478a9.appspot.com",
);

FirebaseOptions _optionsForPlatform() {
  if (kIsWeb) return _webOptions;
  if (defaultTargetPlatform == TargetPlatform.iOS) return _iosOptions;
  return _androidOptions;
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: _optionsForPlatform());

  // Month and weekday names for both languages (used by the booking dates).
  await initializeDateFormatting();

  // The saved language (or the phone's) has to be known before the first
  // frame, otherwise the app flashes the wrong language on start-up.
  final localeController = Get.put(LocaleController());
  await localeController.load();

  // Optional Google Sheet export. It does nothing unless credentials are
  // supplied at build time, and it never blocks startup.
  sheetsFlutter.init();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        print('User is currently signed out!');
      } else {
        print('User is signed in!');
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final localeController = Get.find<LocaleController>();
    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        // Both languages come from lib/l10n/*.arb. Arabic also flips the whole
        // layout to right-to-left, because Flutter reads direction from here.
        locale: Locale(localeController.languageCode.value),
        fallbackLocale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: FutureBuilder(
          future: FirebaseAuth.instance.authStateChanges().first,
          builder: (context, AsyncSnapshot<User?> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SplashScreen();
            }
            if (snapshot.hasData && snapshot.data != null) {
              return NavBar(currentIndex: 0.obs);
            }
            return const SplashScreen();
          },
        ),
      ),
    );
  }
}
