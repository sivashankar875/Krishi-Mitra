import 'package:flutter/material.dart';

class AuthBackground extends StatelessWidget {
  final String imagePath;
  final Widget child;

  const AuthBackground({
    super.key,
    required this.imagePath,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        // Full-screen background image, with a graceful fallback
        // if the asset is missing, misspelled, or fails to decode
        // (this also helps you tell an asset problem apart from a
        // problem baked into the image file itself).
        Positioned.fill(
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFFBF6EC),
                      Color(0xFF8FAE7B),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // Dark overlay for better readability
        Positioned.fill(
          child: Container(
            color: Colors.black.withValues(alpha: 0.20),
          ),
        ),

        // Page content
        SafeArea(
          child: child,
        ),
      ],
    );
  }
}