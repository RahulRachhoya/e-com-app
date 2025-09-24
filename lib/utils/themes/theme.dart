import 'package:ecommerce/utils/themes/custom_themes/appbar_theme.dart';
import 'package:ecommerce/utils/themes/custom_themes/bottom_sheet_theme.dart';
import 'package:ecommerce/utils/themes/custom_themes/checkbox_theme.dart';
import 'package:ecommerce/utils/themes/custom_themes/chip_theme.dart';
import 'package:ecommerce/utils/themes/custom_themes/elevated_button_theme.dart';
import 'package:ecommerce/utils/themes/custom_themes/outlined_button_theme.dart';
import 'package:ecommerce/utils/themes/custom_themes/text_field_theme.dart';
import 'package:ecommerce/utils/themes/custom_themes/text_theme.dart';
import 'package:flutter/material.dart';

class EAppTheme {
  EAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    textTheme: ETextTheme.lightTextTheme,
    scaffoldBackgroundColor: Colors.white,
    elevatedButtonTheme: AElevatedButtonTheme.lightElevatedButtonTheme,
    inputDecorationTheme: ETextFieldTheme.lightInputDecorationTheme,
    chipTheme: EChipTheme.lightChipTheme,
    appBarTheme: EAppBarTheme.lightAppBarTheme,
    bottomSheetTheme: EBottomSheetTheme.lightBottomSheetTheme,
    outlinedButtonTheme: EOutlinedButtonTheme.lightOutlinedButtonTheme,
    checkboxTheme: ECheckboxTheme.lightCheckboxTheme,
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    primaryColor: Colors.blue,
    textTheme: ETextTheme.darkTextTheme,
    scaffoldBackgroundColor: Colors.black,
    elevatedButtonTheme: AElevatedButtonTheme.darkElevatedButtonTheme,
    inputDecorationTheme: ETextFieldTheme.darkInputDecorationTheme,
    chipTheme: EChipTheme.darkChipTheme,
    appBarTheme: EAppBarTheme.darkAppBarTheme,
    bottomSheetTheme: EBottomSheetTheme.darkBottomSheetTheme,
    outlinedButtonTheme: EOutlinedButtonTheme.darkOutlinedButtonTheme,
    checkboxTheme: ECheckboxTheme.darkCheckboxTheme,
  );
}
