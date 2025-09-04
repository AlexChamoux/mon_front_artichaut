import 'package:flutter/material.dart';
import 'views/main_app_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Artichaut',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
      ),
      home: const WelcomePage(),
    );
  }
}

/// Page de démarrage
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.asset(
                "assets/images/Logo_Artichaut.PNG",
                width: 200,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  // Quand on clique, on va vers la page principale
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MainAppLayout(),
                    ),
                  );
                },
                child: const Text("Entrer dans l'application"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
