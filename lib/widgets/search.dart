import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Function(String) onChanged;
  final Function(String) onSubmitted; // nhấn enter
  final VoidCallback onSearchTap; // nhấn icon tìm kiếm
  final VoidCallback? onClear;
  final FocusNode? focusNode;

  const SearchBarWidget({
    super.key,
    required this.controller,
    this.hintText = "Tìm kiếm spa, dịch vụ...",
    required this.onChanged,
    required this.onSubmitted,
    required this.onSearchTap,
    this.onClear,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 218, 218, 218).withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onSearchTap,
            child: const Icon(Icons.search, color: Colors.grey),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              focusNode: focusNode,
              controller: controller,
              onChanged: onChanged,
              onSubmitted: onSubmitted, // nhấn Enter
              decoration: InputDecoration(
                hintText: hintText,
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          if (controller.text.isNotEmpty)
            GestureDetector(
              onTap: onClear,
              child: const Icon(Icons.close, color: Colors.grey),
            ),
        ],
      ),
    );
  }
}
