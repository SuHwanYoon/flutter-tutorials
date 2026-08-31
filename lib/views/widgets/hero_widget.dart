import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, this.aspectRatio = 16 / 9});

  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'hero1',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.0),
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Image.asset(
            'assets/images/bg.jpg',
            color: Colors.teal,
            colorBlendMode: BlendMode.lighten,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
