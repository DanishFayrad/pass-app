import 'package:flutter/material.dart';
import 'package:password_manager/screens/favorites/SCREEN1/favorites_screen.dart';
import 'package:password_manager/screens/identity/SCREEN1/identity_list_screen.dart';
import 'package:password_manager/screens/secure_note/SCREEN1/note_list_screen.dart';
import 'package:provider/provider.dart';
import 'providers/credit_provider.dart';
import 'providers/identity_provider.dart';
import 'providers/secure_note_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/settings_provider.dart';
import 'screens/credit_card/SCREEN1/credit_list_screen.dart';
import 'screens/settings/SCREEN1/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CreditProvider>(
          create: (context) {
            final provider = CreditProvider();
            provider.loadCards();
            return provider;
          },
        ),
        ChangeNotifierProvider<SecureNoteProvider>(
          create: (context) => SecureNoteProvider(),
        ),
        ChangeNotifierProvider<IdentityProvider>(
          create: (context) => IdentityProvider(),
        ),
        ChangeNotifierProvider<FavoriteProvider>(
          create: (context) => FavoriteProvider(),
        ),
        ChangeNotifierProvider<SettingsProvider>(
          create: (context) => SettingsProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'Password Manager',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: const Color(0xFF0B0D11),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Color(0xFFFFFFFF)),
            bodyMedium: TextStyle(color: Color(0xFF797A7D)),
          ),
        ),
        home: const SettingsScreen(),
      ),
    );
  }
}