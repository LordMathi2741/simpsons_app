import 'package:flutter/material.dart';
import 'package:simpsons/common/ui/constants/constants.dart';

class AppTheme{
  static ThemeData lightTheme = ThemeData
      .light()
      .copyWith(
          scaffoldBackgroundColor: primary,
           appBarTheme: AppBarTheme(
             backgroundColor: primary,
             foregroundColor: font,
           ),
           textTheme: TextTheme(
             displayLarge: TextStyle(
               fontSize: displayLarge,
               fontWeight: FontWeight.bold,
               color: font
             ),
             headlineMedium: TextStyle(
               fontSize: headline,
                 fontWeight: FontWeight.bold,
                 color: font
             ),
            titleMedium: TextStyle(
                   fontSize: title,
                   color: font
              ),
             titleLarge: TextStyle(
               fontSize: title,
               color: font
             ),
             bodyMedium: TextStyle(
               fontSize: body,
               color: font
             ),
             labelSmall: TextStyle(
               fontSize: caption,
               color: font
             )
           )
       );
}