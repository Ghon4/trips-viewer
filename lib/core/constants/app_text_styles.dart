import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Page title "Items" - H3/Inter equivalent
  static TextStyle get pageTitle => GoogleFonts.agdasima(
    fontSize: 32,
    fontWeight: FontWeight.w400,
    color: AppColors.primaryText,
    height: 1.2,
  );
  
  // Trip card title - H6/Regular
  static TextStyle get tripCardTitle => GoogleFonts.agdasima(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.primaryText,
    height: 1.2,
  );
  
  // Date text - S1/Regular
  static TextStyle get dateText => GoogleFonts.agdasima(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.dateText,
    height: 1.2,
  );
  
  // Status badge - P2/Regular
  static TextStyle get statusBadge => GoogleFonts.agdasima(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.primaryText,
    height: 1.2,
  );
  
  // Task count - S1/Regular
  static TextStyle get taskCount => GoogleFonts.agdasima(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.taskCountText,
    height: 1.2,
  );
  
  // Logo text
  static TextStyle get logo => GoogleFonts.agdasima(
    fontSize: 50,
    fontWeight: FontWeight.w600,
    color: AppColors.accent,
    height: 1.2,
  );
  
  // Navigation text
  static TextStyle get navigation => GoogleFonts.agdasima(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.primaryText,
    height: 1.2,
  );
  
  // Secondary navigation text
  static TextStyle get secondaryNavigation => GoogleFonts.agdasima(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
    height: 1.2,
  );
}
