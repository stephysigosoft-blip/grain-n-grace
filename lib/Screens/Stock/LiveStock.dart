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

  Future<void> loadMoreItems() async {
    try {
      Get.find<SalesOrderController>().loadMore(true);
      List<LiveStockData> data =
          await Get.find<SalesOrderController>().viewLiveStockAPICall();
      List<LiveStockData> newStockList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          newStockList.add(e);
        }
        Get.find<SalesOrderController>().liveStockData.addAll(newStockList);
        Get.find<SalesOrderController>().update();
      }
      print(
          'array length:${Get.find<SalesOrderController>().liveStockData.length}');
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
              await Get.put(HelperContrller()).getItemCode().then(
                  (value) => state.controller?.itemCodeList.addAll(value));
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
                          // textStyle: TextStyle(
                          //     color: colorPrimary.withOpacity(0.5),
                          //     fontSize: 12,
                          //     fontFamily: 'Poppins-Regular',
                          //     fontWeight: FontWeight.bold),
                        ),
                        items: controller.itemCodeList,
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
                          if (controller.itemCode.isNotEmpty) {
                            controller.itemCount = 10;
                            controller.startCount = 0;
                            controller.liveStockData.clear();
                            controller.viewLiveStock();
                          }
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
                              controller: scrollController,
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
                                  : Column(
                                      children: [
                                        ListView.builder(
                                            itemCount:
                                                controller.liveStockData.length,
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
                                                          const EdgeInsets.only(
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
                                                            liveStock.itemCode,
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
              );
            },
          ));
    });
  }
}
