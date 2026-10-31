// ignore_for_file: overridden_fields, annotate_overrides

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:shared_preferences/shared_preferences.dart';

const kThemeModeKey = '__theme_mode__';

SharedPreferences? _prefs;

abstract class FlutterFlowTheme {
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();

  static ThemeMode get themeMode {
    final darkMode = _prefs?.getBool(kThemeModeKey);
    return darkMode == null
        ? ThemeMode.system
        : darkMode
            ? ThemeMode.dark
            : ThemeMode.light;
  }

  static void saveThemeMode(ThemeMode mode) => mode == ThemeMode.system
      ? _prefs?.remove(kThemeModeKey)
      : _prefs?.setBool(kThemeModeKey, mode == ThemeMode.dark);

  static FlutterFlowTheme of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkModeTheme()
        : LightModeTheme();
  }

  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary;
  late Color secondary;
  late Color tertiary;
  late Color alternate;
  late Color primaryText;
  late Color secondaryText;
  late Color primaryBackground;
  late Color secondaryBackground;
  late Color accent1;
  late Color accent2;
  late Color accent3;
  late Color accent4;
  late Color success;
  late Color warning;
  late Color error;
  late Color info;

  late Color customColor1;
  late Color customColor3;
  late Color customColor4;
  late Color customColor5;
  late Color customColor6;
  late Color customColor8;
  late Color customColor9;
  late Color customColor11;
  late Color customColor12;
  late Color customColor13;
  late Color customColor14;
  late Color customColor16;
  late Color customColor17;
  late Color customColor18;
  late Color customColor19;
  late Color customColor20;
  late Color customColor21;
  late Color customColor22;
  late Color customColor23;
  late Color customColor24;
  late Color customColor25;
  late Color neutral100;
  late Color labelColorLightPrimary;
  late Color labelColorDarkPrimary;
  late Color lighterText;
  late Color w5WPurple;
  late Color stroke;
  late Color labelMainTextDefault;
  late Color globalGray100;
  late Color dividerThinBackgroundDefault;
  late Color inputTextFilled;
  late Color inputBackgroundDefault;
  late Color radioBackgroundDefault;
  late Color radioBorderActive;
  late Color radioBackgroundActive;
  late Color listPrimaryTextDefault;
  late Color radioBorderDefault;
  late Color keyPrimary0;
  late Color uIColorsDanger;
  late Color foundationBlueDark;
  late Color navGray;
  late Color m3SysLightOnSurfaceVariant;
  late Color m3SysLightOnSecondary;
  late Color m3SysLightOnSurface;
  late Color sectionHeaderTextDefault;
  late Color inputTextPlaceholder;
  late Color inputBorderDefault;
  late Color chipTextDefault;
  late Color chipBackgroundDefault;
  late Color chipBorderDefault;
  late Color checkboxBackgroundDefault;
  late Color checkboxBorderDefault;
  late Color buttonBrandSolidBackgroundDefault;
  late Color foundationBlueNormal;
  late Color greyDark;
  late Color greySoft1;
  late Color greyMedium;
  late Color transparentGreyDark;
  late Color blue500;
  late Color greySoft2;
  late Color darik;
  late Color blueDark;

  FFDesignTokens get designToken => FFDesignTokens(this);

  @Deprecated('Use displaySmallFamily instead')
  String get title1Family => displaySmallFamily;
  @Deprecated('Use displaySmall instead')
  TextStyle get title1 => typography.displaySmall;
  @Deprecated('Use headlineMediumFamily instead')
  String get title2Family => typography.headlineMediumFamily;
  @Deprecated('Use headlineMedium instead')
  TextStyle get title2 => typography.headlineMedium;
  @Deprecated('Use headlineSmallFamily instead')
  String get title3Family => typography.headlineSmallFamily;
  @Deprecated('Use headlineSmall instead')
  TextStyle get title3 => typography.headlineSmall;
  @Deprecated('Use titleMediumFamily instead')
  String get subtitle1Family => typography.titleMediumFamily;
  @Deprecated('Use titleMedium instead')
  TextStyle get subtitle1 => typography.titleMedium;
  @Deprecated('Use titleSmallFamily instead')
  String get subtitle2Family => typography.titleSmallFamily;
  @Deprecated('Use titleSmall instead')
  TextStyle get subtitle2 => typography.titleSmall;
  @Deprecated('Use bodyMediumFamily instead')
  String get bodyText1Family => typography.bodyMediumFamily;
  @Deprecated('Use bodyMedium instead')
  TextStyle get bodyText1 => typography.bodyMedium;
  @Deprecated('Use bodySmallFamily instead')
  String get bodyText2Family => typography.bodySmallFamily;
  @Deprecated('Use bodySmall instead')
  TextStyle get bodyText2 => typography.bodySmall;

  String get displayLargeFamily => typography.displayLargeFamily;
  bool get displayLargeIsCustom => typography.displayLargeIsCustom;
  TextStyle get displayLarge => typography.displayLarge;
  String get displayMediumFamily => typography.displayMediumFamily;
  bool get displayMediumIsCustom => typography.displayMediumIsCustom;
  TextStyle get displayMedium => typography.displayMedium;
  String get displaySmallFamily => typography.displaySmallFamily;
  bool get displaySmallIsCustom => typography.displaySmallIsCustom;
  TextStyle get displaySmall => typography.displaySmall;
  String get headlineLargeFamily => typography.headlineLargeFamily;
  bool get headlineLargeIsCustom => typography.headlineLargeIsCustom;
  TextStyle get headlineLarge => typography.headlineLarge;
  String get headlineMediumFamily => typography.headlineMediumFamily;
  bool get headlineMediumIsCustom => typography.headlineMediumIsCustom;
  TextStyle get headlineMedium => typography.headlineMedium;
  String get headlineSmallFamily => typography.headlineSmallFamily;
  bool get headlineSmallIsCustom => typography.headlineSmallIsCustom;
  TextStyle get headlineSmall => typography.headlineSmall;
  String get titleLargeFamily => typography.titleLargeFamily;
  bool get titleLargeIsCustom => typography.titleLargeIsCustom;
  TextStyle get titleLarge => typography.titleLarge;
  String get titleMediumFamily => typography.titleMediumFamily;
  bool get titleMediumIsCustom => typography.titleMediumIsCustom;
  TextStyle get titleMedium => typography.titleMedium;
  String get titleSmallFamily => typography.titleSmallFamily;
  bool get titleSmallIsCustom => typography.titleSmallIsCustom;
  TextStyle get titleSmall => typography.titleSmall;
  String get labelLargeFamily => typography.labelLargeFamily;
  bool get labelLargeIsCustom => typography.labelLargeIsCustom;
  TextStyle get labelLarge => typography.labelLarge;
  String get labelMediumFamily => typography.labelMediumFamily;
  bool get labelMediumIsCustom => typography.labelMediumIsCustom;
  TextStyle get labelMedium => typography.labelMedium;
  String get labelSmallFamily => typography.labelSmallFamily;
  bool get labelSmallIsCustom => typography.labelSmallIsCustom;
  TextStyle get labelSmall => typography.labelSmall;
  String get bodyLargeFamily => typography.bodyLargeFamily;
  bool get bodyLargeIsCustom => typography.bodyLargeIsCustom;
  TextStyle get bodyLarge => typography.bodyLarge;
  String get bodyMediumFamily => typography.bodyMediumFamily;
  bool get bodyMediumIsCustom => typography.bodyMediumIsCustom;
  TextStyle get bodyMedium => typography.bodyMedium;
  String get bodySmallFamily => typography.bodySmallFamily;
  bool get bodySmallIsCustom => typography.bodySmallIsCustom;
  TextStyle get bodySmall => typography.bodySmall;

  Typography get typography => ThemeTypography(this);
}

class LightModeTheme extends FlutterFlowTheme {
  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary = const Color(0xFF4B39EF);
  late Color secondary = const Color(0xFF39D2C0);
  late Color tertiary = const Color(0xFFEE8B60);
  late Color alternate = const Color(0xFFE0E3E7);
  late Color primaryText = const Color(0xFF14181B);
  late Color secondaryText = const Color(0xFF57636C);
  late Color primaryBackground = const Color(0xFFF1F4F8);
  late Color secondaryBackground = const Color(0xFFFFFFFF);
  late Color accent1 = const Color(0x4C4B39EF);
  late Color accent2 = const Color(0x4D39D2C0);
  late Color accent3 = const Color(0x4DEE8B60);
  late Color accent4 = const Color(0xCCFFFFFF);
  late Color success = const Color(0xFF249689);
  late Color warning = const Color(0xFFF9CF58);
  late Color error = const Color(0xFFFF5963);
  late Color info = const Color(0xFFFFFFFF);

  late Color customColor1 = const Color(0xFF49454F);
  late Color customColor3 = const Color(0xFF000000);
  late Color customColor4 = const Color(0xFF1D1B20);
  late Color customColor5 = const Color(0xFF1E1E1E);
  late Color customColor6 = const Color(0xFF767680);
  late Color customColor8 = const Color(0xFF000000);
  late Color customColor9 = const Color(0xFF1A1A1A);
  late Color customColor11 = const Color(0xFFE1E1E2);
  late Color customColor12 = const Color(0xFFE1E1E2);
  late Color customColor13 = const Color(0xFFBABABA);
  late Color customColor14 = const Color(0xFF1E1E1E);
  late Color customColor16 = const Color(0xFFD9D9D9);
  late Color customColor17 = const Color(0xFF0C0C0D);
  late Color customColor18 = const Color(0xFF0C0C0D);
  late Color customColor19 = const Color(0xFF757575);
  late Color customColor20 = const Color(0xFFF5F5F5);
  late Color customColor21 = const Color(0xFF757575);
  late Color customColor22 = const Color(0xFFE6E6E6);
  late Color customColor23 = const Color(0xFF2C2C2C);
  late Color customColor24 = const Color(0xFF757575);
  late Color customColor25 = const Color(0xFFAC7F5E);
  late Color neutral100 = const Color(0xFF101010);
  late Color labelColorLightPrimary = const Color(0xFF000000);
  late Color labelColorDarkPrimary = const Color(0xFFFFFFFF);
  late Color lighterText = const Color(0xFF31373D);
  late Color w5WPurple = const Color(0xFF5A3D8B);
  late Color stroke = const Color(0xFFECEDF0);
  late Color labelMainTextDefault = const Color(0xFF27272A);
  late Color globalGray100 = const Color(0xFF27272A);
  late Color dividerThinBackgroundDefault = const Color(0xFFEBEBF0);
  late Color inputTextFilled = const Color(0xFF27272A);
  late Color inputBackgroundDefault = const Color(0xFFFFFFFF);
  late Color radioBackgroundDefault = const Color(0xFFF5F5FA);
  late Color radioBorderActive = const Color(0xFF1A94FF);
  late Color radioBackgroundActive = const Color(0xFF1A94FF);
  late Color listPrimaryTextDefault = const Color(0xFF27272A);
  late Color radioBorderDefault = const Color(0xFFDDDDE3);
  late Color keyPrimary0 = const Color(0xFFFFFFFF);
  late Color uIColorsDanger = const Color(0xFFEA352B);
  late Color foundationBlueDark = const Color(0xFF1A1E25);
  late Color navGray = const Color(0xFF7D7F88);
  late Color m3SysLightOnSurfaceVariant = const Color(0xFF49454F);
  late Color m3SysLightOnSecondary = const Color(0xFFFFFFFF);
  late Color m3SysLightOnSurface = const Color(0xFF1D1B20);
  late Color sectionHeaderTextDefault = const Color(0xFF27272A);
  late Color inputTextPlaceholder = const Color(0xFF80808A);
  late Color inputBorderDefault = const Color(0xFFDDDDE3);
  late Color chipTextDefault = const Color(0xFF27272A);
  late Color chipBackgroundDefault = const Color(0xFFFFFFFF);
  late Color chipBorderDefault = const Color(0xFFDDDDE3);
  late Color checkboxBackgroundDefault = const Color(0xFFF5F5FA);
  late Color checkboxBorderDefault = const Color(0xFFDDDDE3);
  late Color buttonBrandSolidBackgroundDefault = const Color(0xFF1A94FF);
  late Color foundationBlueNormal = const Color(0xFF222831);
  late Color greyDark = const Color(0xFF252B5C);
  late Color greySoft1 = const Color(0xFFF6F5F8);
  late Color greyMedium = const Color(0xFF53587A);
  late Color transparentGreyDark = const Color(0xB03F467C);
  late Color blue500 = const Color(0xFF357AE9);
  late Color greySoft2 = const Color(0xFFECEDF3);
  late Color darik = const Color(0xFF252B5C);
  late Color blueDark = const Color(0xFF182E51);
}

abstract class Typography {
  String get displayLargeFamily;
  bool get displayLargeIsCustom;
  TextStyle get displayLarge;
  String get displayMediumFamily;
  bool get displayMediumIsCustom;
  TextStyle get displayMedium;
  String get displaySmallFamily;
  bool get displaySmallIsCustom;
  TextStyle get displaySmall;
  String get headlineLargeFamily;
  bool get headlineLargeIsCustom;
  TextStyle get headlineLarge;
  String get headlineMediumFamily;
  bool get headlineMediumIsCustom;
  TextStyle get headlineMedium;
  String get headlineSmallFamily;
  bool get headlineSmallIsCustom;
  TextStyle get headlineSmall;
  String get titleLargeFamily;
  bool get titleLargeIsCustom;
  TextStyle get titleLarge;
  String get titleMediumFamily;
  bool get titleMediumIsCustom;
  TextStyle get titleMedium;
  String get titleSmallFamily;
  bool get titleSmallIsCustom;
  TextStyle get titleSmall;
  String get labelLargeFamily;
  bool get labelLargeIsCustom;
  TextStyle get labelLarge;
  String get labelMediumFamily;
  bool get labelMediumIsCustom;
  TextStyle get labelMedium;
  String get labelSmallFamily;
  bool get labelSmallIsCustom;
  TextStyle get labelSmall;
  String get bodyLargeFamily;
  bool get bodyLargeIsCustom;
  TextStyle get bodyLarge;
  String get bodyMediumFamily;
  bool get bodyMediumIsCustom;
  TextStyle get bodyMedium;
  String get bodySmallFamily;
  bool get bodySmallIsCustom;
  TextStyle get bodySmall;
}

class ThemeTypography extends Typography {
  ThemeTypography(this.theme);

  final FlutterFlowTheme theme;

  String get displayLargeFamily => 'Inter Tight';
  bool get displayLargeIsCustom => false;
  TextStyle get displayLarge => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 64.0,
      );
  String get displayMediumFamily => 'Inter Tight';
  bool get displayMediumIsCustom => false;
  TextStyle get displayMedium => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 44.0,
      );
  String get displaySmallFamily => 'Inter Tight';
  bool get displaySmallIsCustom => false;
  TextStyle get displaySmall => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 36.0,
      );
  String get headlineLargeFamily => 'Inter Tight';
  bool get headlineLargeIsCustom => false;
  TextStyle get headlineLarge => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 32.0,
      );
  String get headlineMediumFamily => 'Inter Tight';
  bool get headlineMediumIsCustom => false;
  TextStyle get headlineMedium => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 28.0,
      );
  String get headlineSmallFamily => 'Inter Tight';
  bool get headlineSmallIsCustom => false;
  TextStyle get headlineSmall => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 24.0,
      );
  String get titleLargeFamily => 'Inter Tight';
  bool get titleLargeIsCustom => false;
  TextStyle get titleLarge => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 20.0,
      );
  String get titleMediumFamily => 'Inter Tight';
  bool get titleMediumIsCustom => false;
  TextStyle get titleMedium => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 18.0,
      );
  String get titleSmallFamily => 'Inter Tight';
  bool get titleSmallIsCustom => false;
  TextStyle get titleSmall => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 16.0,
      );
  String get labelLargeFamily => 'Inter';
  bool get labelLargeIsCustom => false;
  TextStyle get labelLarge => GoogleFonts.inter(
        color: theme.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 16.0,
      );
  String get labelMediumFamily => 'Inter';
  bool get labelMediumIsCustom => false;
  TextStyle get labelMedium => GoogleFonts.inter(
        color: theme.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 14.0,
      );
  String get labelSmallFamily => 'Inter';
  bool get labelSmallIsCustom => false;
  TextStyle get labelSmall => GoogleFonts.inter(
        color: theme.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
  String get bodyLargeFamily => 'Inter';
  bool get bodyLargeIsCustom => false;
  TextStyle get bodyLarge => GoogleFonts.inter(
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 16.0,
      );
  String get bodyMediumFamily => 'Inter';
  bool get bodyMediumIsCustom => false;
  TextStyle get bodyMedium => GoogleFonts.inter(
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 14.0,
      );
  String get bodySmallFamily => 'Inter';
  bool get bodySmallIsCustom => false;
  TextStyle get bodySmall => GoogleFonts.inter(
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
}

class DarkModeTheme extends FlutterFlowTheme {
  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary = const Color(0xFF4B39EF);
  late Color secondary = const Color(0xFF39D2C0);
  late Color tertiary = const Color(0xFFEE8B60);
  late Color alternate = const Color(0xFF262D34);
  late Color primaryText = const Color(0xFFFFFFFF);
  late Color secondaryText = const Color(0xFF95A1AC);
  late Color primaryBackground = const Color(0xFF1D2428);
  late Color secondaryBackground = const Color(0xFF14181B);
  late Color accent1 = const Color(0x4C4B39EF);
  late Color accent2 = const Color(0x4D39D2C0);
  late Color accent3 = const Color(0x4DEE8B60);
  late Color accent4 = const Color(0xB2262D34);
  late Color success = const Color(0xFF249689);
  late Color warning = const Color(0xFFF9CF58);
  late Color error = const Color(0xFFFF5963);
  late Color info = const Color(0xFFFFFFFF);

  late Color customColor1 = const Color(0xFF49454F);
  late Color customColor3 = const Color(0xFF000000);
  late Color customColor4 = const Color(0xFF1D1B20);
  late Color customColor5 = const Color(0xFF1E1E1E);
  late Color customColor6 = const Color(0xFF767680);
  late Color customColor8 = const Color(0xFF000000);
  late Color customColor9 = const Color(0xFF1A1A1A);
  late Color customColor11 = const Color(0xFFE1E1E2);
  late Color customColor12 = const Color(0xFFE1E1E2);
  late Color customColor13 = const Color(0xFFBABABA);
  late Color customColor14 = const Color(0xFF1E1E1E);
  late Color customColor16 = const Color(0xFFD9D9D9);
  late Color customColor17 = const Color(0xFF0C0C0D);
  late Color customColor18 = const Color(0xFF0C0C0D);
  late Color customColor19 = const Color(0xFF757575);
  late Color customColor20 = const Color(0xFFF5F5F5);
  late Color customColor21 = const Color(0xFF757575);
  late Color customColor22 = const Color(0xFFE6E6E6);
  late Color customColor23 = const Color(0xFF2C2C2C);
  late Color customColor24 = const Color(0xFF757575);
  late Color customColor25 = const Color(0xFFAC7F5E);
  late Color neutral100 = const Color(0xFF101010);
  late Color labelColorLightPrimary = const Color(0xFF000000);
  late Color labelColorDarkPrimary = const Color(0xFFFFFFFF);
  late Color lighterText = const Color(0xFF31373D);
  late Color w5WPurple = const Color(0xFF5A3D8B);
  late Color stroke = const Color(0xFFECEDF0);
  late Color labelMainTextDefault = const Color(0xFF27272A);
  late Color globalGray100 = const Color(0xFF27272A);
  late Color dividerThinBackgroundDefault = const Color(0xFFEBEBF0);
  late Color inputTextFilled = const Color(0xFF27272A);
  late Color inputBackgroundDefault = const Color(0xFFFFFFFF);
  late Color radioBackgroundDefault = const Color(0xFFF5F5FA);
  late Color radioBorderActive = const Color(0xFF1A94FF);
  late Color radioBackgroundActive = const Color(0xFF1A94FF);
  late Color listPrimaryTextDefault = const Color(0xFF27272A);
  late Color radioBorderDefault = const Color(0xFFDDDDE3);
  late Color keyPrimary0 = const Color(0xFFFFFFFF);
  late Color uIColorsDanger = const Color(0xFFEA352B);
  late Color foundationBlueDark = const Color(0xFF1A1E25);
  late Color navGray = const Color(0xFF7D7F88);
  late Color m3SysLightOnSurfaceVariant = const Color(0xFF49454F);
  late Color m3SysLightOnSecondary = const Color(0xFFFFFFFF);
  late Color m3SysLightOnSurface = const Color(0xFF1D1B20);
  late Color sectionHeaderTextDefault = const Color(0xFF27272A);
  late Color inputTextPlaceholder = const Color(0xFF80808A);
  late Color inputBorderDefault = const Color(0xFFDDDDE3);
  late Color chipTextDefault = const Color(0xFF27272A);
  late Color chipBackgroundDefault = const Color(0xFFFFFFFF);
  late Color chipBorderDefault = const Color(0xFFDDDDE3);
  late Color checkboxBackgroundDefault = const Color(0xFFF5F5FA);
  late Color checkboxBorderDefault = const Color(0xFFDDDDE3);
  late Color buttonBrandSolidBackgroundDefault = const Color(0xFF1A94FF);
  late Color foundationBlueNormal = const Color(0xFF222831);
  late Color greyDark = const Color(0xFF252B5C);
  late Color greySoft1 = const Color(0xFFF6F5F8);
  late Color greyMedium = const Color(0xFF53587A);
  late Color transparentGreyDark = const Color(0xB03F467C);
  late Color blue500 = const Color(0xFF357AE9);
  late Color greySoft2 = const Color(0xFFECEDF3);
  late Color darik = const Color(0xFF252B5C);
  late Color blueDark = const Color(0xFF182E51);
}

class FFDesignTokens {
  const FFDesignTokens(this.theme);
  final FlutterFlowTheme theme;
  FFSpacing get spacing => const FFSpacing();
  FFRadius get radius => const FFRadius();
  FFShadows get shadow => FFShadows(theme);
}

class FFSpacing {
  const FFSpacing();
  double get xs => 4.0;
  double get sm => 8.0;
  double get md => 16.0;
  double get lg => 24.0;
  double get xl => 32.0;
}

class FFRadius {
  const FFRadius();
  double get sm => 8.0;
  double get md => 16.0;
  double get lg => 24.0;
  double get full => 9999.0;
}

class FFShadows {
  const FFShadows(this.theme);
  final FlutterFlowTheme theme;
  BoxShadow get sm => const BoxShadow(
      blurRadius: 3.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 1.0),
      spreadRadius: 0.0);
  BoxShadow get md => const BoxShadow(
      blurRadius: 6.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 3.0),
      spreadRadius: 0.0);
  BoxShadow get lg => const BoxShadow(
      blurRadius: 15.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 8.0),
      spreadRadius: 0.0);
  BoxShadow get xl => const BoxShadow(
      blurRadius: 25.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 16.0),
      spreadRadius: 0.0);
}

extension TextStyleHelper on TextStyle {
  TextStyle override({
    TextStyle? font,
    String? fontFamily,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    FontStyle? fontStyle,
    bool useGoogleFonts = false,
    TextDecoration? decoration,
    double? lineHeight,
    List<Shadow>? shadows,
    String? package,
  }) {
    if (useGoogleFonts && fontFamily != null && fontFamily.isNotEmpty) {
      font = GoogleFonts.getFont(fontFamily,
          fontWeight: fontWeight ?? this.fontWeight,
          fontStyle: fontStyle ?? this.fontStyle);
    }

    return font != null
        ? font.copyWith(
            color: color ?? this.color,
            fontSize: fontSize ?? this.fontSize,
            letterSpacing: letterSpacing ?? this.letterSpacing,
            fontWeight: fontWeight ?? this.fontWeight,
            fontStyle: fontStyle ?? this.fontStyle,
            decoration: decoration,
            height: lineHeight,
            shadows: shadows,
          )
        : copyWith(
            fontFamily: fontFamily,
            package: package,
            color: color,
            fontSize: fontSize,
            letterSpacing: letterSpacing,
            fontWeight: fontWeight,
            fontStyle: fontStyle,
            decoration: decoration,
            height: lineHeight,
            shadows: shadows,
          );
  }
}
