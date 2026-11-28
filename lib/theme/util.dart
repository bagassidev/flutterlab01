import 'package:material_ui/material_ui.dart';

TextTheme createTextTheme(BuildContext context,
    String bodyFontString,
    String displayFontString,) {
  TextTheme baseTextTheme = Theme
      .of(context)
      .textTheme;
/*  TextTheme bodyTextTheme = GoogleFonts.getTextTheme(
    bodyFontString,
    baseTextTheme,
  );
  TextTheme displayTextTheme = GoogleFonts.getTextTheme(
    displayFontString,
    baseTextTheme,
  );*/
  TextTheme textTheme = baseTextTheme.copyWith(
    bodyLarge: baseTextTheme.bodyLarge,
    bodyMedium: baseTextTheme.bodyMedium,
    bodySmall: baseTextTheme.bodySmall,
    labelLarge: baseTextTheme.labelLarge,
    labelMedium: baseTextTheme.labelMedium,
    labelSmall: baseTextTheme.labelSmall,
  );
  return textTheme;
}
