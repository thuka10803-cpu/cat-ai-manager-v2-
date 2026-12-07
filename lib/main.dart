import 'package:flutter/material.dart';

void main() {
  runApp(const CatAIManager());
}

class CatAIManager extends StatelessWidget {
  const CatAIManager({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cat AI Manager',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101014),
        colorScheme: const ColorScheme.dark(
          primary: Colors.deepPurpleAccent,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🐱 Cat AI Manager'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'Funny Cat AI Video\n\n'
          'တစ်နေ့ ၃ ပုဒ်\n'
          'တစ်ပုဒ် ၃ မိနစ်\n\n'
          'AI Video Engine မချိတ်ဆက်ရသေးပါ',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            height: 2,
          ),
        ),
      ),
    );
  }
}
