import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'home_page.dart';
import 'pages/login_page.dart';
import 'services/auth_service_node.dart';
import 'utils/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize AuthService (using Node.js backend)
  final authService = AuthServiceNode();
  await authService.initialize();

  runApp(
    ChangeNotifierProvider.value(
      value: authService,
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  // Global theme state
  final ValueNotifier<ThemeMode> _themeNotifier =
      ValueNotifier(ThemeMode.light);
  // Global locale state
  final ValueNotifier<Locale> _localeNotifier =
      ValueNotifier(const Locale('en'));

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return ValueListenableBuilder<Locale>(
            valueListenable: _localeNotifier,
            builder: (_, Locale currentLocale, __) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                theme: ThemeData(
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: Colors.teal,
                    brightness: Brightness.light,
                    primary: const Color(0xFF00796B),
                    secondary: const Color(0xFF00B4DB),
                    surface: Colors.white,
                  ),
                  scaffoldBackgroundColor: const Color(0xFFF8F9FA),
                  useMaterial3: true,
                  appBarTheme: const AppBarTheme(
                    elevation: 0,
                    centerTitle: true,
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.black87,
                  ),
                  cardTheme: CardTheme(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    color: Colors.white,
                  ),
                ),
                darkTheme: ThemeData(
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: Colors.teal,
                    brightness: Brightness.dark,
                    primary: const Color(0xFF4DB6AC),
                    secondary: const Color(0xFF00B4DB),
                    surface: const Color(0xFF1E293B),
                  ),
                  scaffoldBackgroundColor: const Color(0xFF0F172A),
                  useMaterial3: true,
                  appBarTheme: const AppBarTheme(
                    elevation: 0,
                    centerTitle: true,
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                  ),
                  cardTheme: CardTheme(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    color: const Color(0xFF1E293B),
                  ),
                ),
                themeMode: currentMode,
                locale: currentLocale,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [
                  Locale('en'),
                  Locale('ml'),
                  Locale('hi'),
                ],
                // Use AuthWrapper to conditionally show login or home page
                home: AuthWrapper(
                  themeNotifier: _themeNotifier,
                  localeNotifier: _localeNotifier,
                ),
              );
            });
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  final ValueNotifier<ThemeMode> themeNotifier;
  final ValueNotifier<Locale> localeNotifier;

  const AuthWrapper({
    super.key,
    required this.themeNotifier,
    required this.localeNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthServiceNode>(
      builder: (context, authService, _) {
        // Show LoginPage if user is not logged in, otherwise show HomePage
        if (authService.isLoggedIn) {
          return IFirsAidHomePage(
            themeNotifier: themeNotifier,
            localeNotifier: localeNotifier,
          );
        } else {
          return LoginPage(
            themeNotifier: themeNotifier,
            localeNotifier: localeNotifier,
          );
        }
      },
    );
  }
}
