import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Controllers/HelperController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';

class LiveStock extends StatefulWidget {
  const LiveStock({Key? key}) : super(key: key);

  @override
  State<LiveStock> createState() => _LiveStockState();
}

class _LiveStockState extends State<LiveStock> {
  List<Person> persons = [];
  bool visible = true;
  @override
  void initState() {
    super.initState();
    persons.add(Person(
        id: "1",
        name: "Hari Prasad Chaudhary",
        phone: "9812122233",
        address: "Kathmandu, Nepal"));
    persons.add(Person(
        id: "2",
        name: "Krishna Karki",
        phone: "9812122244",
        address: "Pokhara, Nepal"));
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return Scaffold(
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
              Strings.liveStock,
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
          body: GetBuilder<SalesOrderController>(
            init: SalesOrderController(),
            initState: (_) {},
            didChangeDependencies: (state) async {
              state.controller?.viewLiveStock();
              await Get.put(HelperContrller()).getDistributors().then(
                  (value) => state.controller?.itemNameList.addAll(value));
            },
            builder: (controller) {
              return Container(
                color: bgGray,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 65,
                      margin: EdgeInsets.only(top: 2.h, left: 15, right: 15),
                      padding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                      ),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(80)),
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
                        items: const ["Item A", "Item B", "Item C", 'Item D'],
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            label: Text(
                              Strings.itemname_code,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: colorPrimary.withOpacity(0.5),
                                  fontSize: 14,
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
                        onChanged: (value) {
                          controller.itemCode = value!;
                        },
                        selectedItem: controller.itemCode.isEmpty
                            ? null
                            : controller.itemCode,
                      ),
                    ),
                    Obx(() => controller.isLoading.value
                        ? const Expanded(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        : Expanded(
                            child: SingleChildScrollView(
                              child: controller.liveStockData.isEmpty
                                  ? Container(
                                      alignment: Alignment.center,
                                      margin: const EdgeInsets.only(
                                          left: 15, right: 15, top: 100),
                                      child: SafeArea(
                                          child: Stack(
                                        children: <Widget>[
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                alignment: Alignment.center,
                                                margin: const EdgeInsets.only(
                                                    bottom: 50,
                                                    // top: 100,
                                                    left: 40,
                                                    right: 40),
                                                child: Image.asset(
                                                  "lib/Assets/Images/nodata.png",
                                                ),
                                              ),
                                              Container(
                                                alignment: Alignment.center,
                                                child: Column(
                                                  children: const [
                                                    Text(
                                                      "No Data Found",
                                                      style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 22,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily:
                                                            'Poppins-Regular',
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    Text(
                                                      "There is no data to show",
                                                      style: TextStyle(
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontSize: 16,
                                                          color: Colors.black,
                                                          fontWeight: FontWeight
                                                              .normal),
                                                    ),
                                                    SizedBox(
                                                      height: 3,
                                                    ),
                                                    Text(
                                                      "you right now.",
                                                      style: TextStyle(
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontSize: 16,
                                                          color: Colors.black,
                                                          fontWeight: FontWeight
                                                              .normal),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      )))
                                  : ListView.builder(
                                      itemCount:
                                          controller.liveStockData.length,
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        var liveStock =
                                            controller.liveStockData[index];
                                        return Container(
                                          margin: const EdgeInsets.all(15),
                                          child: Card(
                                            elevation: 2,
                                            shadowColor: Colors.black,
                                            color: Colors.white,
                                            child: SizedBox(
                                              width: double.infinity,
                                              height: 150,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 10.0,
                                                    bottom: 10,
                                                    left: 20,
                                                    right: 10),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const SizedBox(
                                                      height: 10,
                                                    ),
                                                    Text(
                                                      liveStock.itemCode,
                                                      style: const TextStyle(
                                                          color: colorPrimary,
                                                          fontSize: 20,
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    const SizedBox(
                                                      height: 20,
                                                    ),
                                                    Text(
                                                      Strings.balance_stock,
                                                      style: TextStyle(
                                                          color: colorPrimary
                                                              .withOpacity(0.5),
                                                          fontSize: 12,
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    Text(
                                                      "${liveStock.count} Kg",
                                                      style: const TextStyle(
                                                          color: colorPrimary,
                                                          fontSize: 20,
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontWeight: FontWeight
                                                              .normal),
                                                    ),
                                                  ],
                                                ), //Column
                                              ), //Padding
                                            ), //SizedBox
                                          ), //Card
                                        );
                                      }),
                            ),
                          ))
                  ],
                ),
              );
            },
          ));
    });
  }
}
