import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:netflix_app1/splash_screen.dart';
import 'package:netflix_app1/screens/login_screen.dart';
import 'package:netflix_app1/screens/create_account_screen.dart';
import 'package:netflix_app1/screens/main_screen.dart';
import 'package:netflix_app1/screens/detail_screen.dart';
import 'screens/onboarding_screen.dart';
import 'package:netflix_app1/screens/category_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Netflix Clone',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.black,
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const MainScreen(),
        '/detail': (context) => const DetailScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const CreateAccountScreen(),
        '/category': (context) => const CategoryScreen(),
      },
    );
  }
}
