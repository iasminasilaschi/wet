import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool large;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0277BD),
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(
          vertical: large ? 24 : 16,
          horizontal: 32,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 2,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: large ? 24 : 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
