import 'package:easy_sidemenu/easy_sidemenu.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sacco_admin/core/platform/side_menu_style.dart';
import 'package:sacco_admin/core/utilities/colors.dart';
import 'package:sacco_admin/features/membership/presentation/pages/membership.dart';
import 'package:sizer/sizer.dart';

class SideMenuWidget extends StatefulWidget {
  const SideMenuWidget({super.key});

  @override
  State<SideMenuWidget> createState() => _SideMenuWidgetState();
}

class _SideMenuWidgetState extends State<SideMenuWidget> {
 PageController pageController = PageController();
  SideMenuController sideMenu = SideMenuController();



@override
void initState() {
  // Connect SideMenuController and PageController together
  sideMenu.addListener((index) {
    pageController.jumpToPage(index);
  });
  super.initState();
}




@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SideMenu(
          controller: sideMenu,
          style:menuStyle ,
          title: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("LOGO", style: TextStyle(color:AppColors.background,fontSize: 40),),
              ),
              Divider(color: Colors.grey.shade50,)
            ],
          ),
        //  footer: Text('demo'),
          onDisplayModeChanged: (mode) {
          
          },
          items: [
 
   SideMenuItem(
      title: 'Membership',
      onTap: (index, _) {
        sideMenu.changePage(index);
        context.go("/membership");
      },
      icon: Icon(Icons.person),
      // badgeContent: Text(
      //   '3',
      //   style: TextStyle(color: Colors.white),
      // ),
    ),
     SideMenuItem(
      title: 'Loans',
      onTap: (index, _) {
        sideMenu.changePage(index);
        context.go("/loans");
      },
      icon: Icon(Icons.money),
      // badgeContent: Text(
      //   '3',
      //   style: TextStyle(color: Colors.white),
      // ),
    ),
      SideMenuItem(
      title: 'Savings',
      onTap: (index, _) {
        sideMenu.changePage(index);
         context.go("/savings");
      },
      icon: Icon(Icons.dashboard),
      // badgeContent: Text(
      //   '3',
      //   style: TextStyle(color: Colors.white),
      // ),
    ),
       SideMenuItem(
      title: 'Transactions',
      onTap: (index, _) {
        sideMenu.changePage(index);
         context.go("/transactions");
       
      },
      icon: Icon(Icons.dashboard),
      // badgeContent: Text(
      //   '3',
      //   style: TextStyle(color: Colors.white),
      // ),
    ),
    ],
        ),
        Expanded(
          child: PageView(
            controller: pageController,
            children: [
              // Container(
              //   child: Center(
              //     child: Text('Dashboard'),
              //   ),
              // ),
            // Membership(),
           
            ],
          ),
        ),
      ],
    ),
  );
}
}



