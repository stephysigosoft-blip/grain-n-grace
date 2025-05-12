import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/ReportController.dart';
import 'package:grain_n_grace/Model/ExpenseReportModel.dart';
import 'package:grain_n_grace/Screens/Pdf%20Viewer/PdfViewer.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';
import '../../Controllers/ExpenseController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Customer/CustomerExpansionTileCustom.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import '../Widgets/NoDataWidget.dart';

class Expense extends StatefulWidget {
  const Expense({Key? key}) : super(key: key);

  @override
  State<Expense> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<Expense> {
  bool visible = true;
  String month_Controller = "01 Jan 2023";
  bool loading = true;
  final formKey = GlobalKey<FormState>();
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
      Get.find<ExpenseController>().itemCount =
          Get.find<ExpenseController>().itemCount + 10;
      Get.find<ExpenseController>().startCount =
          Get.find<ExpenseController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<ExpenseController>().loadMore(true);
      List<Expence> data =
          await Get.find<ExpenseController>().viewExpenseAPICall();
      List<Expence> newCustomerList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          newCustomerList.add(e);
        }
        Get.find<ExpenseController>().expenseList.addAll(newCustomerList);
        Get.find<ExpenseController>().update();
      }
      print('array length:${Get.find<ExpenseController>().expenseList.length}');
      Get.find<ExpenseController>().loadMore(false);
    } catch (error) {
      print(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController fromDate = TextEditingController();
    TextEditingController todate = TextEditingController();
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
                Strings.expense,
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
            body: GetBuilder<ExpenseController>(
              init: ExpenseController(),
              initState: (_) {},
              didChangeDependencies: (state) async {
                await Get.put(HelperContrller()).fetchEmployee().then(
                        (value) => state.controller?.employeeList.addAll(value));
              },
              builder: (controller) {
                return Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 15,
                      ),  Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: DropdownSearch<Employee>(
                          popupProps: PopupProps.menu(
                            showSelectedItems: false,
                            showSearchBox: true,
                            searchDelay: Duration(microseconds: 500),
                          ),
                          items:controller.employeeList,
                          itemAsString: (Employee employee) {
                            return employee.customerName;
                          },
                          dropdownDecoratorProps: DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              fillColor: Colors.white,
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(Radius.circular(80)),
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(Radius.circular(80)),
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(Radius.circular(80)),
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(Radius.circular(80)),
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: const BorderRadius.all(Radius.circular(80)),
                                borderSide: BorderSide(color: Colors.grey.shade300),
                              ),
                              hintText: Strings.employee,
                              label: RichText(
                                text: TextSpan(
                                  style: const TextStyle(color: Colors.black),
                                  text: Strings.employee,
                                  children: [],
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15), // Adjusted padding to match InkWell height
                            ),
                          ),
                          autoValidateMode: AutovalidateMode.onUserInteraction,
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
                              return "Enter ${Strings.employee}";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 15),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 65,
                                child: TextFormField(
                                  readOnly: true,
                                  onTap: () async {
                                    controller.fromDate =
                                        await controller.selectMonth(context);
                                    if (controller.fromDate.isNotEmpty) {
                                      controller.fromDateController.text =
                                          DateFormat('yyyy-MM-dd').format(
                                              DateTime.tryParse(
                                                  controller.fromDate)!);
                                      fromDate.text = DateFormat('dd MMM yyyy')
                                          .format(DateTime.tryParse(
                                              controller.fromDate)!);
                                    }
                                  },
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter from data";
                                    }
                                    return null;
                                  },
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  controller: fromDate,
                                  decoration: InputDecoration(
                                      fillColor: Colors.white,
                                      filled: true,
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      focusedErrorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      errorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      contentPadding: const EdgeInsets.only(
                                          left: 15, top: 8, bottom: 8),
                                      label: Text(
                                        Strings.fromdate,
                                        style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontFamily: 'Poppins-Regular',
                                            fontSize: 14),
                                      ),
                                      suffixIcon: Icon(
                                        Icons.calendar_today_outlined,
                                        color: Colors.grey.shade700,
                                      )),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: SizedBox(
                                height: 65,
                                child: TextFormField(
                                  readOnly: true,
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  onTap: () async {
                                    controller.toData =
                                        await controller.selectMonth(context);
                                    if (controller.toData.isNotEmpty) {
                                      controller.toDateController.text =
                                          DateFormat('yyyy-MM-dd').format(
                                              DateTime.tryParse(
                                                  controller.toData)!);
                                      todate.text = DateFormat('dd MMM yyyy')
                                          .format(DateTime.tryParse(
                                              controller.toData)!);
                                    }
                                  },
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter to data";
                                    }
                                    return null;
                                  },
                                  controller: todate,
                                  decoration: InputDecoration(
                                      fillColor: Colors.white,
                                      filled: true,
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      focusedErrorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      errorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade400)),
                                      contentPadding: const EdgeInsets.only(
                                          left: 15, top: 10, bottom: 10),
                                      label: Text(
                                        Strings.todate,
                                        style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontFamily: 'Poppins-Regular',
                                            fontSize: 14),
                                      ),
                                      suffixIcon: Icon(
                                        Icons.calendar_today_outlined,
                                        color: Colors.grey.shade700,
                                      )),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            alignment: Alignment.topRight,
                            margin: EdgeInsets.only(right: 10),
                            child: InkWell(
                              onTap: () async {
                                ReportController reportController =
                                    Get.put(ReportController());
                                var data = await reportController.downloadPdf(
                                    controller.expenseList,
                                    title: <String>[
                                      "Employee name",
                                      "HQ",
                                      "Designation",
                                      "Distributor name",
                                      "Posting date",
                                      "Total",
                                      "Amount",
                                      "Mode",
                                      "Expense type",
                                      "KM",
                                      "Fares",
                                      "From place",
                                      "To place"
                                    ]);
                                if (data.isNotEmpty) {
                                  Get.to(() => PdfPreviewPage(
                                        title: "Expense",
                                        dataList: data,
                                      ));
                                } else {
                                  showToast("Error creating pdf");
                                }
                              },
                              overlayColor:
                                  MaterialStateProperty.all(Colors.grey),
                              child: Container(
                                width: 155,
                                height: 35,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                      color: Color(0xff554625), width: 1),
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
                                height: 35,
                                width: 120,
                                onPressed: () async {
                                  if (formKey.currentState!.validate()) {
                                    controller.expenseList.clear();
                                    await controller.viewExpense();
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
                      SizedBox(
                        height: 10,
                      ),
                      Obx(() => controller.isLoading1.value
                          ? const Expanded(
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            )
                          : Expanded(
                              child: SingleChildScrollView(
                                controller: scrollController,
                                child: controller.expenseList.length == 0
                                    ? NoDataWidget()
                                    : Column(
                                        children: [
                                          ListView.builder(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder:
                                                (BuildContext context, int i) {
                                              final DateFormat formatter =
                                                  DateFormat('dd MMM yyy');
                                              // final String bookingDateFormated =
                                              // formatter.format(previousPrescriptionsList[index].createdAt);
                                              return CustomerExpansionTileCustom(
                                                  headerBackgroundColor:
                                                      Colors.white,
                                                  iconColor: Colors.black,
                                                  // ignore: sort_child_properties_last
                                                  children: [
                                                    Container(
                                                      alignment:
                                                          Alignment.topLeft,
                                                      color: Colors.white,
                                                      padding: EdgeInsets.only(
                                                          bottom: 10, top: 10),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      Strings
                                                                          .designation,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .expenseList[
                                                                              i]
                                                                          .designation,
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 15,
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "From",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .expenseList[
                                                                              i]
                                                                          .fromPlace
                                                                          .toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 15,
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "To",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .expenseList[
                                                                              i]
                                                                          .toPlace
                                                                          .toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          // SizedBox(
                                                          //   height: 15,
                                                          // ),
                                                          // Container(
                                                          //   padding:
                                                          //       EdgeInsets.only(
                                                          //           left: 10,
                                                          //           right: 10,
                                                          //           bottom: 0),
                                                          //   child: Row(
                                                          //     mainAxisAlignment:
                                                          //         MainAxisAlignment
                                                          //             .spaceBetween,
                                                          //     crossAxisAlignment:
                                                          //         CrossAxisAlignment
                                                          //             .start,
                                                          //     children: [
                                                          //       Expanded(
                                                          //         flex: 1,
                                                          //         child: Text(
                                                          //             "Town",
                                                          //             style: TextStyle(
                                                          //                 color: Colors
                                                          //                     .grey
                                                          //                     .shade600,
                                                          //                 fontSize:
                                                          //                     13,
                                                          //                 fontWeight: FontWeight
                                                          //                     .normal,
                                                          //                 fontFamily:
                                                          //                     "Poppins-Regular")),
                                                          //       ),
                                                          //       Text(" : ",
                                                          //           style: TextStyle(
                                                          //               color: Colors
                                                          //                   .black,
                                                          //               fontSize:
                                                          //                   13,
                                                          //               fontWeight:
                                                          //                   FontWeight
                                                          //                       .normal,
                                                          //               fontFamily:
                                                          //                   "Poppins-Regular")
                                                          //                   ),
                                                          //       SizedBox(
                                                          //         width: 5,
                                                          //       ),
                                                          //       Expanded(
                                                          //         flex: 1,
                                                          //         child: Text(
                                                          //             controller
                                                          //                 .expenseList[
                                                          //                     i]
                                                          //                 .toPlace
                                                          //                 .toString(),
                                                          //             textAlign:
                                                          //                 TextAlign
                                                          //                     .start,
                                                          //             style: TextStyle(
                                                          //                 color: Colors
                                                          //                     .black,
                                                          //                 fontSize:
                                                          //                     13,
                                                          //                 fontWeight: FontWeight
                                                          //                     .bold,
                                                          //                 fontFamily:
                                                          //                     "Poppins-Regular")),
                                                          //       ),
                                                          //     ],
                                                          //   ),
                                                          // ),
                                                          SizedBox(
                                                            height: 15,
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "Distributer Name",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .expenseList[
                                                                              i]
                                                                          .distributorName,
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 15,
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "Mode",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .expenseList[
                                                                              i]
                                                                          .mode
                                                                          .toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 15,
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "KM",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .expenseList[
                                                                              i]
                                                                          .km
                                                                          .toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 15,
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "Fares",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .expenseList[
                                                                              i]
                                                                          .fares
                                                                          .toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 15,
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "Expense Type",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                              .expenseList[
                                                                                  i]
                                                                              .expenseType
                                                                              .isEmpty
                                                                          ? "Nothing to show"
                                                                          : controller
                                                                              .expenseList[
                                                                                  i]
                                                                              .expenseType,
                                                                      textAlign: TextAlign
                                                                          .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 15,
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "Hotel Bill",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .expenseList[
                                                                              i]
                                                                          .amount
                                                                          .toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            height: 15,
                                                          ),
                                                          Container(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 10,
                                                                    right: 10,
                                                                    bottom: 0),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      "Total",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade600,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .normal,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                                Text(" : ",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .normal,
                                                                        fontFamily:
                                                                            "Poppins-Regular")),
                                                                SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Text(
                                                                      controller
                                                                          .expenseList[
                                                                              i]
                                                                          .total
                                                                          .toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontFamily:
                                                                              "Poppins-Regular")),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 15,
                                                          ),
                                                          Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .end,
                                                              children: [
                                                                SizedBox(
                                                                  height: 10,
                                                                ),
                                                                MySeparator(
                                                                  color:
                                                                      lineColor,
                                                                  height: 1,
                                                                ),
                                                              ]),
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                  title: Container(
                                                      child: Column(
                                                    // crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      SizedBox(
                                                        height: 15,
                                                      ),
                                                      Container(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 10,
                                                                right: 10,
                                                                bottom: 0),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              flex: 4,
                                                              child: Text(
                                                                  "Employee Name",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .grey
                                                                          .shade600,
                                                                      fontSize:
                                                                          13,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                      fontFamily:
                                                                          "Poppins-Regular")),
                                                            ),
                                                            Text(" : ",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize:
                                                                        13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontFamily:
                                                                        "Poppins-Regular")),
                                                            SizedBox(
                                                              width: 5,
                                                            ),
                                                            Expanded(
                                                              flex: 3,
                                                              child: Text(
                                                                  controller
                                                                      .expenseList[
                                                                          i]
                                                                      .employeeName,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontSize:
                                                                          13,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontFamily:
                                                                          "Poppins-Regular")),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: 10,
                                                      ),
                                                      Container(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 10,
                                                                right: 10,
                                                                bottom: 0),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              flex: 4,
                                                              child: Text("HQ",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .grey
                                                                          .shade600,
                                                                      fontSize:
                                                                          13,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                      fontFamily:
                                                                          "Poppins-Regular")),
                                                            ),
                                                            Text(" : ",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize:
                                                                        13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    fontFamily:
                                                                        "Poppins-Regular")),
                                                            SizedBox(
                                                              width: 5,
                                                            ),
                                                            Expanded(
                                                              flex: 3,
                                                              child: Text(
                                                                  controller
                                                                      .expenseList[
                                                                          i]
                                                                      .hq,
                                                                      maxLines: 1,
                                                                      overflow: TextOverflow.ellipsis,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontSize:
                                                                          13,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontFamily:
                                                                          "Poppins-Regular")),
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
                                            },
                                            itemCount:
                                                controller.expenseList.length,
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
            )));
  }
}
