import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:glue_admin/common/common.dart';
import 'package:glue_admin/common/services/sidebar_controller.dart';
import 'package:glue_admin/global/global_sidebar_widget.dart';
import '../route/route.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(SidebarController());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ScrollController horizontalScrollController = ScrollController();
  final ScrollController verticalScrollController = ScrollController();
  final RxString currentRoute = '/login'.obs;
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ScreenUtilInit(
          designSize: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
          builder: (context, child) {
            return GetMaterialApp(
                initialRoute: RoutName.login,
                getPages: GetXRouter.route,
                theme: ThemeData(
                  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
                  useMaterial3: true,
                  fontFamily: 'Inter',
                  canvasColor: Colors.transparent,
                  bottomSheetTheme: const BottomSheetThemeData(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    modalElevation: 0,
                    modalBarrierColor: Colors.transparent,
                    modalBackgroundColor: Colors.transparent,
                  ),
                ),
                debugShowCheckedModeBanner: false,
                defaultTransition: Transition.cupertino,
                navigatorObservers: [
                  GetObserver(
                    (routing) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        currentRoute.value = Get.routing.current;
                      });
                    },
                  ),
                ],
                builder: (context, widget) {
                  return Overlay(
                    initialEntries: [
                      OverlayEntry(
                        builder: (context) => MediaQuery(
                          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                          child: Obx(() {
                            if (currentRoute.value == RoutName.login) {
                              return Scaffold(
                                backgroundColor: Colors.white,
                                body: widget!,
                              );
                            } else {
                              return Scaffold(
                                backgroundColor: Colors.white,
                                appBar: PreferredSize(
                                  preferredSize: Size.fromHeight(80),
                                  child: Container(
                                    height: 80,
                                    color: CommonColor.gray2,
                                    padding: EdgeInsets.symmetric(horizontal: 16),
                                    child: Row(
                                      children: [
                                        Image.asset('assets/icons/icon.png'),
                                        const SizedBox(width: 13),
                                        SvgPicture.asset('assets/icons/GLUE.svg')
                                      ],
                                    ),
                                  ),
                                ),
                                body: Scrollbar(
                                  controller: horizontalScrollController,
                                  thumbVisibility: true,
                                  trackVisibility: true,
                                  child: Scrollbar(
                                    controller: verticalScrollController,
                                    thumbVisibility: true,
                                    trackVisibility: true,
                                    notificationPredicate: (notification) => notification.depth == 1,
                                    child: SingleChildScrollView(
                                      controller: horizontalScrollController,
                                      scrollDirection: Axis.horizontal,
                                      child: Container(
                                        width: MediaQuery.of(context).size.width > 1600 ? MediaQuery.of(context).size.width : 1600,
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [const GlobalSidebarWidget(), Expanded(child: widget!)],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }
                          }),
                        ),
                      ),
                    ],
                  );
                });
          },
        );
      },
    );
  }
}
