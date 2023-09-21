import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Screens/DailyConsolidation/CommonItem.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/HelperController.dart';
import '../../Model/DailyConsolidationModel.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class DailyConsolidation extends StatefulWidget {
  const DailyConsolidation({Key? key}) : super(key: key);

  @override
  State<DailyConsolidation> createState() => _DailyConsolidationState();
}

class _DailyConsolidationState extends State<DailyConsolidation> {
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
      if (Get.find<SalesOrderController>().dailyConsolidationList.isNotEmpty) {
        Get.find<SalesOrderController>().loadMore(true);
        List<DailyConsolidationData> data =
            await Get.find<SalesOrderController>()
                .viewDailyConsolidationAPICall();
        if (data.isNotEmpty) {
          Get.find<SalesOrderController>().dailyConsolidationList.addAll(data);
          Get.find<SalesOrderController>().update();
        }
        print(
            'array length:${Get.find<SalesOrderController>().salesData.length}');
        Get.find<SalesOrderController>().loadMore(false);
      }
    } catch (error) {
      print(error.toString());
    }
  }

  final formKey = GlobalKey<FormState>();

  Future<DateTime?> selectDatePicker(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    return date;
  }

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  Customer? customer;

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
          body: GetBuilder<SalesOrderController>(
            init: SalesOrderController(),
            didChangeDependencies: (state) async {
              //   await Get.put(HelperContrller()).getCustomerName().then(
              //       (value) => state.controller?.customerNameList.addAll(value));
              await Get.put(HelperContrller()).customerIdAndName().then(
                  (value) => state.controller?.customerIdAndName.addAll(value));
              state.controller?.update();
            },
            initState: (_) {},
            builder: (controller) {
              return controller.customerIdAndName.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : Container(
                      child: Form(
                        key: formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 20,
                            ),
                            // Padding(
                            //   padding:
                            //       const EdgeInsets.symmetric(horizontal: 15),
                            //   child: Row(
                            //     mainAxisAlignment:
                            //         MainAxisAlignment.spaceEvenly,
                            //     children: [
                            //       SizedBox(
                            //         height: 65,
                            //         width: 160,
                            //         child: TextFormField(
                            //           readOnly: true,
                            //           // expands: true,
                            //           maxLines: 1,
                            //           minLines: 1,
                            //           controller: fromDateController,
                            //           onTap: () async {
                            //             DateTime? date =
                            //                 await selectDatePicker(context);
                            //             if (date != null) {
                            //               fromDateController.text =
                            //                   DateFormat('dd MMM yyyy')
                            //                       .format(date);
                            //             }
                            //           },
                            //           validator: (value) {
                            //             if (value!.isEmpty) {
                            //               return "Enter from date";
                            //             }
                            //             return null;
                            //           },
                            //           decoration: InputDecoration(
                            //             isCollapsed: true,
                            //             contentPadding: EdgeInsets.symmetric(
                            //                 vertical: 10.0, horizontal: 15),
                            //             fillColor: Colors.white,
                            //             filled: true,
                            //             border: OutlineInputBorder(
                            //                 borderRadius: BorderRadius.all(
                            //                     Radius.circular(80))),
                            //             label: Text(
                            //               "From Date",
                            //               style: TextStyle(
                            //                   fontWeight: FontWeight.w600,
                            //                   color: Colors.grey.shade600,
                            //                   fontFamily: 'Poppins-Regular',
                            //                   fontSize: 14),
                            //             ),
                            //             suffixIcon: Icon(
                            //               Icons.calendar_today_outlined,
                            //               color: Colors.grey.shade700,
                            //             ),
                            //           ),
                            //         ),
                            //       ),
                            //       SizedBox(width: 30),
                            //       SizedBox(
                            //         height: 65,
                            //         width: 160,
                            //         child: TextFormField(
                            //           controller: toDateController,
                            //           readOnly: true,
                            //           onTap: () async {
                            //             DateTime? date =
                            //                 await selectDatePicker(context);
                            //             if (date != null) {
                            //               toDateController.text =
                            //                   DateFormat('dd MMM yyyy')
                            //                       .format(date);
                            //             }
                            //           },
                            //           validator: (value) {
                            //             if (value!.isEmpty) {
                            //               return "Enter tp date";
                            //             }
                            //             return null;
                            //           },
                            //           decoration: InputDecoration(
                            //               isCollapsed: true,
                            //               contentPadding: EdgeInsets.symmetric(
                            //                   vertical: 10.0, horizontal: 15),
                            //               fillColor: Colors.white,
                            //               filled: true,
                            //               border: OutlineInputBorder(
                            //                   borderRadius: BorderRadius.all(
                            //                       Radius.circular(80))),
                            //               label: Text(
                            //                 "To Date",
                            //                 style: TextStyle(
                            //                     color: Colors.grey.shade600,
                            //                     fontWeight: FontWeight.w600,
                            //                     fontFamily: 'Poppins-Regular',
                            //                     fontSize: 14),
                            //               ),
                            //               suffixIcon: Icon(
                            //                 Icons.calendar_today_outlined,
                            //                 color: Colors.grey.shade700,
                            //               )),
                            //         ),
                            //       ),
                            //     ],
                            //   ),
                            // ),
                            // SizedBox(height: 10),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownSearch<Customer>(
                                popupProps: PopupProps.menu(
                                  showSelectedItems: false,
                                  showSearchBox: true,
                                ),
                                itemAsString: (Customer customer) =>
                                    customer.customerName,
                                items: controller.customerIdAndName,
                                dropdownDecoratorProps: DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    fillColor: Colors.white,
                                    filled: true,
                                    border: OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(80)),
                                        borderSide: BorderSide(
                                            color: Colors.grey.shade300)),
                                    focusedBorder: OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(80)),
                                        borderSide: BorderSide(
                                            color: Colors.grey.shade300)),
                                    errorBorder: OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(80)),
                                        borderSide: BorderSide(
                                            color: Colors.grey.shade300)),
                                    focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(80)),
                                        borderSide: BorderSide(
                                            color: Colors.grey.shade300)),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(80)),
                                        borderSide: BorderSide(
                                            color: Colors.grey.shade300)),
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
                                validator: (value) {
                                  if (value == null) {
                                    return "Enter a customer";
                                  }
                                  return null;
                                },
                                onChanged: (Customer? value) {
                                  controller.customer = value!.customerId;
                                  customer = value;
                                  print(controller.customer);
                                },
                                selectedItem: customer,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(right: 15, top: 10),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      if (formKey.currentState!.validate()) {
                                        controller.dailyConsolidationList
                                            .clear();
                                        controller.startCount = 0;
                                        controller.itemCount = 10;
                                        controller.viewDailyConsolidation();
                                      }
                                    },
                                    child: Container(
                                      height: 35,
                                      width: 120,
                                      decoration: BoxDecoration(
                                          color: colorPrimary,
                                          borderRadius:
                                              BorderRadius.circular(100)),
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
                            // controller.dailyConsolidationList.isEmpty
                            //     ? NoDataWidget()
                            //     :
                            SizedBox(height: 15),
                            controller.isLoading.value
                                ? const Expanded(
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  )
                                : Expanded(
                                    child: SingleChildScrollView(
                                      controller: scrollController,
                                      child: controller
                                              .dailyConsolidationList.isEmpty
                                          ? NoDataWidget()
                                          : Column(
                                              children: [
                                                SizedBox(height: 10),
                                                ListView.separated(
                                                  separatorBuilder: (_, i) {
                                                    return SizedBox(height: 15);
                                                  },
                                                  itemCount: controller
                                                      .dailyConsolidationList
                                                      .length,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  shrinkWrap: true,
                                                  itemBuilder:
                                                      (BuildContext context,
                                                          int index) {
                                                    var data = controller
                                                            .dailyConsolidationList[
                                                        index];

                                                    return DailyConsolidatinoItem(
                                                      data: data,
                                                    );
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
                                  )
                          ],
                        ),
                      ),
                    );
            },
          )),
    );
  }
}
