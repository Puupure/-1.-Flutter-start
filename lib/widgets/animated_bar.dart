import 'package:flutter/material.dart';

class AnimatedBar extends StatelessWidget {
  final Animation<double> heightAnimation;
  final Animation<Color?> colorAnimation;
  final double multiplier;

  const AnimatedBar({
    Key? key,
    required this.heightAnimation,
    required this.colorAnimation,
    required this.multiplier,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: heightAnimation,
      builder: (context, child) {
        return Container(
          width: 50,
          height: heightAnimation.value * multiplier,
          decoration: BoxDecoration(
            color: colorAnimation.value,
            borderRadius: BorderRadius.circular(8),
          ),
        );
      },
    );
  }
}