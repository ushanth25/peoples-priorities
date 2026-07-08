// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // === COLOR PALETTE ===
  static const Color surface = Color(0xFF0F172A);       // Slate 900 - dark base
  static const Color surfaceCard = Color(0xFF1E293B);   // Slate 800 - card bg
  static const Color surfaceElevated = Color(0xFF334155); // Slate 700 - elevated
  static const Color border = Color(0xFF475569);         // Slate 600 - borders
  static const Color textPrimary = Color(0xFFF8FAFC);   // Slate 50 - main text
  static const Color textSecondary = Color(0xFF94A3B8); // Slate 400 - muted text
  static const Color textMuted = Color(0xFF64748B);     // Slate 500 - very muted

  static const Color primary = Color(0xFF1E40AF);       // Blue 800
  static const Color primaryLight = Color(0xFF3B82F6);  // Blue 500
  static const Color accent = Color(0xFF4F46E5);        // Indigo 600
  static const Color accentLight = Color(0xFF818CF8);   // Indigo 400
  
  static const Color success = Color(0xFF047857);       // Emerald 700
  static const Color successLight = Color(0xFF10B981);  // Emerald 500
  static const Color warning = Color(0xFFB45309);       // Amber 700
  static const Color warningLight = Color(0xFFF59E0B);  // Amber 500
  static const Color danger = Color(0xFFB91C1C);        // Red 700
  static const Color dangerLight = Color(0xFFEF4444);   // Red 500

  // Category Colors
  static const Color colorWater = Color(0xFF3B82F6);
  static const Color colorRoads = Color(0xFFF59E0B);
  static const Color colorEducation = Color(0xFF8B5CF6);
  static const Color colorHealth = Color(0xFF10B981);
  static const Color colorElectricity = Color(0xFFEAB308);
  static const Color colorAgriculture = Color(0xFF84CC16);
  static const Color colorWaste = Color(0xFF6B7280);
  static const Color colorOther = Color(0xFF94A3B8);

  // Priority colors
  static const Color priorityCritical = Color(0xFFDC2626);
  static const Color priorityHigh = Color(0xFFEF4444);
  static const Color priorityMedium = Color(0xFFF59E0B);
  static const Color priorityLow = Color(0xFF10B981);

  // Glassmorphism
  static Color glassBackground = Colors.white.withOpacity(0.06);
  static Color glassBorder = Colors.white.withOpacity(0.12);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: surface,
      colorScheme: ColorScheme.dark(
        primary: primaryLight,
        secondary: accent,
        surface: surfaceCard,
        error: dangerLight,
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: 32, fontWeight: FontWeight.w800,
          color: textPrimary, letterSpacing: -1,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: 24, fontWeight: FontWeight.w700,
          color: textPrimary, letterSpacing: -0.5,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 18, fontWeight: FontWeight.w600, color: textPrimary,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 16, fontWeight: FontWeight.w600, color: textPrimary,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w400, color: textPrimary,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 13, fontWeight: FontWeight.w400, color: textSecondary,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 13, fontWeight: FontWeight.w600, color: textPrimary,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 11, fontWeight: FontWeight.w500, color: textMuted,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: glassBorder, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: textPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 18, fontWeight: FontWeight.w700, color: textPrimary,
        ),
      ),
      dividerTheme: const DividerThemeData(color: Color(0xFF1E293B), thickness: 1),
    );
  }
}

// Glass Card Widget
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double borderRadius;
  final Color? borderColor;
  final VoidCallback? onTap;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = 16,
    this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          padding: padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.glassBackground,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: borderColor ?? AppTheme.glassBorder,
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

// Priority Score Badge
class PriorityBadge extends StatelessWidget {
  final double score;
  const PriorityBadge({super.key, required this.score});

  Color get _color {
    if (score >= 85) return AppTheme.priorityCritical;
    if (score >= 70) return AppTheme.priorityHigh;
    if (score >= 55) return AppTheme.priorityMedium;
    return AppTheme.priorityLow;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withOpacity(0.5)),
      ),
      child: Text(
        '${score.toStringAsFixed(1)}',
        style: TextStyle(
          fontSize: 12, fontWeight: FontWeight.w700, color: _color,
        ),
      ),
    );
  }
}

// Gradient Text Widget
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final List<Color> colors;

  const GradientText(
    this.text, {
    super.key,
    this.style,
    this.colors = const [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => LinearGradient(colors: colors).createShader(bounds),
      child: Text(text, style: style),
    );
  }
}

// Pulse Animation Widget (for mic button, hotspots)
class PulsingDot extends StatefulWidget {
  final Color color;
  final double size;
  const PulsingDot({super.key, required this.color, this.size = 12});

  @override
  State<PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<PulsingDot> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.color.withOpacity(_animation.value),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.5 * _animation.value),
                blurRadius: widget.size * _animation.value,
                spreadRadius: widget.size * 0.3 * _animation.value,
              ),
            ],
          ),
        );
      },
    );
  }
}

// Category color helper
Color categoryColor(String category) {
  switch (category.toLowerCase()) {
    case 'water': return AppTheme.colorWater;
    case 'roads': return AppTheme.colorRoads;
    case 'education': return AppTheme.colorEducation;
    case 'health': return AppTheme.colorHealth;
    case 'electricity': return AppTheme.colorElectricity;
    case 'agriculture': return AppTheme.colorAgriculture;
    case 'waste': return AppTheme.colorWaste;
    default: return AppTheme.colorOther;
  }
}

// Category icon helper
String categoryEmoji(String category) {
  switch (category.toLowerCase()) {
    case 'water': return '💧';
    case 'roads': return '🛣️';
    case 'education': return '📚';
    case 'health': return '🏥';
    case 'electricity': return '⚡';
    case 'agriculture': return '🌾';
    case 'waste': return '🗑️';
    default: return '🏛️';
  }
}
