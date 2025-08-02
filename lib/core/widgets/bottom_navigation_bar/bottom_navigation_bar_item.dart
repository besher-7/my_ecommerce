import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

BottomNavigationBarItem bottomNavBarItem({
  required String icon,
  required String label,
}) {
  return BottomNavigationBarItem(
    tooltip: label,
    icon: SvgPicture.asset(icon),
    label: '',
  );
}
