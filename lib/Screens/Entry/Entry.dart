import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/PaymentController.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/Entry/CustomEntryList.dart';
import 'package:grain_n_grace/Screens/Entry/Page1.dart';
import 'package:grain_n_grace/Screens/Entry/TabbarController.dart';
import 'package:grain_n_grace/Screens/Expense/CustomExpenseList.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:sizer/sizer.dart';

import '../Notifications/NotificationsListing.dart';

/*void main(List<String> args) {
  runApp(MaterialApp(
    home: Entry(),
  ));
}*/

class Entry extends StatefulWidget {
  const Entry({Key? key}) : super(key: key);

  State<Entry> createState() => EntryState();
}

class EntryState extends State<Entry> {
  @override
  Widget build(BuildContext context) {
    EntryTabController entryTabController = Get.put(EntryTabController());
    PaymentController paymentController = Get.put(PaymentController());
          return Scaffold(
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
        body:   Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          GetBuilder<PaymentController>(
                            init: PaymentController(),
                              builder:(paymentController) {
                              return
                              paymentController.mainLoading == true ?
                                  Center(
                                    child: CircularProgressIndicator(),
                                  ):
                                Container(
                              width: double.infinity,
                              height: 65,
                              margin:
                              EdgeInsets.only(top: 1.h, left: 15, right: 15),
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
                                  border: Border.all(color: Colors.grey.shade300)),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton(
                                  // Initial Value
                                  value: paymentController.customerNames.isEmpty
                                      ? paymentController.customerName[0]
                                      : paymentController.customerNames,
                                  style: TextStyle(
                                      overflow: TextOverflow.ellipsis,
                                      fontFamily: "Poppins-Regular",
                                      fontSize: 12,
                                      color: Colors.grey.shade800),
                                  // Down Arrow Icon
                                  icon: Container(
                                      margin: EdgeInsets.only(left: 10),
                                      child: const Icon(
                                        Icons.keyboard_arrow_down,
                                        size: 20,
                                      )),
                                  items: paymentController.customerName
                                      .map<DropdownMenuItem<String>>(
                                          (String value3) {
                                        return DropdownMenuItem<String>(
                                          value: value3,
                                          child: Text(value3),
                                        );
                                      }).toList(),

                                  // Array list of items
                                  onChanged: (String? value3) {
                                    // This is called when the user selects an item.
                                    setState(() {
                                      paymentController.customerNames = value3!;
                                    });
                                  },
                                  isExpanded: true,
                                  // After selecting the desired option,it will
                                  // change button value to selected value
                                ),
                              ));}),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            // margin: EdgeInsets.symmetric(horizontal: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  width: 370,
                                  height: 45,
                                  child: TabBar(
                                    onTap: (index) {
                                      paymentController.message.clear();
                                      paymentController.update();
                                    },
                                      indicator: BoxDecoration(
                                          color: colorPrimary,
                                          borderRadius: BorderRadius.circular(100)),
                                      labelColor: Colors.white,
                                      unselectedLabelColor: colorPrimary,
                                      labelPadding: EdgeInsets.only(left: 5),
                                      controller: entryTabController.controller,
                                      tabs: entryTabController.myTabs),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          InkWell(
                            onTap: () {
                            if(entryTabController.controller.index == 0) {
                              paymentController.getEntry("1");
                            }
                            else if(entryTabController.controller.index == 1) {
                              paymentController.getEntry("3");
                            }
                            else if(entryTabController.controller.index == 2) {
                              paymentController.getEntry("12");
                            }
                            },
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
                        ],
                      ),
                    ),
                    Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: TabBarView(
                            controller: entryTabController.controller,
                            children: [Page1(), Page1(), Page1()]))
                  ],
                ),
              ),
            ),
      );
    // );
  }
}
