import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Resource/Strings.dart';

import '../../Controllers/HelperController.dart';
import '../../Model/LiveStocksModel.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/NoDataWidget.dart';

class LiveStock extends StatefulWidget {
  const LiveStock({Key? key}) : super(key: key);

  @override
  State<LiveStock> createState() => _LiveStockState();
}

class _LiveStockState extends State<LiveStock> {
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
      Get.find<SalesOrderController>().itemCount =
          Get.find<SalesOrderController>().itemCount + 10;
      Get.find<SalesOrderController>().startCount =
          Get.find<SalesOrderController>().startCount + 10;
      loadMoreItems();
    }
  }

  ItemData? itemCode;
  Future<void> loadMoreItems() async {
    try {
      Get.find<SalesOrderController>().loadMore(true);
      List<LiveStockData> data =
          await Get.find<SalesOrderController>().viewLiveStockAPICall();
      if (data.isNotEmpty) {
        Get.find<SalesOrderController>().liveStockData.addAll(data);
        Get.find<SalesOrderController>().update();
      }
      print(
          'array length:${Get.find<SalesOrderController>().liveStockData.length}');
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
              await Get.put(HelperContrller()).itemNameAndCode().then(
                  (value) => state.controller?.itemCodeType.addAll(value));
            },
            builder: (controller) {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                child: Container(
                  color: bgGray,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownSearch<ItemData>(
                        popupProps: const PopupProps.menu(
                          showSelectedItems: false,
                          showSearchBox: true,
                          // textStyle: TextStyle(
                          //     color: colorPrimary.withOpacity(0.5),
                          //     fontSize: 12,
                          //     fontFamily: 'Poppins-Regular',
                          //     fontWeight: FontWeight.bold),
                        ),
                        itemAsString: (item) =>
                            "${item.itemName} (${item.itemCode}) ",
                        items: controller.itemCodeType,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            border: OutlineInputBorder(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(80)),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(80)),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            errorBorder: OutlineInputBorder(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(80)),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            focusedErrorBorder: OutlineInputBorder(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(80)),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
                            enabledBorder: OutlineInputBorder(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(80)),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300)),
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
                          if (value != null) {
                            controller.itemName = value?.itemName ?? "";
                            controller.itemCode = value?.itemCode ?? "";
                          }
                          if (controller.itemCode!.isNotEmpty) {
                            controller.itemCount = 10;
                            controller.startCount = 0;
                            controller.liveStockData.clear();
                            controller.viewLiveStock();
                          }
                        },
                        selectedItem: itemCode,
                      ),
                      SizedBox(height: 15),
                      Obx(() => controller.isLoading.value
                          ? const Expanded(
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            )
                          : Expanded(
                              child: SingleChildScrollView(
                                controller: scrollController,
                                child: controller.liveStockData.isEmpty
                                    ? NoDataWidget()
                                    : Column(
                                        children: [
                                          ListView.builder(
                                              itemCount: controller
                                                  .liveStockData.length,
                                              shrinkWrap: true,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemBuilder: (context, index) {
                                                var liveStock = controller
                                                    .liveStockData[index];
                                                return Container(
                                                  margin:
                                                      const EdgeInsets.all(15),
                                                  child: Card(
                                                    elevation: 2,
                                                    shadowColor: Colors.black,
                                                    color: Colors.white,
                                                    child: SizedBox(
                                                      width: double.infinity,
                                                      height: 150,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 10.0,
                                                                bottom: 10,
                                                                left: 20,
                                                                right: 10),
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            const SizedBox(
                                                              height: 10,
                                                            ),
                                                            Text(
                                                              liveStock
                                                                  .itemCode,
                                                              style: const TextStyle(
                                                                  color:
                                                                      colorPrimary,
                                                                  fontSize: 20,
                                                                  fontFamily:
                                                                      'Poppins-Regular',
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                            const SizedBox(
                                                              height: 20,
                                                            ),
                                                            Text(
                                                              Strings
                                                                  .balance_stock,
                                                              style: TextStyle(
                                                                  color: colorPrimary
                                                                      .withOpacity(
                                                                          0.5),
                                                                  fontSize: 12,
                                                                  fontFamily:
                                                                      'Poppins-Regular',
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                            Text(
                                                              "${liveStock.count} Kg",
                                                              style: const TextStyle(
                                                                  color:
                                                                      colorPrimary,
                                                                  fontSize: 20,
                                                                  fontFamily:
                                                                      'Poppins-Regular',
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal),
                                                            ),
                                                          ],
                                                        ), //Column
                                                      ), //Padding
                                                    ), //SizedBox
                                                  ), //Card
                                                );
                                              }),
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
                ),
              );
            },
          ));
    });
  }
}
