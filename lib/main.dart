import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'presentation/widgets/onboarding_screen.dart';
import 'presentation/screens/home.dart';
import 'presentation/screens/auth/login_bank.dart';
import 'presentation/screens/auth/login_mobile.dart';
import 'presentation/screens/signup/signup_bank.dart';
import 'presentation/screens/signup/account_page.dart';
import 'presentation/screens/signup/pin_bank.dart';
import 'presentation/screens/signup/signup_mobile.dart';
import 'presentation/screens/home/welcome.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr_FR', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CEPI MOMEY',

      
      supportedLocales: const [
        Locale('fr'),
        Locale('en'),
      ],

    
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingScreen(),
        '/home': (context) => const HomePage(),
        '/login_bank': (context) => const LoginBankPage(),
        '/login_mobile': (context) => const LoginMobilePage(),
        '/signup_bank': (context) => const SignupBankPage(),
        '/account': (context) => const AccountPage(),
        '/pin_bank': (context) => const PinBankPage(),
        '/signup_mobile': (context) => const SignupMobilePage(),
        '/welcome': (context) => const WelcomePage(),
      },
    );
  }
}
