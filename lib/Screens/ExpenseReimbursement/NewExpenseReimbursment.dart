import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/ExpenseReimbursementController.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class NewExpenseReimbursment extends StatelessWidget {
  const NewExpenseReimbursment({Key? key}) : super(key: key);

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
                Strings.newexpensereimbursement,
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
            body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: GetBuilder<ExpenseReimbursementController>(
                  init: ExpenseReimbursementController(),
                  initState: (_) {},
                  builder: (controller) {
                    return controller.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: colorPrimary,
                            ),
                          )
                        : SingleChildScrollView(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Color(0xffD9D9D9),
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.name,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Color(0xffD9D9D9),
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.designation,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Color(0xffD9D9D9),
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.date,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 45,
                                  margin: EdgeInsets.only(
                                      top: 10, left: 15, right: 15),
                                  padding: EdgeInsets.only(
                                    left: 15,
                                    right: 15,
                                  ),
                                  // margin: EdgeInsets.only(bottom:
                                  // 10),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(80)),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  child: DropdownSearch<String>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: true,
                                      showSearchBox: true,
                                      // textStyle: TextStyle(
                                      //     color: colorPrimary.withOpacity(0.7),
                                      //     fontSize: 12,
                                      //     fontFamily: 'Poppins-Regular',
                                      //     fontWeight: FontWeight.bold),
                                    ),
                                    items: [
                                      "Grain N Grace",
                                      "Grain N Grace1",
                                      "Grain N Grace 3"
                                    ],
                                    dropdownDecoratorProps:
                                        DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: Strings.route,
                                        floatingLabelBehavior:
                                            FloatingLabelBehavior.never,
                                        hintStyle: const TextStyle(
                                            color: Colors.black,
                                            fontSize: 14.0,
                                            fontFamily: "Poppins-Regular"),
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
                                    selectedItem: Strings.route,
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 45,
                                  margin: EdgeInsets.only(
                                      top: 10, left: 15, right: 15),
                                  padding: EdgeInsets.only(
                                    left: 15,
                                    right: 15,
                                  ),
                                  // margin: EdgeInsets.only(bottom:
                                  // 10),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(80)),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  child: DropdownSearch<String>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: true,
                                      showSearchBox: true,
                                      // textStyle: TextStyle(
                                      //     color: colorPrimary.withOpacity(0.7),
                                      //     fontSize: 12,
                                      //     fontFamily: 'Poppins-Regular',
                                      //     fontWeight: FontWeight.bold),
                                    ),
                                    items: [
                                      "Grain N Grace",
                                      "Grain N Grace1",
                                      "Grain N Grace 3"
                                    ],
                                    dropdownDecoratorProps:
                                        DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: Strings.customerGroup,
                                        floatingLabelBehavior:
                                            FloatingLabelBehavior.never,
                                        hintStyle: const TextStyle(
                                            color: Colors.black,
                                            fontSize: 14.0,
                                            fontFamily: "Poppins-Regular"),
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
                                    selectedItem: Strings.distributor_name,
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 65,
                                  margin: EdgeInsets.only(left: 15, right: 15),
                                  padding: EdgeInsets.only(
                                    left: 15,
                                    right: 15,
                                  ),
                                  // margin: EdgeInsets.only(bottom:
                                  // 10),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(80)),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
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
                                      "Territory A",
                                      "Territory B",
                                      "Territory C",
                                      'Territory D'
                                    ],
                                    dropdownDecoratorProps:
                                        DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
                                        border: InputBorder.none,
                                        label: Text(
                                          "Mode",
                                          style: TextStyle(
                                              color:
                                                  colorPrimary.withOpacity(0.5),
                                              fontSize: 12,
                                              fontFamily: 'Poppins-Regular',
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ),
                                    dropdownButtonProps: DropdownButtonProps(
                                      icon: Image.asset(
                                        'lib/Assets/Images/Vector.png',
                                        height: 14,
                                        width: 14,
                                        color: Colors.grey.shade900,
                                      ),
                                    ),
                                    onChanged: print,
                                    selectedItem: "Bike",
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: "From: Place name",
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: "To: Place name",
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.kilometer,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Color(0xffD9D9D9),
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.fare,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.da,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.hotalbill,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.Internetxerox,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.couriersothers,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  height: 100,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: Colors.grey.shade400,
                                          width: 1)),
                                  child: Row(
                                    children: [
                                      InkWell(
                                        onTap: (() {}),
                                        child: Container(
                                          margin: EdgeInsets.only(left: 5),
                                          child: Image(
                                            image: AssetImage(
                                                "lib/Assets/Images/addPhoto.png"),
                                            width: 80,
                                            height: 80,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Text(
                                        Strings.attachbillifany,
                                        style: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 13,
                                            color: Colors.grey.shade800,
                                            fontWeight: FontWeight.bold),
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 35,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width: 170,
                                        height: 40,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            border: Border.all(
                                                color: Color(0xff554625),
                                                width: 2),
                                            color: Colors.white),
                                        child: Center(
                                          child: Text(
                                            Strings.cancel,
                                            style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xff554625),
                                              fontSize: 15,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 170,
                                        height: 40,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            color: Color(0xff554625)),
                                        child: Center(
                                          child: Text(
                                            Strings.submit,
                                            style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                              fontSize: 15,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 30,
                                )
                              ],
                            ),
                          );
                  }),
            )));
  }
}
