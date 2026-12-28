import 'dart:ui';
import 'package:flutter/material.dart';
import '../core/theme/glass_style.dart';

/// Reusable Liquid Glass / Frosted Glass surface container.
class GlassSurface extends StatelessWidget {
  final Widget child;
  final WidgetStyleConfig style;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const GlassSurface({
    super.key,
    required this.child,
    required this.style,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(style.borderRadius);

    Color baseTint;
    Color borderColor;
    double sigma = style.blurSigma;

    switch (style.glassPreset) {
      case GlassPreset.liquid:
        baseTint = Colors.white.withValues(alpha: style.opacity);
        borderColor = Colors.white.withValues(alpha: 0.28);
      case GlassPreset.clear:
        baseTint = Colors.white.withValues(alpha: (style.opacity * 0.5).clamp(0.03, 0.15));
        borderColor = Colors.white.withValues(alpha: 0.18);
        sigma = (style.blurSigma * 0.45).clamp(4.0, 14.0);
      case GlassPreset.tinted:
        baseTint = style.accentColor.withValues(alpha: (style.opacity + 0.12).clamp(0.12, 0.42));
        borderColor = style.accentColor.withValues(alpha: 0.45);
      case GlassPreset.frostedDark:
        baseTint = const Color(0xFF141C46).withValues(alpha: (style.opacity + 0.24).clamp(0.24, 0.55));
        borderColor = Colors.white.withValues(alpha: 0.14);
        sigma = (style.blurSigma * 1.25).clamp(16.0, 40.0);
    }

    final content = ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: radius,
            color: baseTint,
            border: Border.all(color: borderColor, width: 1.0),
            gradient: style.glassPreset == GlassPreset.liquid
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withValues(alpha: (style.opacity + 0.14).clamp(0.10, 0.35)),
                      baseTint,
                      style.accentColor.withValues(alpha: 0.08),
                    ],
                  )
                : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.24),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: content,
      ),
    );
  }
}
