import "package:material_ui/material_ui.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff980011),
      surfaceTint: Color(0xffc00018),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xffc4041a),
      onPrimaryContainer: Color(0xffffd2ce),
      secondary: Color(0xff006123),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff047d30),
      onSecondaryContainer: Color(0xffbaffbb),
      tertiary: Color(0xff6b3f00),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff8c5400),
      onTertiaryContainer: Color(0xffffd5ac),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xfffff8f7),
      onSurface: Color(0xff281715),
      onSurfaceVariant: Color(0xff5d3f3d),
      outline: Color(0xff916f6b),
      outlineVariant: Color(0xffe6bdb9),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff3f2b2a),
      inversePrimary: Color(0xffffb3ac),
      primaryFixed: Color(0xffffdad6),
      onPrimaryFixed: Color(0xff410003),
      primaryFixedDim: Color(0xffffb3ac),
      onPrimaryFixedVariant: Color(0xff930010),
      secondaryFixed: Color(0xff92f99c),
      onSecondaryFixed: Color(0xff002107),
      secondaryFixedDim: Color(0xff76dc82),
      onSecondaryFixedVariant: Color(0xff00531d),
      tertiaryFixed: Color(0xffffdcbb),
      onTertiaryFixed: Color(0xff2c1700),
      tertiaryFixedDim: Color(0xffffb869),
      onTertiaryFixedVariant: Color(0xff683d00),
      surfaceDim: Color(0xfff3d3cf),
      surfaceBright: Color(0xfffff8f7),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfffff0ef),
      surfaceContainer: Color(0xffffe9e7),
      surfaceContainerHigh: Color(0xffffe2de),
      surfaceContainerHighest: Color(0xfffcdbd8),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme lightMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff73000a),
      surfaceTint: Color(0xffc00018),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xffc4041a),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff004014),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff047d30),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff502e00),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff8c5400),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff740006),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffcf2c27),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffff8f7),
      onSurface: Color(0xff1d0d0b),
      onSurfaceVariant: Color(0xff4a2f2d),
      outline: Color(0xff694b48),
      outlineVariant: Color(0xff866562),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff3f2b2a),
      inversePrimary: Color(0xffffb3ac),
      primaryFixed: Color(0xffd61b25),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xffae0015),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff077e31),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff006324),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff9a6010),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff7b4900),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffdfbfbc),
      surfaceBright: Color(0xfffff8f7),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfffff0ef),
      surfaceContainer: Color(0xffffe2de),
      surfaceContainerHigh: Color(0xfff6d5d2),
      surfaceContainerHighest: Color(0xffeacac7),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme());
  }

  static ColorScheme lightHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff600007),
      surfaceTint: Color(0xffc00018),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff980011),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff00340f),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff00551e),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff432500),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff6b3f00),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff600004),
      onError: Color(0xffffffff),
      errorContainer: Color(0xff98000a),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfffff8f7),
      onSurface: Color(0xff000000),
      onSurfaceVariant: Color(0xff000000),
      outline: Color(0xff3f2523),
      outlineVariant: Color(0xff5f423f),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff3f2b2a),
      inversePrimary: Color(0xffffb3ac),
      primaryFixed: Color(0xff980011),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff6d0009),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff00551e),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff003c12),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff6b3f00),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff4c2b00),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffd0b2af),
      surfaceBright: Color(0xfffff8f7),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xffffedeb),
      surfaceContainer: Color(0xfffcdbd8),
      surfaceContainerHigh: Color(0xffedcdca),
      surfaceContainerHighest: Color(0xffdfbfbc),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffffb3ac),
      surfaceTint: Color(0xffffb3ac),
      onPrimary: Color(0xff680008),
      primaryContainer: Color(0xffc4041a),
      onPrimaryContainer: Color(0xffffd2ce),
      secondary: Color(0xff76dc82),
      onSecondary: Color(0xff003911),
      secondaryContainer: Color(0xff047d30),
      onSecondaryContainer: Color(0xffbaffbb),
      tertiary: Color(0xffffb869),
      onTertiary: Color(0xff482900),
      tertiaryContainer: Color(0xff8c5400),
      onTertiaryContainer: Color(0xffffd5ac),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff1f0f0e),
      onSurface: Color(0xfffcdbd8),
      onSurfaceVariant: Color(0xffe6bdb9),
      outline: Color(0xffad8884),
      outlineVariant: Color(0xff5d3f3d),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xfffcdbd8),
      inversePrimary: Color(0xffc00018),
      primaryFixed: Color(0xffffdad6),
      onPrimaryFixed: Color(0xff410003),
      primaryFixedDim: Color(0xffffb3ac),
      onPrimaryFixedVariant: Color(0xff930010),
      secondaryFixed: Color(0xff92f99c),
      onSecondaryFixed: Color(0xff002107),
      secondaryFixedDim: Color(0xff76dc82),
      onSecondaryFixedVariant: Color(0xff00531d),
      tertiaryFixed: Color(0xffffdcbb),
      onTertiaryFixed: Color(0xff2c1700),
      tertiaryFixedDim: Color(0xffffb869),
      onTertiaryFixedVariant: Color(0xff683d00),
      surfaceDim: Color(0xff1f0f0e),
      surfaceBright: Color(0xff493432),
      surfaceContainerLowest: Color(0xff190a09),
      surfaceContainerLow: Color(0xff281715),
      surfaceContainer: Color(0xff2d1b19),
      surfaceContainerHigh: Color(0xff382523),
      surfaceContainerHighest: Color(0xff44302e),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  static ColorScheme darkMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffffd2cd),
      surfaceTint: Color(0xffffb3ac),
      onPrimary: Color(0xff540005),
      primaryContainer: Color(0xffff544e),
      onPrimaryContainer: Color(0xff000000),
      secondary: Color(0xff8cf396),
      onSecondary: Color(0xff002d0c),
      secondaryContainer: Color(0xff3ea451),
      onSecondaryContainer: Color(0xff000000),
      tertiary: Color(0xffffd5ab),
      onTertiary: Color(0xff3a2000),
      tertiaryContainer: Color(0xffc48333),
      onTertiaryContainer: Color(0xff000000),
      error: Color(0xffffd2cc),
      onError: Color(0xff540003),
      errorContainer: Color(0xffff5449),
      onErrorContainer: Color(0xff000000),
      surface: Color(0xff1f0f0e),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xfffdd2ce),
      outline: Color(0xffd0a9a5),
      outlineVariant: Color(0xffac8884),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xfffcdbd8),
      inversePrimary: Color(0xff950010),
      primaryFixed: Color(0xffffdad6),
      onPrimaryFixed: Color(0xff2d0001),
      primaryFixedDim: Color(0xffffb3ac),
      onPrimaryFixedVariant: Color(0xff73000a),
      secondaryFixed: Color(0xff92f99c),
      onSecondaryFixed: Color(0xff001604),
      secondaryFixedDim: Color(0xff76dc82),
      onSecondaryFixedVariant: Color(0xff004014),
      tertiaryFixed: Color(0xffffdcbb),
      onTertiaryFixed: Color(0xff1d0d00),
      tertiaryFixedDim: Color(0xffffb869),
      onTertiaryFixedVariant: Color(0xff502e00),
      surfaceDim: Color(0xff1f0f0e),
      surfaceBright: Color(0xff553f3d),
      surfaceContainerLowest: Color(0xff110404),
      surfaceContainerLow: Color(0xff2b1917),
      surfaceContainer: Color(0xff362321),
      surfaceContainerHigh: Color(0xff422e2c),
      surfaceContainerHighest: Color(0xff4e3836),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme());
  }

  static ColorScheme darkHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffffecea),
      surfaceTint: Color(0xffffb3ac),
      onPrimary: Color(0xff000000),
      primaryContainer: Color(0xffffaea6),
      onPrimaryContainer: Color(0xff220001),
      secondary: Color(0xffc3ffc2),
      onSecondary: Color(0xff000000),
      secondaryContainer: Color(0xff72d87f),
      onSecondaryContainer: Color(0xff000f02),
      tertiary: Color(0xffffedde),
      onTertiary: Color(0xff000000),
      tertiaryContainer: Color(0xfffeb35f),
      onTertiaryContainer: Color(0xff150800),
      error: Color(0xffffece9),
      onError: Color(0xff000000),
      errorContainer: Color(0xffffaea4),
      onErrorContainer: Color(0xff220001),
      surface: Color(0xff1f0f0e),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffffffff),
      outline: Color(0xffffecea),
      outlineVariant: Color(0xffe2b9b5),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xfffcdbd8),
      inversePrimary: Color(0xff950010),
      primaryFixed: Color(0xffffdad6),
      onPrimaryFixed: Color(0xff000000),
      primaryFixedDim: Color(0xffffb3ac),
      onPrimaryFixedVariant: Color(0xff2d0001),
      secondaryFixed: Color(0xff92f99c),
      onSecondaryFixed: Color(0xff000000),
      secondaryFixedDim: Color(0xff76dc82),
      onSecondaryFixedVariant: Color(0xff001604),
      tertiaryFixed: Color(0xffffdcbb),
      onTertiaryFixed: Color(0xff000000),
      tertiaryFixedDim: Color(0xffffb869),
      onTertiaryFixedVariant: Color(0xff1d0d00),
      surfaceDim: Color(0xff1f0f0e),
      surfaceBright: Color(0xff614b48),
      surfaceContainerLowest: Color(0xff000000),
      surfaceContainerLow: Color(0xff2d1b19),
      surfaceContainer: Color(0xff3f2b2a),
      surfaceContainerHigh: Color(0xff4b3634),
      surfaceContainerHighest: Color(0xff57413f),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme());
  }

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
    useMaterial3: true,
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,
    textTheme: textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    ),
    scaffoldBackgroundColor: colorScheme.background,
    canvasColor: colorScheme.surface,
  );

  List<ExtendedColor> get extendedColors => [];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
