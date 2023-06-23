import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:grain_n_grace/Controllers/RouteplanController.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/ViewRoutePlan/CustomRoutes.dart';
import 'package:intl/intl.dart';

class route extends StatelessWidget {
  route({
    Key? key,
  }) : super(key: key);
  RouteplanController routeplanController = Get.put(RouteplanController());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 335,
      margin: EdgeInsets.symmetric(horizontal: 15),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                RichText(
                    text: TextSpan(
                        text: "Name of associate",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            color: Colors.grey.shade700,
                            fontSize: 13),
                        children: [
                      TextSpan(
                        text: "         :",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            color: Colors.grey.shade700,
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ])),
                SizedBox(
                  width: 15,
                ),
                Text(
                  routeplanController.routeList.first.nameOfAssociative,
                  style: TextStyle(
                      fontFamily: "Poppins-Regular",
                      color: Colors.grey.shade700,
                      fontSize: 13,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                RichText(
                    text: TextSpan(
                        text: "From Date",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            color: Colors.grey.shade700,
                            fontSize: 13),
                        children: [
                      TextSpan(
                        text: "                          :",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            color: Colors.grey.shade700,
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ])),
                SizedBox(
                  width: 15,
                ),
                Text(
                  DateFormat('yyyy MMM dd')
                      .format(routeplanController.routeList.first.fromDate),
                  style: TextStyle(
                      fontFamily: "Poppins-Regular",
                      color: Colors.grey.shade700,
                      fontSize: 13,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                RichText(
                    text: TextSpan(
                        text: "To Date",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            color: Colors.grey.shade700,
                            fontSize: 13),
                        children: [
                      TextSpan(
                        text: "                               :",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            color: Colors.grey.shade700,
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ])),
                SizedBox(
                  width: 15,
                ),
                Text(
                  DateFormat('yyyy MMM dd')
                      .format(routeplanController.routeList.first.toDate),
                  style: TextStyle(
                      fontFamily: "Poppins-Regular",
                      color: Colors.grey.shade700,
                      fontSize: 13,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                RichText(
                    text: TextSpan(
                        text: "Created Date",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            color: Colors.grey.shade700,
                            fontSize: 13),
                        children: [
                      TextSpan(
                        text: "                    :",
                        style: TextStyle(
                            fontFamily: "Poppins-Regular",
                            color: Colors.grey.shade700,
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ])),
                SizedBox(
                  width: 15,
                ),
                Text(
                  DateFormat('yyyy MMM dd').format(
                      routeplanController.routeList.first.createdDate),
                  style: TextStyle(
                      fontFamily: "Poppins-Regular",
                      color: Colors.grey.shade700,
                      fontSize: 13,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
            Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child:
          ListView.builder(
              itemCount: routeplanController.routePlan.length,
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (BuildContext context, i) {
                return CustomRouts(routes: routeplanController.routePlan[i].route,date: DateFormat('yyyy MMM dd').format(
                      routeplanController.routePlan[i].date));
              }),
            ))
        ],
      ),
    );
  }
}
