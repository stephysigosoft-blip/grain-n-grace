import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:grain_n_grace/Controllers/RouteplanController.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/ViewRoutePlan/RoutePlan.dart';

class CustomRouts extends StatefulWidget {
  final String routes;
  final String date;
  const CustomRouts({Key? key, required this.routes, required this.date})
      : super(key: key);
  @override
  State<CustomRouts> createState() => _CustomRoutsState();
}

class _CustomRoutsState extends State<CustomRouts> {
  RouteplanController routeplanController = Get.put(RouteplanController());

  // CustomRouts({required this.route, required this.date});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: SizedBox(
              height: 35,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        flex: 2,
                        child: RichText(
                          text: TextSpan(
                            text: "Route",
                            style: TextStyle(
                              fontFamily: "Poppins-Regular",
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                            children: [
                              TextSpan(
                                text: "  :",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Flexible(
                        flex: 3,
                        child: Text(
                          widget.routes,
                          style: TextStyle(
                            color: Colors.grey.shade800,
                            fontFamily: "Poppins-Regular",
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Flexible(
                        flex: 2,
                        child: RichText(
                          text: TextSpan(
                            text: "Date",
                            style: TextStyle(
                              fontFamily: "Poppins-Regular",
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                            children: [
                              TextSpan(
                                text: "  :",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Flexible(
                        flex: 3,
                        child: Text(
                          widget.date,
                          style: TextStyle(
                            color: Colors.grey.shade800,
                            fontFamily: "Poppins-Regular",
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}