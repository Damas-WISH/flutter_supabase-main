import 'package:flutter/material.dart';
import 'package:flutter_application_supabase/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  final supabaseUrl = "https://apjidbxvheqbytaketqm.supabase.co";
  final supabaseAnonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFwamlkYnh2aGVxYnl0YWtldHFtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE1OTY2MzIsImV4cCI6MjA3NzE3MjYzMn0.RL8QLuGGOSa5exWj8haQhD88AjKD7Df2_xr-Xx-QB6o";


  await Supabase.initialize(
    url: supabaseUrl, 
    anonKey: supabaseAnonKey
  );

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Supabase Auth Demo",
      home: AuthGate(),
    );
  }
}
