import 'package:flutter/material.dart';

class ButtonBuild extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  const ButtonBuild({super.key, required this.onTap, required this.text});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        side: const BorderSide(color: Colors.white54, width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      onPressed: onTap,
      child: Text(text, style: const TextStyle(fontSize: 14)),
    );
  }
}
