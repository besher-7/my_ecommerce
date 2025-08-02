import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyle {
  /// f32
  static TextStyle f32W700 = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
  );

  /// f24
  static TextStyle f24W700 = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle f24W450 = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.lerp(FontWeight.w300, FontWeight.w400, 0.5),
  );

  /// f16
  static TextStyle f16W500 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
  );

  static TextStyle f16W400 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
  );

  static TextStyle f16W700 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle f16W450 = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.lerp(FontWeight.w300, FontWeight.w400, 0.5),
  );

  /// f12
  static TextStyle f12W400 = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
  );

  static TextStyle f12W700 = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle f12W450 = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.lerp(FontWeight.w300, FontWeight.w400, 0.5),
  );

  /// f10
  static TextStyle f10W700 = TextStyle(
    fontSize: 10.sp,
    fontWeight: FontWeight.w700,
  );
}
