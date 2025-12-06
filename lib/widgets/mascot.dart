import 'package:flutter/material.dart';

class Mascot extends StatelessWidget {
  final double size;

  const Mascot({super.key, this.size = 150});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF81D4FA),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Water drop icon
          Icon(Icons.water_drop, size: size * 0.5, color: Colors.white),
          // Simple eyes
          Positioned(
            top: size * 0.3,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildEye(),
                SizedBox(width: size * 0.15),
                _buildEye(),
              ],
            ),
          ),
          // Simple smile
          Positioned(
            bottom: size * 0.3,
            child: Container(
              width: size * 0.3,
              height: size * 0.15,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(100),
                  bottomRight: Radius.circular(100),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEye() {
    return Container(
      width: size * 0.08,
      height: size * 0.08,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}
