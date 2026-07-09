import 'dart:ui';
import 'package:flutter/material.dart';
import 'app_theme.dart';

class GlassContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius borderRadius;
  final double blur;
  final Color? color;
  final BoxBorder? border;
  final List<BoxShadow>? shadows;

  const GlassContainer({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.blur = 18,
    this.color,
    this.border,
    this.shadows,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final glassColors =
        Theme.of(context).extension<GlassmorphismColors>() ??
        AppTheme.glassmorphismColors;
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: color ?? glassColors.glass,
        borderRadius: borderRadius,
        border:
            border ?? Border.all(color: glassColors.glassBorder, width: 1.2),
        boxShadow:
            shadows ??
            [
              BoxShadow(
                color: glassColors.softShadow,
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

