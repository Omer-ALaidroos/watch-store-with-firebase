
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:watchstore/firebase_options.dart';
import 'package:watchstore/screens/auth/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return 
      MaterialApp(
        title: 'Watch Store Demo',
       
        home: LoginScreen(),
        
      );    

  }
      
  
}
