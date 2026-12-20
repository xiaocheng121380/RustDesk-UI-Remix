import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeAccent {
  const HomeAccent({
    required this.id,
    required this.label,
    required this.lightAccent,
    required this.darkAccent,
    required this.actionColor,
    required this.lightGradient,
    required this.darkGradient,
  });

  final String id;
  final String label;
  final Color lightAccent;
  final Color darkAccent;
  final Color actionColor;
  final List<Color> lightGradient;
  final List<Color> darkGradient;
}

/// Shared colors and surfaces for the refreshed desktop experience.
///
/// The rest of the application keeps its existing theme. The new home and
/// settings surfaces use this local palette so they stay consistent in both
/// light and dark mode, with a user-selectable accent scheme.
class ModernHomeTheme {
  ModernHomeTheme._();

  static const double radiusXl = 24;
  static const double radiusLg = 16;
  static const double radiusMd = 12;
  static const String accentOptionKey = 'home-accent';

  static const List<HomeAccent> accents = [
    HomeAccent(
      id: 'blue',
      label: 'Rust Blue',
      lightAccent: Color(0xFF1677FF),
      darkAccent: Color(0xFF63B3FF),
      actionColor: Color(0xFF1677FF),
      lightGradient: [Color(0xFF1677FF), Color(0xFF38A8FF)],
      darkGradient: [Color(0xFF2F80F5), Color(0xFF38BDF8)],
    ),
    HomeAccent(
      id: 'lagoon',
      label: 'Lagoon',
      lightAccent: Color(0xFF087F78),
      darkAccent: Color(0xFF4FD1C5),
      actionColor: Color(0xFF0F857C),
      lightGradient: [Color(0xFF087F78), Color(0xFF12A594)],
      darkGradient: [Color(0xFF0F857C), Color(0xFF25B5A8)],
    ),
    HomeAccent(
      id: 'iris',
      label: 'Iris',
      lightAccent: Color(0xFF6842D8),
      darkAccent: Color(0xFFB39CFF),
      actionColor: Color(0xFF6842D8),
      lightGradient: [Color(0xFF6842D8), Color(0xFF8C6CFF)],
      darkGradient: [Color(0xFF7454E6), Color(0xFF9B82F5)],
    ),
    HomeAccent(
      id: 'jade',
      label: 'Jade',
      lightAccent: Color(0xFF0A845B),
      darkAccent: Color(0xFF52DBA0),
      actionColor: Color(0xFF0B8F62),
      lightGradient: [Color(0xFF09845A), Color(0xFF20B984)],
      darkGradient: [Color(0xFF0B8F62), Color(0xFF20B984)],
    ),
    HomeAccent(
      id: 'sunset',
      label: 'Sunset',
      lightAccent: Color(0xFFB45309),
      darkAccent: Color(0xFFFFB86B),
      actionColor: Color(0xFFB45309),
      lightGradient: [Color(0xFFB45309), Color(0xFFE58A2B)],
      darkGradient: [Color(0xFFB45309), Color(0xFFD97706)],
    ),
    HomeAccent(
      id: 'rose',
      label: 'Rose',
      lightAccent: Color(0xFFC92A63),
      darkAccent: Color(0xFFFF8FB8),
      actionColor: Color(0xFFC92A63),
      lightGradient: [Color(0xFFC92A63), Color(0xFFE85C92)],
      darkGradient: [Color(0xFFC92A63), Color(0xFFE85C92)],
    ),
  ];

  static final RxString _accentId = 'blue'.obs;

  static HomeAccent get currentAccent => accents.firstWhere(
        (palette) => palette.id == _accentId.value,
        orElse: () => accents.first,
      );

  static String get currentAccentId => currentAccent.id;

  /// Selects an accent id. Returns true when the selection changed.
  static bool setAccent(String? id) {
    final exists = accents.any((palette) => palette.id == id);
    final next = exists ? id! : accents.first.id;
    if (_accentId.value == next) return false;
    _accentId.value = next;
    return true;
  }

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color accent(BuildContext context) =>
      _isDark(context) ? currentAccent.darkAccent : currentAccent.lightAccent;

  /// A solid accent with enough contrast for white button labels.
  static Color action(BuildContext context) => currentAccent.actionColor;

  static Color accentSoft(BuildContext context) =>
      accent(context).withOpacity(_isDark(context) ? 0.16 : 0.10);

  static Color canvas(BuildContext context) =>
      _isDark(context) ? const Color(0xFF0D1118) : const Color(0xFFF3F6FB);

  static Color surface(BuildContext context) =>
      _isDark(context) ? const Color(0xFF171D28) : Colors.white;

  static Color surfaceMuted(BuildContext context) =>
      _isDark(context) ? const Color(0xFF202837) : const Color(0xFFF2F5FA);

  static Color border(BuildContext context) =>
      _isDark(context) ? const Color(0xFF2A3547) : const Color(0xFFE3E9F2);

  static Color textPrimary(BuildContext context) =>
      _isDark(context) ? const Color(0xFFF4F7FB) : const Color(0xFF101828);

  static Color textSecondary(BuildContext context) =>
      _isDark(context) ? const Color(0xFFA4B0C4) : const Color(0xFF667085);

  static Color textMuted(BuildContext context) =>
      _isDark(context) ? const Color(0xFF78869D) : const Color(0xFF98A2B3);

  static Color success(BuildContext context) =>
      _isDark(context) ? const Color(0xFF4ADE80) : const Color(0xFF12B76A);

  static Color warning(BuildContext context) =>
      _isDark(context) ? const Color(0xFFF6C86A) : const Color(0xFF9A6700);

  static Color warningSurface(BuildContext context) =>
      _isDark(context) ? const Color(0xFF29251B) : const Color(0xFFFFF9EB);

  static Color warningBorder(BuildContext context) =>
      _isDark(context) ? const Color(0xFF56492C) : const Color(0xFFF0D9A6);

  static BoxDecoration canvasDecoration(BuildContext context) {
    final dark = _isDark(context);
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: dark
            ? const [Color(0xFF0C1017), Color(0xFF101824)]
            : const [Color(0xFFF8FAFE), Color(0xFFEDF3FC)],
      ),
    );
  }

  static List<BoxShadow> cardShadow(BuildContext context) => _isDark(context)
      ? const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ]
      : const [
          BoxShadow(
            color: Color(0x0D0F172A),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ];

  static BoxDecoration cardDecoration(
    BuildContext context, {
    Color? color,
    double radius = radiusXl,
  }) {
    return BoxDecoration(
      color: color ?? surface(context),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: border(context)),
      boxShadow: cardShadow(context),
    );
  }

  static LinearGradient accentGradient(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: _isDark(context)
          ? currentAccent.darkGradient
          : currentAccent.lightGradient,
    );
  }

  /// Theme overrides applied only inside the refreshed settings popup, so
  /// radios, checkboxes, switches and buttons follow the selected accent.
  static ThemeData settingsTheme(
    BuildContext context, {
    bool includeInputDecoration = true,
  }) {
    final base = Theme.of(context);
    final accentColor = action(context);
    final accentText = accent(context);
    final checkbox = CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      side: BorderSide(color: textMuted(context), width: 1.5),
      fillColor: MaterialStateProperty.resolveWith(
        (states) =>
            states.contains(MaterialState.selected) ? accentColor : null,
      ),
      checkColor: const MaterialStatePropertyAll(Colors.white),
    );
    final radio = RadioThemeData(
      fillColor: MaterialStateProperty.resolveWith(
        (states) =>
            states.contains(MaterialState.selected) ? accentColor : null,
      ),
    );
    final switches = SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith(
        (states) =>
            states.contains(MaterialState.selected) ? Colors.white : null,
      ),
      trackColor: MaterialStateProperty.resolveWith(
        (states) =>
            states.contains(MaterialState.selected) ? accentColor : null,
      ),
    );
    final elevated =
        (base.elevatedButtonTheme.style ?? ElevatedButton.styleFrom()).copyWith(
      backgroundColor: MaterialStateProperty.resolveWith(
        (states) => states.contains(MaterialState.disabled)
            ? accentColor.withOpacity(0.4)
            : accentColor,
      ),
      foregroundColor: const MaterialStatePropertyAll(Colors.white),
      overlayColor: const MaterialStatePropertyAll(Colors.transparent),
    );
    final textButtons =
        (base.textButtonTheme.style ?? TextButton.styleFrom()).copyWith(
      foregroundColor: MaterialStateProperty.resolveWith(
        (states) => states.contains(MaterialState.disabled)
            ? textMuted(context)
            : accentText,
      ),
    );
    final inputBorders = OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: BorderSide(color: border(context)),
    );
    final inputFocusBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: BorderSide(color: accentColor, width: 1.6),
    );
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: accentColor,
        secondary: accentColor,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
      ),
      checkboxTheme: checkbox,
      radioTheme: radio,
      switchTheme: switches,
      elevatedButtonTheme: ElevatedButtonThemeData(style: elevated),
      textButtonTheme: TextButtonThemeData(style: textButtons),
      inputDecorationTheme: includeInputDecoration
          ? base.inputDecorationTheme.copyWith(
              filled: true,
              fillColor: surfaceMuted(context),
              hintStyle: TextStyle(color: textMuted(context)),
              border: inputBorders,
              enabledBorder: inputBorders,
              focusedBorder: inputFocusBorder,
              disabledBorder: inputBorders,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
            )
          : base.inputDecorationTheme,
    );
  }
}
