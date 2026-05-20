import 'screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://tjyjschlhwdetetycdxj.supabase.co',
    anonKey:
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRqeWpzY2hsaHdkZXRldHljZHhqIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg4NjM3OTQsImV4cCI6MjA5NDQzOTc5NH0.lkyatsqaeuNCZPlQrRJV3dzqYXHEUdhPMG7aTV-MdP4',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HabitFlow',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),

      home: Supabase.instance.client.auth.currentUser == null
      ? LoginScreen()
      : const HomeScreen(),

    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("HabitFlow"),
      ),
      body: const Center(
        child: Text(
          "Supabase Connected Successfully!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}