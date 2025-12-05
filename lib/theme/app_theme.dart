import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Colors.green;
  static final ThemeData lightTheme = ThemeData.light().copyWith(
    //Color primario
    primaryColor: primary,

    appBarTheme: AppBarTheme(
      backgroundColor: primary,
      elevation: 20,
      foregroundColor: Colors.white,
    ),

    listTileTheme: ListTileThemeData(iconColor: primary),

    //Estilos de las aplicaciones de la aplicación
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Colors.green),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: Colors.white,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: primary,
        //shadowColor: Colors.indigo,
        //backgroundColor: AppTheme.primary,
        shape: StadiumBorder(),
      ),
    ),
    /*
    sliderTheme: SliderThemeData(
      activeTrackColor: AppTheme.primary,
      inactiveTrackColor: AppTheme.primary,
      thumbColor: AppTheme.primary
    ),
    */

    //decorar mis inputs
    inputDecorationTheme: InputDecorationTheme(
      floatingLabelStyle: TextStyle(color: primary),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: primary),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: primary),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
    ),
  );
}
