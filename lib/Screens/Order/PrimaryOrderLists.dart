// ignore_for_file: prefer_const_constructors

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:sizer/sizer.dart';

import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/ReportController.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';

import '../../../Resource/Strings.dart';
import '../../Model/PrimaryOrderListModel.dart';
import '../../Resource/colors.dart';
import '../../Utils/Utils.dart';
import '../Notifications/NotificationsListing.dart';
import '../Pdf Viewer/PdfViewer.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import '../Widgets/NoDataWidget.dart';
import 'OrderExpansionTile.dart';

class PrimaryOrderLists extends StatefulWidget {
  const PrimaryOrderLists({Key? key}) : super(key: key);

  @override
  State<PrimaryOrderLists> createState() => _PrimaryOrderListsState();
}

class _PrimaryOrderListsState extends State<PrimaryOrderLists> {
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
      if (Get.find<ReportController>().primaryOrderList.isNotEmpty) {
        Get.find<ReportController>().loadMore(true);
        List<PrimaryOrderListData> data =
            await Get.find<ReportController>().viewPrimaryOrderListAPICall();
        if (data.isNotEmpty) {
          Get.find<ReportController>().primaryOrderList.addAll(data);
          Get.find<ReportController>().update();
        }
        print(
            'array length:${Get.find<ReportController>().primaryOrderList.length}');
        Get.find<ReportController>().loadMore(false);
        Get.find<ReportController>().update();
      }
    } catch (error) {
      print(error.toString());
    }
  }

  final formKey = GlobalKey<FormState>();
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
              Strings.primaryoredrlist,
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
              await Get.put(HelperContrller()).customerIdAndName("").then(
                  (value) => state.controller?.customerNameAndId.addAll(value));
              state.controller?.fromDateController.text =
                  DateFormat('MMM yyyy').format(DateTime.now());

              state.controller?.record = (
                month: DateFormat('MMMM').format(DateTime.now()),
                year: int.parse(DateFormat('yyyy').format(DateTime.now()))
              );
              state.controller?.update();
            },
            builder: (controller) {
              return controller.customerNameAndId.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: 20,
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
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'select a demonstrated date';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                border: InputBorder.none,
                                hintText: Strings.demonstratedate,
                                label: Text(
                                  Strings.demonstratedate,
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontFamily: "Poppins-Regular",
                                      fontSize: 12),
                                ),
                                hintStyle: TextStyle(
                                    color: Colors.black,
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 12),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(75),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(75),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(75),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(75),
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                              ),
                            ),
                          ),
                          SizedBox(height: 15),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: DropdownSearch<Customer>(
                              popupProps: PopupProps.menu(
                                showSearchBox: true,
                              ),
                              itemAsString: (Customer customer) =>
                                  customer.customerName,
                              items: controller.customerNameAndId,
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
                                controller.customer = value?.customerName ?? "";
                              },
                              validator: (value) {
                                if (value == null) {
                                  return 'select a distributor name';
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(height: 30),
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
                                        controller.primaryOrderList,
                                        title: [
                                          "Series",
                                          "Customer Name",
                                          "Delivery Date",
                                          "Total Amount",
                                          "Status"
                                        ]);
                                    if (data.isNotEmpty) {
                                      Get.to(() => PdfPreviewPage(
                                            title: "Primary Order List",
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
                                      if (formKey.currentState!.validate()) {
                                        controller.primaryOrderList.clear();
                                        controller.itemCount = 10;
                                        controller.startCount = 0;
                                        controller.viewPrimaryList();
                                      }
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
                          SizedBox(height: 20),
                          controller.isLoading.value
                              ? Expanded(
                                  child: const Center(
                                      child: CircularProgressIndicator()))
                              : Expanded(
                                  child: SingleChildScrollView(
                                    controller: scrollController,
                                    child: controller.primaryOrderList.isEmpty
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
                                                  return PrimaryListItem(
                                                    data: controller
                                                            .primaryOrderList[
                                                        index],
                                                  );
                                                },
                                                itemCount: controller
                                                    .primaryOrderList.length,
                                              ),
                                              controller.loadMore.value
                                                  ? const Center(
                                                      child:
                                                          CircularProgressIndicator(),
                                                    )
                                                  : const SizedBox(),
                                              SizedBox(
                                                height: 10,
                                              ),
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

class PrimaryListItem extends StatelessWidget {
  final PrimaryOrderListData data;
  const PrimaryListItem({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OrderExpansionTile(
        headerBackgroundColor: Colors.white,
        iconColor: Colors.black,
        // ignore: sort_child_properties_lasts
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
                        child: Text(Strings.deliverydate,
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
                        flex: 1,
                        child: Text(
                            data.transactionDate == null
                                ? "No result"
                                : DateFormat('dd MMMM yyyy')
                                    .format(data.transactionDate!),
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
                        flex: 1,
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
                        child: Text(Strings.status,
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
                          flex: 1,
                          child: Container(
                            margin: EdgeInsets.only(right: 35),
                            padding: EdgeInsets.only(top: 5, bottom: 5),
                            decoration: BoxDecoration(
                                color: data.status == "Draft"
                                    ? lightred
                                    : lightgreen,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(20))),
                            child: Text(data.status,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "Poppins-Regular")),
                          )),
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
                    flex: 4,
                    child: Text(Strings.series,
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
                    child: Text(data.name,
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
                    flex: 4,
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

            // MySeparator(
            //   color: lineColor,
            //   height: 1,
            // ),
          ],
        )));
  }
}
