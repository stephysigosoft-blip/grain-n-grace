// ignore_for_file: curly_braces_in_flow_control_structures, prefer_const_constructors, sort_child_properties_last

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Screens/Pdf%20Viewer/PdfViewer.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Controllers/HelperController.dart';
import '../../Controllers/ReportController.dart';
import '../../Model/SecondaryOrderListModel.dart';
import '../../Resource/colors.dart';

import '../../Utils/Utils.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/NoDataWidget.dart';
import 'OrderExpansionTile.dart';

class SecondaryOrderLists extends StatefulWidget {
  const SecondaryOrderLists({Key? key}) : super(key: key);

  @override
  State<SecondaryOrderLists> createState() => _SecondaryOrderListsState();
}

class _SecondaryOrderListsState extends State<SecondaryOrderLists> {
  List<Person> persons = [];
  bool visible = true;
  String month_Controller = "Jan 2023";
  bool loading = true;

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
      Get.find<ReportController>().itemCount =
          Get.find<ReportController>().itemCount + 10;
      Get.find<ReportController>().startCount =
          Get.find<ReportController>().startCount + 10;
      loadMoreItems();
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<ReportController>().loadMore(true);
      List<SecondaryOrderListData> data =
          await Get.find<ReportController>().viewSecondaryOrderListAPICall();
      if (data.isNotEmpty) {
        Get.find<ReportController>().secondaryOrderList.addAll(data);
        Get.find<ReportController>().update();
      }
      print(
          'array length:${Get.find<ReportController>().primaryOrderList.length}');
      Get.find<ReportController>().loadMore(false);
      Get.find<ReportController>().update();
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
            title: Text(
              Strings.secondaryorderlist,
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
          body: GetBuilder<ReportController>(
            init: ReportController(),
            initState: (_) {},
            didChangeDependencies: (state) async {
              await Get.put(HelperContrller()).getCustomerName().then(
                  (value) => state.controller?.customerName.addAll(value));
              await Get.put(HelperContrller()).getItemName().then(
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
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: TextFormField(
                        onTap: () async {
                          controller.fromDateController.text =
                              await controller.monthPicker(context);
                          print(controller.fromDateController.text);
                          controller.update();
                        },
                        controller: controller.fromDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          border: InputBorder.none,
                          hintText: Strings.demonstratedate,
                          label: Text(
                            Strings.demonstratedate,
                            style: TextStyle(
                                color: colorPrimary,
                                fontFamily: "Poppins-Regular",
                                fontSize: 14),
                          ),
                          hintStyle: TextStyle(
                              color: colorPrimary,
                              fontFamily: "Poppins-Regular",
                              fontSize: 14),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(75),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(75),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300)),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(75),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(75),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300)),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: DropdownSearch<String>(
                        popupProps: PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                        ),
                        items: controller.customerName,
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
                              Strings.customerName,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontFamily: 'Poppins-Regular',
                              ),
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
                          controller.customer = value!;
                        },
                      ),
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: DropdownSearch<String>(
                        popupProps: PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                        ),
                        items: controller.itemNameList,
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
                              Strings.item_name,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontFamily: 'Poppins-Regular',
                              ),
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
                          controller.itemName = value!;
                        },
                      ),
                    ),
                    SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          alignment: Alignment.topRight,
                          margin: EdgeInsets.only(right: 10),
                          child: InkWell(
                            onTap: () async {
                              var data = await controller.downloadPdf(
                                  controller.secondaryOrderList,
                                  title: [
                                    "Customer name",
                                    "Item name",
                                    "Item quantity",
                                    "Total amount",
                                  ]);
                              if (data.isNotEmpty) {
                                Get.to(() => PdfPreviewPage(
                                      title: "Secondary Order List",
                                      dataList: data,
                                    ));
                              } else {
                                showToast(Strings.pdferror);
                              }
                            },
                            overlayColor:
                                MaterialStateProperty.all(Colors.grey),
                            child: Container(
                              width: 175,
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                    color: Color(0xff554625), width: 2),
                              ),
                              child: Center(
                                child: Text(
                                  Strings.download,
                                  style: TextStyle(
                                      fontFamily: "Poppins-Regular",
                                      color: Color(0xff554625),
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          alignment: Alignment.topRight,
                          margin: EdgeInsets.only(right: 15),
                          child: GradientButton(
                              height: 45,
                              width: 130,
                              onPressed: () {
                                controller.viewSecondaryList();
                              },
                              borderRadius: BorderRadius.circular(80),
                              child: Text(Strings.view.toUpperCase(),
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.w600))),
                        ),
                      ],
                    ),
                    controller.isLoading.value
                        ? Expanded(
                            child: const Center(
                                child: CircularProgressIndicator()))
                        : Expanded(
                            child: SingleChildScrollView(
                              controller: scrollController,
                              child: controller.secondaryOrderList.isEmpty
                                  ? NoDataWidget()
                                  : Column(
                                      children: [
                                        ListView.builder(
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemBuilder: (BuildContext context,
                                              int index) {
                                            return SecondaryOrderListItem(
                                                data: controller
                                                    .secondaryOrderList[index]);
                                          },
                                          itemCount: controller
                                              .secondaryOrderList.length,
                                        ),
                                        controller.loadMore.value
                                            ? const Center(
                                                child:
                                                    CircularProgressIndicator(),
                                              )
                                            : const SizedBox()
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

class SecondaryOrderListItem extends StatelessWidget {
  final SecondaryOrderListData data;
  const SecondaryOrderListItem({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return OrderExpansionTile(
        headerBackgroundColor: Colors.white,
        iconColor: Colors.black,
        children: [
          Container(
            alignment: Alignment.topLeft,
            color: Colors.white,
            padding: EdgeInsets.only(bottom: 10, top: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.itemQuantity,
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
                        flex: 2,
                        child: Text(data.qty,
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
                  height: 15,
                ),
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(Strings.totalamount,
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
                        flex: 2,
                        child: Text("₹${data.finalAmount}",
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
              ],
            ),
          )
        ],
        title: Container(
            child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 10,
            ),
            Container(
              padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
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
                    child: Text(data.customerName,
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
              padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(Strings.item_name,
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
                    child: Text(data.itemName,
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
  }
}
