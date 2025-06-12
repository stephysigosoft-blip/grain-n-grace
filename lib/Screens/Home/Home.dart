// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HomeController.dart';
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
import 'package:package_info_plus/package_info_plus.dart';

import 'package:sizer/sizer.dart';
import 'package:store_redirect/store_redirect.dart';
import 'package:upgrader/upgrader.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Brochures/Brochures.dart';
import 'NavigationDrawer/CustomerItems.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String versionCode = "1.0.0";

  @override
  void initState() {
    super.initState();
    _printVersionCode();
  }

  void _printVersionCode() async {
    final packageInfo = await PackageInfo.fromPlatform();
    print('App version: ${packageInfo.version}');
    setState(() {
      versionCode = packageInfo.version;
    });
  }

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
          key: scaffoldKey,
          appBar: AppBar(
            backgroundColor: colorPrimary,
            titleSpacing: 0,
            elevation: 1,
            centerTitle: false,
            leading: InkWell(
                onTap: () {
                  if (scaffoldKey.currentState!.isDrawerOpen) {
                    scaffoldKey.currentState!.closeDrawer();
                  } else {
                    scaffoldKey.currentState!.openDrawer();
                  }
                },
                child: Icon(
                  Icons.menu,
                  color: Colors.white,
                )),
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
                              SvgPicture.asset(
                                "lib/Assets/Images/SVG/dashboard.svg",
                                width: 25,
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
                      ExpansionTile(
                        expandedCrossAxisAlignment: CrossAxisAlignment.start,
                        expandedAlignment: Alignment.topLeft,
                        leading: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: SvgPicture.asset(
                            "lib/Assets/Images/SVG/customer.svg",
                            width: 25,
                          ),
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
                      ExpansionTile(
                        leading: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: SvgPicture.asset(
                            "lib/Assets/Images/SVG/sales.svg",
                            width: 25,
                          ),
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
                      ExpansionTile(
                        leading: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: SvgPicture.asset(
                            "lib/Assets/Images/SVG/employee.svg",
                            width: 25,
                          ),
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
                      ExpansionTile(
                        leading: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: SvgPicture.asset(
                            "lib/Assets/Images/SVG/payment.svg",
                            width: 25,
                          ),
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
                      ExpansionTile(
                        leading: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: SvgPicture.asset(
                            "lib/Assets/Images/SVG/expense.svg",
                            width: 25,
                          ),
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
                      ExpansionTile(
                        leading: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: SvgPicture.asset(
                            "lib/Assets/Images/SVG/reports.svg",
                            width: 25,
                            color: Color(0xff554625),
                          ),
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
                              SvgPicture.asset(
                                "lib/Assets/Images/SVG/notification.svg",
                                width: 25,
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
                      ExpansionTile(
                        leading: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: SvgPicture.asset(
                            "lib/Assets/Images/SVG/chef.svg",
                            width: 25,
                          ),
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
                      ExpansionTile(
                        leading: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: SvgPicture.asset(
                            "lib/Assets/Images/SVG/competitor.svg",
                            width: 25,
                          ),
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
                            children: [
                              SvgPicture.asset(
                                "lib/Assets/Images/SVG/brochures.svg",
                                width: 25,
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
                      ExpansionTile(
                        leading: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: SvgPicture.asset(
                            "lib/Assets/Images/SVG/settings.svg",
                            width: 25,
                          ),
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
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Text("v$versionCode",
                          style: TextStyle(
                              fontFamily: "Poppins-Regular",
                              color: Color(0xff554625),
                              fontWeight: FontWeight.bold,
                              fontSize: 14)),
                      SizedBox(
                        height: 5,
                      ),
                      UpgradeAlert(
                          child: InkWell(
                        onTap: () {
                          StoreRedirect.redirect(
                              androidAppId: "com.salesspark", iOSAppId: "");
                        },
                        child: Container(
                          child: Align(
                            alignment: Alignment.center,
                            child: Text("Check for update"),
                          ),
                        ),
                      )),
                      SizedBox(
                        height: 20,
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
