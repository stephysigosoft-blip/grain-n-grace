// ignore_for_file: sort_child_properties_last, prefer_const_constructors

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Model/ViewStockReturnModel.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Controllers/HelperController.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/NoDataWidget.dart';
import 'StockReturnItem.dart';

class ViewStockReturn extends StatefulWidget {
  const ViewStockReturn({Key? key}) : super(key: key);

  @override
  State<ViewStockReturn> createState() => _ViewStockReturnState();
}

class _ViewStockReturnState extends State<ViewStockReturn> {
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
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
      List<StockReturn> data =
          await Get.find<SalesOrderController>().viewStockReturnsAPICall();
      if (data.isNotEmpty) {
        Get.find<SalesOrderController>().stockReturnList.addAll(data);
        Get.find<SalesOrderController>().update();
      }
      print(
          'array length:${Get.find<SalesOrderController>().stockReturnList.length}');
      Get.find<SalesOrderController>().loadMore(false);
      Get.find<SalesOrderController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(scrollControllerAction);
    scrollController.dispose();
    super.dispose();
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
            title: Text(
              Strings.viewStockReturn,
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
          body: GetBuilder<SalesOrderController>(
            init: SalesOrderController(),
            initState: (_) {},
            didChangeDependencies: (state) async {
              await Get.put(HelperContrller()).getCustomerName().then(
                  (value) => state.controller?.customerNameList.addAll(value));
              state.controller?.update();
            },
            builder: (controller) {
              return controller.customerNameList.isEmpty
                  ? Center(child: CircularProgressIndicator())
                  : Container(
                      color: bgGray,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 65,
                            margin:
                                EdgeInsets.only(top: 2.h, left: 15, right: 15),
                            padding: EdgeInsets.only(
                              left: 15,
                              right: 15,
                            ),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(80)),
                                border:
                                    Border.all(color: Colors.grey.shade300)),
                            child: DropdownSearch<String>(
                              popupProps: PopupProps.menu(
                                showSelectedItems: true,
                                showSearchBox: true,
                              ),
                              items: controller.customerNameList,
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                dropdownSearchDecoration: InputDecoration(
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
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
                                if (value != null) {
                                  controller.customer = value;
                                  if (controller.customer.isNotEmpty) {
                                    controller.itemCount = 10;
                                    controller.startCount = 0;
                                    controller.stockReturnList.clear();
                                    controller.viewStockReturns();
                                  }
                                }
                              },
                              selectedItem: controller.customer.isEmpty
                                  ? null
                                  : controller.customer,
                            ),
                          ),
                          controller.isLoading.value
                              ? Expanded(
                                  child: Center(
                                  child: CircularProgressIndicator(),
                                ))
                              : Expanded(
                                  child: SingleChildScrollView(
                                    controller: scrollController,
                                    child: controller.stockReturnList.isEmpty
                                        ? NoDataWidget()
                                        : Column(
                                            children: [
                                              ListView.builder(
                                                physics:
                                                    NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  return StockReturnItem(
                                                      data: controller
                                                              .stockReturnList[
                                                          index]);
                                                },
                                                itemCount: controller
                                                    .stockReturnList.length,
                                              ),
                                              controller.loadMore.value
                                                  ? const Center(
                                                      child:
                                                          CircularProgressIndicator(),
                                                    )
                                                  : SizedBox(),
                                              SizedBox(
                                                height: 10,
                                              )
                                            ],
                                          ),
                                  ),
                                )
                        ],
                      ),
                    );
            },
          ));
    });
  }
}
