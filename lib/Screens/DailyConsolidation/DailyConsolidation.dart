import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/DailyConsolidation/CommonItem.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class DailyConsolidation extends StatefulWidget {
  const DailyConsolidation({Key? key}) : super(key: key);

  @override
  State<DailyConsolidation> createState() => _DailyConsolidationState();
}

class _DailyConsolidationState extends State<DailyConsolidation> {
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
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
          title: Text(
            Strings.dailyConsolidation,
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
        body: SingleChildScrollView(
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 170,
                      height: 45,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: Colors.grey.shade400)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 15,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "From Date",
                                  style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontFamily: 'Poppins-Regular',
                                      fontSize: 12),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: Text(
                                    "01 Jul 2022",
                                    style: TextStyle(
                                        fontFamily: 'Poppins-Regular',
                                        fontSize: 13,
                                        color: Colors.grey.shade800,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.calendar_today_outlined,
                                color: Colors.grey.shade700,
                              ))
                        ],
                      ),
                    ),
                    Container(
                      width: 170,
                      height: 50,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: Colors.grey.shade400)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 15,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 25),
                                  child: Text(
                                    "To Date",
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontFamily: 'Poppins-Regular',
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 5),
                                  child: Text(
                                    "06 Jul 2022",
                                    style: TextStyle(
                                        fontFamily: 'Poppins-Regular',
                                        fontSize: 13,
                                        color: Colors.grey.shade800,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.calendar_today_outlined,
                                color: Colors.grey.shade700,
                              ))
                        ],
                      ),
                    )
                  ],
                ),
                Container(
                  width: double.infinity,
                  height: 65,
                  margin: EdgeInsets.only(top: 2.h, left: 15, right: 15),
                  padding: EdgeInsets.only(
                    left: 15,
                    right: 15,
                  ),
                  // margin: EdgeInsets.only(bottom:
                  // 10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(80)),
                      border: Border.all(color: Colors.grey.shade300)),
                  child: DropdownSearch<String>(
                    popupProps: PopupProps.menu(
                      showSelectedItems: true,
                      showSearchBox: true,
                      // textStyle: TextStyle(
                      //     color: colorPrimary.withOpacity(0.5),
                      //     fontSize: 12,
                      //     fontFamily: 'Poppins-Regular',
                      //     fontWeight: FontWeight.bold),
                    ),
                    items: [
                      "Distributor A",
                      "Distributor B",
                      "Distributor C",
                      'Distributor D'
                    ],
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
                        label: Text(
                          Strings.distributor_name,
                          style: TextStyle(
                              color: colorPrimary.withOpacity(0.5),
                              fontSize: 12,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    dropdownButtonProps: DropdownButtonProps(
                      icon: Image.asset(
                        'lib/Assets/Images/upanddownarrow.png',
                        height: 14,
                        width: 14,
                        color: Colors.grey.shade900,
                      ),
                    ),
                    onChanged: print,
                    selectedItem: "Distributor A",
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(right: 15, top: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Container(
                          height: 35,
                          width: 120,
                          decoration: BoxDecoration(
                              color: colorPrimary,
                              borderRadius: BorderRadius.circular(100)),
                          child: Center(
                            child: Text(
                              "SUBMIT",
                              style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                CustomContainer(),
                SizedBox(
                  height: 10,
                ),
                CustomContainer(),
                SizedBox(
                  height: 10,
                ),
                CustomContainer(),
                SizedBox(
                  height: 10,
                ),
                CustomContainer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
