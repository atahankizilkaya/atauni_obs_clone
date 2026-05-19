import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:obs/firebase_options.dart';
import 'package:obs/sayfalar/splash_screen.dart';

void main() async {
  // Firebase veri tabanını entegre edebilmek için kullanmamız gereken yapı
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Görev yöneticisinde gözükecek uygulama adı
      title: 'Öğrenci Bilgi Sistemi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(),
    );
  }
}