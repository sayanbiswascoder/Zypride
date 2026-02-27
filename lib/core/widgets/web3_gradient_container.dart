import 'package:flutter/material.dart';

class Web3GradientContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final List<Color>? colors;

  const Web3GradientContainer({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors ?? const [Color(0xFF14B8A6), Color(0xFF22D3EE)],
        ),
        boxShadow: [
          BoxShadow(
            color: (colors?.first ?? const Color(0xFF3B82F6)).withValues(
              alpha: 0.3,
            ),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}
