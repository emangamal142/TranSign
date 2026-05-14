import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:toastification/toastification.dart';
import 'core/routes/app_routers.dart';
import 'core/routes/page_route_name.dart';
import 'core/services/loading_service.dart';
import 'core/theme/theme_manager.dart';
import 'core/services/local_storage_keys.dart';
import 'core/services/local_storage_services.dart';
import 'firebase_options.dart';

// ── Global theme notifier ──
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await LocalStorageServices.init();
  var isFirstTime =
      LocalStorageServices.getBool(LocalStorageKeys.firstTime) ?? true;

  // جيب الـ theme المحفوظ
  final isDark = LocalStorageServices.getBool('isDarkMode') ?? false;
  themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;

  final user = FirebaseAuth.instance.currentUser;
  String initialRoute;
  if (user != null) {
    initialRoute = PageRouteName.layoutView;
  } else if (isFirstTime) {
    initialRoute = PageRouteName.onboardingScreen;
  } else {
    initialRoute = PageRouteName.singIn;
  }

  runApp(MyApp(initialRoute: initialRoute));
  configloading();
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, mode, _) {
        return ToastificationWrapper(
          child: MaterialApp(
            title: 'TranSign',
            themeMode: mode,
            theme: ThemeManager.getLightTheme(),
            darkTheme: ThemeManager.getDarkTheme(),
            initialRoute: initialRoute,
            onGenerateRoute: AppRouters.onGenerateRoute,
            debugShowCheckedModeBanner: false,
            builder: EasyLoading.init(),
          ),
        );
      },
    );
  }
}