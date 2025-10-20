import 'package:flutter/material.dart';
import '../../feature/auth/screens/screens.dart';
import '../../feature/home/screens/screens.dart';
import '../../feature/splash/splash_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
        
      case '/welcome':
        return MaterialPageRoute(
          builder: (_) => const WelcomeScreen(),
          settings: settings,
        );
      
      case '/signin':
        return MaterialPageRoute(
          builder: (_) => const SignInScreen(),
          settings: settings,
        );
      
      case '/signup':
      case '/create-account':
        return MaterialPageRoute(
          builder: (_) => const CreateAccountScreen(),
          settings: settings,
        );
      
      case '/email-verification':
        return MaterialPageRoute(
          builder: (_) => const EmailVerificationScreen(),
          settings: settings,
        );
      
      case '/reset-password':
        return MaterialPageRoute(
          builder: (_) => const ResetPasswordScreen(),
          settings: settings,
        );
      
      case '/verification-code':
        final email = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => VerificationCodeScreen(email: email),
          settings: settings,
        );
      
      case '/dashboard':
        return MaterialPageRoute(
          builder: (_) => const DashboardScreen(),
          settings: settings,
        );
      
      case '/chat':
        return MaterialPageRoute(
          builder: (_) => const ChatScreen(),
          settings: settings,
        );
      
      case '/track-mood':
        return MaterialPageRoute(
          builder: (_) => const TrackMoodScreen(),
          settings: settings,
        );
      
      case '/emergency-support':
        return MaterialPageRoute(
          builder: (_) => const EmergencySupportScreen(),
          settings: settings,
        );
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}