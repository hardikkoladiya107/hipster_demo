import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:hipster_demo/provider.dart';
import 'package:hipster_demo/ui/splash/splash_screen.dart';
import 'data/repositories/auth_repository.dart';
import 'generated/locale_keys.g.dart';
import 'other/app_theme.dart';
import 'other/preferances.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await SharedPreference.init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('es')],
      path: 'assets/translations',
      fallbackLocale: Locale('en'),
      child: MyApp(),
    ),
  );
  configLoading();
}


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: blocProvider,
      child: ScreenUtilInit(
        designSize: const Size(389, 780),
        minTextAdapt: true,
        splitScreenMode: true,
        child: ValueListenableBuilder(
          valueListenable: themeNotifier,
          builder: (context, value, child) {
            return MaterialApp(
              navigatorKey: navigatorKey,
              title: LocaleKeys.appName.tr(),
              debugShowCheckedModeBanner: false,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              themeMode: value,
              theme: lightTheme,
              darkTheme: darkTheme,
              builder: EasyLoading.init(),
              home: SplashScreen(),
            );
          },
        ),
      ),
    );
  }
}


void configLoading() {
  EasyLoading.instance
    ..radius = 10.0
    ..indicatorWidget = Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: SpinKitFadingCircle(color: Colors.black),
    )
    ..contentPadding = EdgeInsets.zero
    ..userInteractions = false
    ..dismissOnTap = false;
}


class ThemeNotifier extends ValueNotifier<ThemeMode> {
  ThemeNotifier(this.themeMode) : super(themeMode);
  ThemeMode themeMode;

  void toggleTheme(bool isDark) {
    value = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

final themeNotifier = ThemeNotifier(
  (preferences.getBool(SharedPreference.isDarkMode) ?? false)
      ? ThemeMode.dark
      : ThemeMode.light,
);
