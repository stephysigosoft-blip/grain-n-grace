import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/Entry/CustomEntryList.dart';
import 'package:grain_n_grace/Screens/Expense/CustomExpenseList.dart';
import 'package:sizer/sizer.dart';

import '../Notifications/NotificationsListing.dart';

class Entry extends StatelessWidget {
  const Entry({Key? key}) : super(key: key);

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
            Strings.entry,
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
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              Container(
                width: double.infinity,
                height: 65,
                margin: EdgeInsets.only(top: 1.h, left: 15, right: 15),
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
                    textStyle: TextStyle(
                        color: colorPrimary.withOpacity(0.5),
                        fontSize: 12,
                        fontFamily: 'Poppins-Regular',
                        fontWeight: FontWeight.bold),
                  ),
                  items: [
                    "Territory A",
                    "Territory B",
                    "Territory C",
                    'Territory D'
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
                  selectedItem: Strings.distributerName1,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 118,
                      height: 35,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: colorPrimary),
                      child: Center(
                        child: Text(
                          Strings.lastonemonth,
                          style: TextStyle(
                              fontFamily: "Poppins-Regular",
                              color: Colors.white,
                              fontSize: 11),
                        ),
                      ),
                    ),
                    Container(
                      width: 118,
                      height: 35,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.white),
                      child: Center(
                        child: Text(
                          Strings.lastthreemonth,
                          style: TextStyle(
                              fontFamily: "Poppins-Regular",
                              color: Colors.grey.shade800,
                              fontSize: 11),
                        ),
                      ),
                    ),
                    Container(
                      width: 118,
                      height: 35,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.white),
                      child: Center(
                        child: Text(
                          Strings.lastoneyear,
                          style: TextStyle(
                              fontFamily: "Poppins-Regular",
                              color: Colors.grey.shade800,
                              fontSize: 11),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 118,
                        height: 35,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: colorPrimary),
                        child: Center(
                          child: Text(
                            Strings.submit,
                            style: TextStyle(
                                fontFamily: "Poppins-Regular",
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                    child: ListView.builder(
                  itemCount: 18,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return EntryExpantionTile(
                        title: Container(
                            child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          padding:
                              EdgeInsets.only(left: 10, right: 10, bottom: 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 4,
                                child: Text(Strings.customerName,
                                    style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 13,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: "Poppins-Regular")),
                              ),
                              Text(" : ",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 13,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: "Poppins-Regular")),
                              SizedBox(
                                width: 5,
                              ),
                              Expanded(
                                flex: 3,
                                child: Text("Customer A",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "Poppins-Regular")),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          padding:
                              EdgeInsets.only(left: 10, right: 10, bottom: 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 4,
                                child: Text(Strings.customerGroup,
                                    style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 13,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: "Poppins-Regular")),
                              ),
                              Text(" : ",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 13,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: "Poppins-Regular")),
                              SizedBox(
                                width: 5,
                              ),
                              Expanded(
                                flex: 3,
                                child: Text("Group B",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "Poppins-Regular")),
                              ),
                            ],
                          ),
                        ),

                        // MySeparator(
                        //   color: lineColor,
                        //   height: 1,
                        // ),
                      ],
                    )));
                  },
                )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
