import 'package:flutter/material.dart';

class WaveGlassButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;
  final double size;

  const WaveGlassButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [
                    Colors.white.withOpacity(0.15),
                    Colors.white.withOpacity(0.04),
                  ]
                : [
                    Colors.white.withOpacity(0.75),
                    Colors.white.withOpacity(0.35),
                  ],
          ),
          border: Border.all(
            color: Colors.white.withOpacity(isDark ? 0.22 : 0.55),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.35 : 0.08),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        child: child,
      ),
    );
  }
}

// this code was written by WAVES