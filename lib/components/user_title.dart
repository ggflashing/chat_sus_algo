
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UserTitle extends StatelessWidget {
  final String text;
  final void Function()? onTap;
  const UserTitle ({super.key, required this.text, required this.onTap});



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFFD1F37C),
          borderRadius: BorderRadius.circular(24),
        ),
        margin: const EdgeInsets.symmetric(vertical: 14, horizontal: 25),
        padding: const EdgeInsets.all(20),
        child: Row (
          children: [
            const Icon(Icons.person),
            const SizedBox(width: 20),
            Text(text),
          ],
        ),
      ),

    );
  }
}

