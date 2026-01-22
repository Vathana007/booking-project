import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_colors.dart';
import 'screens/splash_screen/splash_screen.dart';
import 'screens/login_screen/login_screen.dart';
import 'screens/register_screen/register_screen.dart';
import 'screens/forgot_password_screen/forgot_password_screen.dart';
import 'screens/home_screen/home_screen.dart';
import 'screens/bus_search_result_screen/bus_search_result_screen.dart';
import 'providers/booking_provider.dart';
import 'data/repositories/booking_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              BookingProvider(bookingRepository: BookingRepository()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Metrocery',

        // 🔥 APPLY THE THEME HERE
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.bgColor,
          fontFamily: 'Poppins',

          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            foregroundColor: AppColors.textDark,
          ),

          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            prefixIconColor: AppColors.primaryBlue,
          ),
        ),

        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/forgot_password': (context) => const ForgotPasswordScreen(),
          '/home': (context) => const HomeScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == '/bus_search_results') {
            final args = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (context) => BusSearchResultScreen(
                from: args['from'],
                to: args['to'],
                date: args['date'],
              ),
            );
          }
          return null;
        },
      ),
    );
  }
}
