// ignore_for_file: prefer_const_constructors

import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';
import 'package:grain_n_grace/Controllers/InternetController.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/ChefItems.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/CompetitorItems.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/EmployeeItems.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/ExpenseItem.dart';
import 'package:grain_n_grace/Screens/Home/HomeItems.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/PaymentItems.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/ReportsItem.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/SalesOrderItems.dart';
import 'package:grain_n_grace/Screens/Home/NavigationDrawer/SettingsItems.dart';
import 'package:grain_n_grace/Screens/Notifications/NotificationsListing.dart';
import 'package:groovin_widgets/groovin_widgets.dart';

import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Brochures/Brochures.dart';
import 'NavigationDrawer/CustomerItems.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}
  NetworkController networkController = Get.put(NetworkController());

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    NetworkController networkController = Get.put(NetworkController());

    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
          appBar: AppBar(
            backgroundColor: colorPrimary,
            titleSpacing: 0,
            elevation: 1,
            centerTitle: false,
            // leading: InkWell(
            //     onTap: () {},
            //     child: ImageIcon(AssetImage("lib/Assets/Images/menu.png"))),
            title: Text(
              Strings.dashboard,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Poppins-Regular',
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              InkWell(
                onTap: () {
                  Get.to(NotificationsListing());
                },
                child: Container(
                  margin: EdgeInsets.only(right: 15),
                  child: Image.asset(
                    'lib/Assets/Images/bell.png',
                    width: 25,
                    height: 25,
                  ),
                ),
              )
            ],
          ),
          backgroundColor: bgGray,
          drawer: Drawer(
            width: 340,
            child: Scaffold(
              body: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                color: bgGray,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      GetBuilder<HomeController>(
                        init: HomeController(),
                        initState: (_) {},
                        builder: (controller) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            height: 80,
                            color: colorPrimary,
                            child: Container(
                              margin: EdgeInsets.only(
                                  bottom: 5, left: 10, right: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Obx(() => Expanded(
                                        child: Text(
                                          'Welcome ${controller.userName}',
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18),
                                        ),
                                      )),
                                  InkWell(
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: Icon(
                                        Icons.close,
                                        color: Colors.white,
                                        size: 21,
                                      )),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            children: [
                              ImageIcon(
                                AssetImage("lib/Assets/Images/dashboard.png"),
                                color: Color(0xff554625),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Text(
                                Strings.dashboard,
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    color: Color(0xff554625),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14),
                              )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      GroovinExpansionTile(
                        expandedCrossAxisAlignment: CrossAxisAlignment.start,
                        expandedAlignment: Alignment.topLeft,
                        leading: ImageIcon(
                          AssetImage(
                            "lib/Assets/Images/customer.png",
                          ),
                          color: Color(0xff554625),
                          size: 25,
                        ),
                        title: Transform(
                          transform: Matrix4.translationValues(-17, 0.0, 0.0),
                          child: Text(
                            Strings.customertxt,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Color(0xff554625),
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        children: [
                          SizedBox(
                            height: 5,
                          ),
                          CustomerItems()
                        ],
                      ),
                      GroovinExpansionTile(
                        leading: ImageIcon(
                          AssetImage(
                            "lib/Assets/Images/sales.png",
                          ),
                          color: Color(0xff554625),
                          size: 25,
                        ),
                        title: Transform(
                          transform: Matrix4.translationValues(-17, 0.0, 0.0),
                          child: Text(
                            Strings.salesorder,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Color(0xff554625),
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        children: [
                          SizedBox(
                            height: 5,
                          ),
                          SalesOderItems()
                        ],
                      ),
                      GroovinExpansionTile(
                        leading: ImageIcon(
                          AssetImage(
                            "lib/Assets/Images/employee.png",
                          ),
                          color: Color(0xff554625),
                          size: 25,
                        ),
                        title: Transform(
                          transform: Matrix4.translationValues(-17, 0.0, 0.0),
                          child: Text(
                            Strings.employee,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Color(0xff554625),
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        children: [
                          SizedBox(
                            height: 5,
                          ),
                          EmployeeItems()
                        ],
                      ),
                      GroovinExpansionTile(
                        leading: ImageIcon(
                          AssetImage(
                            "lib/Assets/Images/payment.png",
                          ),
                          color: Color(0xff554625),
                          size: 25,
                        ),
                        title: Transform(
                          transform: Matrix4.translationValues(-17, 0.0, 0.0),
                          child: Text(
                            Strings.paymenttxt,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Color(0xff554625),
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          PaymentItems()
                        ],
                      ),
                      GroovinExpansionTile(
                        leading: ImageIcon(
                          AssetImage(
                            "lib/Assets/Images/expense.png",
                          ),
                          color: Color(0xff554625),
                          size: 25,
                        ),
                        title: Transform(
                          transform: Matrix4.translationValues(-17, 0.0, 0.0),
                          child: Text(
                            Strings.expenserefurbishment,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Color(0xff554625),
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          ExpenseItem()
                        ],
                      ),
                      GroovinExpansionTile(
                        leading: ImageIcon(
                          AssetImage(
                            "lib/Assets/Images/reports.png",
                          ),
                          color: Color(0xff554625),
                          size: 25,
                        ),
                        title: Transform(
                          transform: Matrix4.translationValues(-17, 0.0, 0.0),
                          child: Text(
                            Strings.reports,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Color(0xff554625),
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        // ignore: prefer_const_literals_to_create_immutables
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          ReportsItems()
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      InkWell(
                        onTap: (() {
                          Get.to(NotificationsListing());
                        }),
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            // ignore: prefer_const_literals_to_create_immutables
                            children: [
                              ImageIcon(
                                AssetImage(
                                    "lib/Assets/Images/notification.png"),
                                color: Color(0xff554625),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Text(
                                Strings.notifications,
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    color: Color(0xff554625),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14),
                              )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      GroovinExpansionTile(
                        leading: ImageIcon(
                          AssetImage(
                            "lib/Assets/Images/chef.png",
                          ),
                          color: Color(0xff554625),
                          size: 25,
                        ),
                        title: Transform(
                          transform: Matrix4.translationValues(-17, 0.0, 0.0),
                          child: Text(
                            Strings.chef,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Color(0xff554625),
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        children: const [
                          SizedBox(
                            height: 10,
                          ),
                          ChefItems()
                        ],
                      ),
                      GroovinExpansionTile(
                        leading: ImageIcon(
                          AssetImage(
                            "lib/Assets/Images/competitor.png",
                          ),
                          color: Color(0xff554625),
                          size: 25,
                        ),
                        title: Transform(
                          transform: Matrix4.translationValues(-17, 0.0, 0.0),
                          child: Text(
                            Strings.competitoranalysiss,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Color(0xff554625),
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        children: const [
                          SizedBox(
                            height: 10,
                          ),
                          CompetitorItems()
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      InkWell(
                        onTap: () {
                          Get.to(Brochures());
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            children: const [
                              ImageIcon(
                                AssetImage("lib/Assets/Images/brochures.png"),
                                color: Color(0xff554625),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Text(
                                Strings.brochures,
                                style: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    color: Color(0xff554625),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14),
                              )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      GroovinExpansionTile(
                        leading: ImageIcon(
                          AssetImage(
                            "lib/Assets/Images/settings.png",
                          ),
                          color: Color(0xff554625),
                          size: 25,
                        ),
                        title: Transform(
                          transform: Matrix4.translationValues(-17, 0.0, 0.0),
                          child: Text(
                            Strings.settings,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Color(0xff554625),
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                        children: const [
                          SettingsItem(),
                          SizedBox(
                            height: 10,
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          body: HomeItems()),
    );
  }
}
