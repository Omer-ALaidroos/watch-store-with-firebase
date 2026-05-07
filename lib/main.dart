
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:watchstore/firebase_options.dart';
import 'package:watchstore/screens/auth/login_screen.dart';
import 'package:watchstore/screens/auth/service/auth_service.dart';
import 'package:watchstore/screens/main_screen/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}


class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isAuthenticated = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final authService = AuthService();
    final isLoggedIn = await authService.getLoginStatus();
    setState(() {
      _isAuthenticated = isLoggedIn;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }
    return MaterialApp(
      title: 'Watch Store Demo',
      debugShowCheckedModeBanner: false,
      home: _isAuthenticated ? const MainScreen() : const LoginScreen(),
    );
  }
}
