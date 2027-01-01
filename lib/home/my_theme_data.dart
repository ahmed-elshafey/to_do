import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class MyThemeData {
  static final lightTheme = ThemeData(
    /// Define the primary color
    primaryColor: AppColors.primaryLightColor,
    /// Set a color for the scaffold
    scaffoldBackgroundColor: AppColors.backgroundLightColor,
    /// Set the theme for the appBar
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.primaryLightColor,
      elevation: 0,
    ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: AppColors.primaryLightColor,
        showUnselectedLabels: false,
        unselectedItemColor: AppColors.grayColor,
        /// TO show the notch of the BottomAppBar
        backgroundColor: Colors.transparent,
        elevation: 0,

        // moved from home
        type: BottomNavigationBarType.fixed,
        selectedIconTheme: IconThemeData(size: 22),
        unselectedIconTheme: IconThemeData(size: 22),
        selectedLabelStyle: TextStyle(fontSize: 12, height: 1.0),
        unselectedLabelStyle: TextStyle(fontSize: 12, height: 1.0),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryLightColor,
         shape: StadiumBorder(
             side: BorderSide(
                 color: Colors.white,
                 width: 4
             )
         )
        //RoundedRectangleBorder(
        //   borderRadius: BorderRadius.circular(32),
        //   side: BorderSide(
        //     color: Colors.white,
        //     width: 4
        //   )
        // )
      ),
      textTheme: TextTheme(
      titleLarge: GoogleFonts.poppins(
        fontSize:22,
          fontWeight: FontWeight.bold,
        color: AppColors.whiteColor,
      ),
          titleMedium: GoogleFonts.poppins(
            fontSize:18,
            fontWeight: FontWeight.bold,
            color: AppColors.blackLightColor,
          ),
        titleSmall: GoogleFonts.inter(
          fontSize:20,
          fontWeight: FontWeight.w600,
          color: AppColors.blackLightColor,
        )
  )
  );

  // static final darkTheme = ThemeData(
  //   /// Define the primary color
  //     primaryColor: AppColors.primaryLightColor,
  //     /// Set a color for the scaffold
  //     scaffoldBackgroundColor: AppColors.backgroundDarkColor,
  //     /// Set the theme for the appBar
  //     appBarTheme: AppBarTheme(
  //       backgroundColor: AppColors.primaryLightColor,
  //       elevation: 0,
  //     ),
  //     bottomNavigationBarTheme: BottomNavigationBarThemeData(
  //       selectedItemColor: AppColors.blackDarkColor,
  //       showUnselectedLabels: false,
  //       unselectedItemColor: AppColors.grayColor,
  //       /// TO show the notch of the BottomAppBar
  //       backgroundColor: Colors.transparent,
  //       elevation: 0,
  //
  //       // moved from home
  //       type: BottomNavigationBarType.fixed,
  //       selectedIconTheme: IconThemeData(size: 22),
  //       unselectedIconTheme: IconThemeData(size: 22),
  //       selectedLabelStyle: TextStyle(fontSize: 12, height: 1.0),
  //       unselectedLabelStyle: TextStyle(fontSize: 12, height: 1.0),
  //     ),
  //     floatingActionButtonTheme: FloatingActionButtonThemeData(
  //         backgroundColor: AppColors.primaryLightColor,
  //         shape: StadiumBorder(
  //             side: BorderSide(
  //                 color: Colors.white,
  //                 width: 4
  //             )
  //         )
  //       //RoundedRectangleBorder(
  //       //   borderRadius: BorderRadius.circular(32),
  //       //   side: BorderSide(
  //       //     color: Colors.white,
  //       //     width: 4
  //       //   )
  //       // )
  //     ),
  //     textTheme: TextTheme(
  //         titleLarge: GoogleFonts.poppins(
  //           fontSize:22,
  //           fontWeight: FontWeight.bold,
  //           color: AppColors.backgroundDarkColor,
  //         ),
  //         titleMedium: GoogleFonts.poppins(
  //           fontSize:18,
  //           fontWeight: FontWeight.bold,
  //           color: AppColors.whiteColor,
  //         ),
  //         titleSmall: GoogleFonts.inter(
  //           fontSize:20,
  //           fontWeight: FontWeight.w600,
  //           color: AppColors.whiteColor,
  //         )
  //     ),
  //   bottomSheetTheme: BottomSheetThemeData(
  //   backgroundColor: AppColors.backgroundDarkColor,
  // ),
  // );




}