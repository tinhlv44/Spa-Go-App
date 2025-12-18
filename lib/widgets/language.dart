import 'package:flutter/material.dart';

class LanguageSelector extends StatelessWidget {
  final String currentLanguage;
  final Function(String) onSelected;

  const LanguageSelector({
    super.key,
    required this.currentLanguage,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.language),
      onSelected: onSelected,
      itemBuilder: (context) => [
        const PopupMenuItem(value: "vi", child: Text("Tiếng Việt")),
        const PopupMenuItem(value: "en", child: Text("English")),
      ],
      child: Row(
        children: [
          const Icon(Icons.language),
          const SizedBox(width: 8),
          Text(currentLanguage == "vi" ? "Tiếng Việt" : "English"),
        ],
      ),
    );
  }
}
