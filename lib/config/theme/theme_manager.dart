import 'package:evently_app/core/recourcese/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeManager{
  static final ThemeData light = ThemeData(
    dividerColor: ColorsManager.white,
    scaffoldBackgroundColor: ColorsManager.whiteBlue,
    useMaterial3: false,
    primaryColor: ColorsManager.blue,
   cardTheme: CardTheme(
      color: ColorsManager.white
   ),
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManager.whiteBlue,
      foregroundColor: ColorsManager.blue,
      titleTextStyle:GoogleFonts.roboto(fontSize: 22,fontWeight: FontWeight.w400,color: ColorsManager.blue) ,
    centerTitle: true,

    ),
        inputDecorationTheme: InputDecorationTheme(
          prefixIconColor:ColorsManager.gray ,
          suffixIconColor: ColorsManager.gray,
          labelStyle: GoogleFonts.inter(fontSize: 16.sp,fontWeight: FontWeight.w500,color: ColorsManager.gray),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: ColorsManager.gray,width: 1.w)
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: ColorsManager.blue,width: 1.w)
          ),
          errorBorder:OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: ColorsManager.red,width: 1.w)
          ) ,
          focusedErrorBorder:OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: ColorsManager.red,width: 1.w)
          ) ,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape:RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.h)
            ) ,
            backgroundColor: ColorsManager.blue,
            foregroundColor: ColorsManager.white,
            textStyle: GoogleFonts.inter(fontSize: 20.sp,fontWeight:FontWeight.w500,color: ColorsManager.white ),
          )
        ),
        iconTheme: IconThemeData(color: ColorsManager.white),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: ColorsManager.white,
          unselectedItemColor: ColorsManager.white,
        ),
        bottomAppBarTheme: BottomAppBarTheme(
          color: ColorsManager.blue,
          shape: CircularNotchedRectangle(),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: ColorsManager.blue,
          foregroundColor: ColorsManager.white,
          shape: StadiumBorder(
              side: BorderSide(color: ColorsManager.white,width: 4)
          ),
        ),
        textTheme: TextTheme(
          titleLarge:  TextStyle(fontSize: 14,
              fontWeight: FontWeight.w500,
              color: ColorsManager.black),
      titleSmall: GoogleFonts.inter(fontSize: 16.sp,
          color: ColorsManager.black,
          fontWeight: FontWeight.w500),
      headlineSmall:  GoogleFonts.inter(fontSize: 14.sp,
        fontWeight: FontWeight.w400,
        color: ColorsManager.white),
      headlineLarge:  GoogleFonts.inter(fontSize: 24.sp,
          fontWeight: FontWeight.bold,
          color: ColorsManager.white),
          labelSmall: GoogleFonts.inter(fontSize: 14,fontWeight: FontWeight.bold,color: ColorsManager.blue),
           titleMedium:  GoogleFonts.inter(fontSize: 14.sp,
               fontWeight: FontWeight.bold,
               color: ColorsManager.black),
          labelMedium: GoogleFonts.inter(fontSize: 20.sp,fontWeight: FontWeight.bold,color: ColorsManager.black),
       headlineMedium: GoogleFonts.inter(fontSize:20 ,
           fontWeight: FontWeight.bold,
           color: ColorsManager.blue),
          labelLarge: GoogleFonts.inter(fontSize: 16.sp,
              fontWeight:FontWeight.w500,
              color: ColorsManager.black )
    ),

    );



  static final ThemeData dark =ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ColorsManager.darkBlue,
    useMaterial3: false,
    primaryColor: ColorsManager.darkBlue,
    dividerColor: ColorsManager.darkBlue,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManager.darkBlue,
      foregroundColor: ColorsManager.blue,
      titleTextStyle:GoogleFonts.roboto(fontSize: 22,fontWeight: FontWeight.w400,color: ColorsManager.blue) ,
      centerTitle: true,

    ),
    cardTheme: CardTheme(
        color: ColorsManager.darkBlue
    ),
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor:ColorsManager.ofWhite ,
      suffixIconColor: ColorsManager.ofWhite,
      labelStyle: GoogleFonts.inter(fontSize: 16.sp,fontWeight: FontWeight.w500,
          color: ColorsManager.ofWhite),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: ColorsManager.blue,width: 1.w)
      ),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: ColorsManager.blue,width: 1.w)
      ),
      errorBorder:OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: ColorsManager.red,width: 1.w)
      ) ,
      focusedErrorBorder:OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: ColorsManager.red,width: 1.w)
      ) ,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape:RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.h)
          ) ,
          backgroundColor: ColorsManager.blue,
          foregroundColor: ColorsManager.white,
          textStyle: GoogleFonts.inter(fontSize: 20.sp,fontWeight:FontWeight.w500,color: ColorsManager.white ),
        )
    ),
    iconTheme: IconThemeData(color: ColorsManager.white),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.transparent,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: ColorsManager.ofWhite,
      unselectedItemColor: ColorsManager.ofWhite,
    ),
    bottomAppBarTheme: BottomAppBarTheme(
      color: ColorsManager.darkBlue,
      shape: CircularNotchedRectangle(),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: ColorsManager.darkBlue,
      foregroundColor: ColorsManager.ofWhite,
      shape: StadiumBorder(
          side: BorderSide(color: ColorsManager.ofWhite,width: 4)
      ),
    ),
    textTheme: TextTheme(
      titleSmall: GoogleFonts.inter(fontSize: 16.sp,
          color: ColorsManager.ofWhite,
          fontWeight: FontWeight.w500),
      headlineSmall:  GoogleFonts.inter(fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: ColorsManager.white),
      headlineLarge:  GoogleFonts.inter(fontSize: 24.sp,
          fontWeight: FontWeight.bold,
          color: ColorsManager.white),
      labelSmall: GoogleFonts.inter(fontSize: 14,
          fontWeight: FontWeight.bold,
          color: ColorsManager.blue),
      titleMedium:  GoogleFonts.inter(fontSize: 14.sp,
          fontWeight: FontWeight.bold,
          color: ColorsManager.ofWhite),
      labelLarge: GoogleFonts.inter(fontSize: 16.sp,
          fontWeight: FontWeight.w500,
          color: ColorsManager.ofWhite),
      labelMedium: GoogleFonts.inter(fontSize: 20.sp,
          fontWeight: FontWeight.bold,
          color: ColorsManager.ofWhite),
      headlineMedium: GoogleFonts.inter(fontSize:20 ,
          fontWeight: FontWeight.bold,
          color: ColorsManager.blue),
      titleLarge:  TextStyle(fontSize: 14,
          fontWeight: FontWeight.w500,
          color: ColorsManager.ofWhite),


    ),


  );

}