import 'package:assement_task/utils/colors.dart';
import 'package:assement_task/utils/size_extension.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextTheme {
  static String fontFamily = GoogleFonts.poppins().fontFamily ?? "Poppins";
  static TextStyle xlarge(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 32.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );
  static TextStyle large(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 20.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );
  static TextStyle light(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 16.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );
  static TextStyle h1(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w800,
    fontSize: 28.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );

  static TextStyle largeh2(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 22.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );

  static TextStyle h2(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 18.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );
  static TextStyle h3(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 16.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );
  static TextStyle h4(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );
  static TextStyle h5(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 12.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );
  static TextStyle h6(BuildContext context) => TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 11.sp,
    color: Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black,
    fontFamily: fontFamily,
  );
  static TextStyle hint = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColor.black,
    fontFamily: fontFamily,
  );

  static TextStyle nxlarge = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 32.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );
  static TextStyle nlarge = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 20.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );
  static TextStyle nlight = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 16.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );
  static TextStyle nh1 = TextStyle(
    fontWeight: FontWeight.w800,
    fontSize: 28.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );

  static TextStyle nlargeh2 = TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 22.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );

  static TextStyle nh2 = TextStyle(
    fontWeight: FontWeight.w700,
    fontSize: 18.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );
  static TextStyle nh3 = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 16.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );
  static TextStyle nh4 = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 14.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );
  static TextStyle nh5 = TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 12.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );
  static TextStyle nh6 = TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 11.sp,
    color: AppColor.black,
    fontFamily: fontFamily,
  );
  static TextStyle hintN = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColor.black,
    fontFamily: fontFamily,
  );
}
