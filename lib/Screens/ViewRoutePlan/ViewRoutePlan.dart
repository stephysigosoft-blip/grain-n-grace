import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/RouteplanController.dart';
import 'package:grain_n_grace/Model/Routeplanmodel.dart';
import 'package:grain_n_grace/Screens/NoDataFound/NoDataFound.dart';
import 'package:grain_n_grace/Screens/ViewRoutePlan/CustomRoutes.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import 'RoutePlan.dart';

class ViewRRoutePlan extends StatefulWidget {
  ViewRRoutePlan({Key? key}) : super(key: key);

  @override
  State<ViewRRoutePlan> createState() => _ViewRRoutePlanState();
}

class _ViewRRoutePlanState extends State<ViewRRoutePlan> {
  RouteplanController routeplanController = Get.put(RouteplanController());

  ScrollController scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.removeListener(scrollControllerAction);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      // limit = 10;
      Get.find<RouteplanController>().itemCount =
          Get.find<RouteplanController>().itemCount + 10;
      Get.find<RouteplanController>().startCount =
          Get.find<RouteplanController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<RouteplanController>().loadMore(true);
      List<RoutPlan> data = await Get.find<RouteplanController>().routeplan();
      List<RoutPlan> routeList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          routeList.add(e);
        }
        Get.find<RouteplanController>().routeList.addAll(routeList);
        Get.find<RouteplanController>().update();
      }
      print('array length:${Get.find<RouteplanController>().routeList.length}');
      Get.find<RouteplanController>().loadMore(false);
      Get.find<RouteplanController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(
        builder: (context, orientation, deviceType) => Scaffold(
            backgroundColor: bgGray,
            appBar: AppBar(
              backgroundColor: colorPrimary,
              titleSpacing: 0,
              elevation: 1,
              centerTitle: false,
              leading: InkWell(
                onTap: () {
                  Get.back();
                },
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                ),
              ),
              title: const Text(
                Strings.viewRoutPlan,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontFamily: 'Poppins-Regular',
                    fontWeight: FontWeight.bold),
              ),
              actions: [
                InkWell(
                  onTap: () {
                    Get.to(const NotificationsListing());
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 15),
                    child: Image.asset(
                      'lib/Assets/Images/bell.png',
                      width: 25,
                      height: 25,
                    ),
                  ),
                )
              ],
            ),
            body: Obx(() => routeplanController.isLoading.value
                ? const Center(
                    child: CircularProgressIndicator(
                      color: colorPrimary,
                    ),
                  )
                : SingleChildScrollView(
                    controller: scrollController,
                    child: routeplanController.routeList == 0
                        ? NoDataWidget()
                        : Column(
                            children: [
                              ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount:
                                      routeplanController.routeList.length,
                                  itemBuilder: (context, i) {
                                    return route(
                                      data: routeplanController.routeList[i],
                                    );
                                  }),
                              routeplanController.loadMore.value
                                  ? const Center(
                                      child: CircularProgressIndicator(),
                                    )
                                  : SizedBox()
                            ],
                          ),
                  ))));
  }
}
