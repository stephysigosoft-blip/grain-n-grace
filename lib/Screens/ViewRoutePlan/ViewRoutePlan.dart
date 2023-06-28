import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/RouteplanController.dart';
import 'package:grain_n_grace/Screens/NoDataFound/NoDataFound.dart';
import 'package:grain_n_grace/Screens/ViewRoutePlan/CustomRoutes.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import 'RoutePlan.dart';

class ViewRRoutePlan extends StatelessWidget {
  ViewRRoutePlan({Key? key}) : super(key: key);
  RouteplanController routeplanController = Get.put(RouteplanController());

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
                : routeplanController.routeList.isEmpty
                    ?  const NoDataFount()
                    : ListView.builder(
                        itemCount: routeplanController.routeList.length,
                        itemBuilder: (context, i) {
                          return route(
                            data: routeplanController.routeList[i],
                          );
                        }))));
  }
}
