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
      List<SalesData> newSalesList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          newSalesList.add(e);
        }
        Get.find<SalesOrderController>().salesData.addAll(newSalesList);
        Get.find<SalesOrderController>().update();
      }
      print(
          'array length:${Get.find<SalesOrderController>().salesData.length}');
      Get.find<SalesOrderController>().loadMore(false);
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
                        items: controller.customerNameList,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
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
                        items: const ["Pending", "Confirmed", "Completed"],
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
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
                                                child: const Column(
                                                  children: [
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
