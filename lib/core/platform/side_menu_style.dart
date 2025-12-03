import 'package:easy_sidemenu/easy_sidemenu.dart';
import 'package:flutter/material.dart';
import 'package:sacco_admin/core/utilities/colors.dart';
import 'package:sizer/sizer.dart';

final menuStyle = SideMenuStyle(
  displayMode: SideMenuDisplayMode.open,
  decoration: BoxDecoration(),
  openSideMenuWidth: 15.w,
 // compactSideMenuWidth: 10,
  hoverColor: Colors.blue[100],
  selectedColor: AppColors.primary,
  selectedIconColor: Colors.white,
  unselectedIconColor: Colors.black54,
  backgroundColor: Colors.white,
  selectedTitleTextStyle: TextStyle(color: Colors.white),
  unselectedTitleTextStyle: TextStyle(color: Colors.black54),
  iconSize: 20,
  itemBorderRadius: const BorderRadius.all(
    Radius.circular(5.0),
  ),
  showTooltip: true,
  //showHamburger: true,
  itemHeight: 40.0,
  itemInnerSpacing: 8.0,
  itemOuterPadding: const EdgeInsets.symmetric(horizontal: 5.0),
  toggleColor: Colors.black54,

  // Additional properties for expandable items
  selectedTitleTextStyleExpandable: TextStyle(color: Colors.white), // Adjust the style as needed
  unselectedTitleTextStyleExpandable: TextStyle(color: Colors.black54), // Adjust the style as needed
  selectedIconColorExpandable: Colors.white, // Adjust the color as needed
  unselectedIconColorExpandable: Colors.black54, // Adjust the color as needed
  arrowCollapse: Colors.blueGrey, // Adjust the color as needed
  arrowOpen: Colors.lightBlueAccent, // Adjust the color as needed
  iconSizeExpandable: 24.0, // Adjust the size as needed
);