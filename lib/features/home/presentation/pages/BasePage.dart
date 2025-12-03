import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sacco_admin/core/platform/side_menu.dart';
import 'package:sacco_admin/core/size_config.dart';

import 'package:sizer/sizer.dart';
import 'package:web/web.dart' as web;

class BasePageAdmin extends StatefulWidget {
  final Widget? child; // Allow the child to be null
  final String selectedRoute;
  const BasePageAdmin({
    super.key,
    this.child,
    required this.selectedRoute,
  });

  @override
  _BasePageAdminState createState() => _BasePageAdminState();
}

class _BasePageAdminState extends State<BasePageAdmin> {
 

  @override
  void initState() {
    // Prevent browser back button from working
    web.window.history.pushState(null, 'Home', web.window.location.href);
    web.window.onPopState.listen((web.PopStateEvent event) {
      // Override the back button action
      web.window.history.pushState(null, 'Home', web.window.location.href);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final sc = SizeConfig(context: context);
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isLargeScreen = screenWidth > 950;
    final bool isMediumScreen = screenWidth > 600 && screenWidth <= 950;
    screenWidth * (isLargeScreen || isMediumScreen ? 0.25 : 0.05);
    //final res = context.watch<LandsAdminCubit>().state.payload.land;
    // logger.wtf(res);
    return PopScope(
      canPop: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
       
            // Large screen layout
            return Scaffold(
              body: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Container(
                  //   color: Colors.white,
                  //   padding: const EdgeInsets.symmetric(
                  //     vertical: 20,
                  //   ),
                  //   child: Padding(
                  //     padding: EdgeInsets.only(
                  //         left: isLargeScreen || isMediumScreen ? 15.0 : 70,
                  //         top: isLargeScreen || isMediumScreen ? 0 : 10),
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Image.asset(
                  //           AppImage.logo,
                  //           height: 7.0.h,
                  //         ),
                  //         const SizedBox()
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 1),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 15.w,
                            //hapa we are checking the selected route then navigaing only if it's different
                            child: SideMenuWidget(),
                          ),
                          Expanded(
                            child: widget.child ??
                                Container(
                                  color: Colors.black,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          
          
        },
      ),
    );
  }
}
