import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Controllers/HelperController.dart';
import '../../Model/ViewSalesOrderModel.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../Widgets/NoDataWidget.dart';
import 'PrimarySalesOrderItem.dart';

class ViewPrimarySales extends StatefulWidget {
  const ViewPrimarySales({Key? key}) : super(key: key);

  @override
  State<ViewPrimarySales> createState() => _ViewPrimarySalesState();
}

class _ViewPrimarySalesState extends State<ViewPrimarySales> {
  ScrollController scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.removeListener(scrollControllerAction);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      // limit = 10;
      Get.find<SalesOrderController>().itemCount =
          Get.find<SalesOrderController>().itemCount + 10;
      Get.find<SalesOrderController>().startCount =
          Get.find<SalesOrderController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<SalesOrderController>().loadMore(true);
      List<SalesData> data =
          await Get.find<SalesOrderController>().viewSalesOrderAPICall();
      if (data.isNotEmpty) {
        Get.find<SalesOrderController>().salesData.addAll(data);
        Get.find<SalesOrderController>().update();
      }
      print(
          'array length:${Get.find<SalesOrderController>().salesData.length}');
      Get.find<SalesOrderController>().loadMore(false);
      Get.find<SalesOrderController>().update();
    } catch (error) {
      print(error.toString());
    }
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
              Strings.view_primary_sale,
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
              await Get.put(HelperContrller()).getCustomerName().then(
                  (value) => state.controller?.customerNameList.addAll(value));
              await Get.put(HelperContrller()).fetchEmployee().then(
                    (value) {
                  List<String> employeeNames = value
                      .map((employee) => employee['employeeName'] as String)
                      .toList();
                  state.controller?.employeeList.addAll(employeeNames);
                },
              );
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
                        popupProps: const PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                        ),
                        items: controller.employeeList,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            hintText: Strings.employee,
                            label: Text(
                              Strings.employee,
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
                        onChanged: (value) {
                          controller.distributorName = value!;
                          if (controller.deliveryStatus.isNotEmpty &&
                              controller.distributorName.isNotEmpty) {
                            controller.salesData.clear();
                            controller.itemCount = 10;
                            controller.startCount = 0;
                            controller.viewSalesOrder();
                          }
                        },
                        selectedItem: controller.distributorName.isEmpty
                            ? null
                            : controller.distributorName,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 65,
                      margin: EdgeInsets.only(top: 1.h, left: 15, right: 15),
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
                        popupProps: const PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                        ),
                        items: controller.customerNameList,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            hintText: Strings.distributor_name,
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
                        onChanged: (value) {
                          controller.distributorName = value!;
                          if (controller.deliveryStatus.isNotEmpty &&
                              controller.distributorName.isNotEmpty) {
                            controller.salesData.clear();
                            controller.itemCount = 10;
                            controller.startCount = 0;
                            controller.viewSalesOrder();
                          }
                        },
                        selectedItem: controller.distributorName.isEmpty
                            ? null
                            : controller.distributorName,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(top: 1.h, left: 15, right: 15),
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
                        popupProps: const PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: false,
                        ),
                        items: const [
                          "To Deliver",
                          "Completed",
                          'To Deliver and Bill'
                        ],
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            hintText: Strings.delivery_status,
                            label: Text(
                              Strings.delivery_status,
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
                        onChanged: (value) {
                          controller.deliveryStatus = value!;
                          if (controller.deliveryStatus.isNotEmpty &&
                              controller.distributorName.isNotEmpty) {
                            controller.salesData.clear();
                            controller.itemCount = 10;
                            controller.startCount = 0;
                            controller.viewSalesOrder();
                          }
                        },
                        selectedItem: controller.deliveryStatus.isEmpty
                            ? null
                            : controller.deliveryStatus,
                      ),
                    ),

                    // Padding(
                    //   padding:  EdgeInsets.only(left: 15, right: 15,top: 1.h),
                    //   child: TextFormField(
                    //     controller: controller.dateController,
                    //     readOnly: true,
                    //     validator: (value) {
                    //       if (value!.isEmpty) {
                    //         return "Enter the Date";
                    //       }
                    //       return null;
                    //     },
                    //     onTap: () {
                    //       controller.selectDatePicker(context);
                    //     },
                    //     decoration: InputDecoration(
                    //       contentPadding: const EdgeInsets.symmetric(
                    //           vertical: 20.0, horizontal: 20.0),
                    //       border: InputBorder.none,
                    //       fillColor: Colors.white,
                    //       filled: true,
                    //       enabledBorder: OutlineInputBorder(
                    //         borderRadius:
                    //             const BorderRadius.all(Radius.circular(30.0)),
                    //         borderSide: BorderSide(
                    //             color: colorPrimaryDark.withOpacity(0.2),
                    //             width: 1),
                    //       ),
                    //       errorBorder: OutlineInputBorder(
                    //         borderRadius:
                    //             const BorderRadius.all(Radius.circular(30.0)),
                    //         borderSide: BorderSide(
                    //             color: colorPrimaryDark.withOpacity(0.2),
                    //             width: 1),
                    //       ),
                    //       focusedErrorBorder: OutlineInputBorder(
                    //         borderRadius:
                    //             const BorderRadius.all(Radius.circular(30.0)),
                    //         borderSide: BorderSide(
                    //             color: colorPrimaryDark.withOpacity(0.2),
                    //             width: 1),
                    //       ),
                    //       focusedBorder: OutlineInputBorder(
                    //         borderRadius:
                    //             const BorderRadius.all(Radius.circular(30.0)),
                    //         borderSide: BorderSide(
                    //             color: colorPrimaryDark.withOpacity(0.2),
                    //             width: 1),
                    //       ),
                    //       suffixIcon: Icon(Icons.calendar_today_outlined),
                    //       label: Text(
                    //         "Month",
                    //         style: TextStyle(
                    //             color: colorPrimary.withOpacity(0.5),
                    //             fontSize: 12,
                    //             fontFamily: 'Poppins-Regular',
                    //             fontWeight: FontWeight.bold),
                    //       ),
                    //       hintText: "Month",
                    //       hintStyle: TextStyle(
                    //           color: colorPrimary.withOpacity(0.5),
                    //           fontSize: 12,
                    //           fontFamily: 'Poppins-Regular',
                    //           fontWeight: FontWeight.bold),
                    //     ),
                    //   ),
                    // ),
                    Obx(() => controller.isLoading.value
                        ? const Expanded(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        : Expanded(
                            child: SingleChildScrollView(
                              controller: scrollController,
                              child: controller.salesData.isEmpty
                                  ? NoDataWidget()
                                  : Column(
                                      children: [
                                        ListView.builder(
                                          itemCount:
                                              controller.salesData.length,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemBuilder: (BuildContext context,
                                              int index) {
                                            var salesData =
                                                controller.salesData[index];

                                            return SalesOrderItem(
                                                salesData: salesData);
                                          },
                                        ),
                                        controller.loadMore.value
                                            ? const Center(
                                                child:
                                                    CircularProgressIndicator(),
                                              )
                                            : SizedBox()
                                      ],
                                    ),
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
