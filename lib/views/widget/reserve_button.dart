import 'package:flutter/material.dart';

class ReserveButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ReserveButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.calendar_today),
      label: const Text("RÉSERVER"),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green[900],
        minimumSize: const Size(double.infinity, 50),
      ),
    );
  }
}
