import 'package:flutter/material.dart';

import '../../../../widgets/search.dart';

class SearchBarUI extends StatelessWidget {
  const SearchBarUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 16,
      right: 16,
      bottom: -25,
      child: Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(30),
        child: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/search');
          },
          child: AbsorbPointer(
            child: SearchBarWidget(
              controller: TextEditingController(),
              onChanged: (_) {},
              onSubmitted: (String) {},
              onSearchTap: () {},
            ),
          ),
        ),
      ),
    );
  }
}
