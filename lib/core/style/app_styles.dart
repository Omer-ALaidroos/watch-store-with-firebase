
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:watchstore/core/style/app_colors.dart';

class AppStyles {
  static TextStyle primaryHeadLinesStyle = TextStyle(
      fontFamily:'Urbanist' ,
      fontSize: 30,
      fontWeight: FontWeight.bold,
      color: AppColors.primaryColor);

  static TextStyle subtitlesStyles = TextStyle(
      fontFamily:'Urbanist' ,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: AppColors.secondaryColor);

  static TextStyle black16w500Style = TextStyle(
      fontFamily: 'Urbanist',
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: AppColors.blackColor);

  static TextStyle grey12MediumStyle = TextStyle(
      fontFamily: 'Urbanist',
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: AppColors.greyColor);

  static TextStyle black15BoldStyle = TextStyle(
      fontFamily: 'Urbanist',
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: Colors.black);

  static TextStyle black18BoldStyle = TextStyle(
      fontFamily: 'Urbanist',
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black);
}
