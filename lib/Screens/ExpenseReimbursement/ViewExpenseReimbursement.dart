// ignore_for_file: prefer_const_constructors

import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Screens/ExpenseReimbursement/EditExpenseReimbursement.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Controllers/ExpenseReimbursementController.dart';
import '../../Controllers/HelperController.dart';
import '../../Model/ViewExpenseReimbursementModel.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import '../Widgets/NoDataWidget.dart';
import 'ItemExpense.dart';

class ViewExpenseReimbursement extends StatefulWidget {
  const ViewExpenseReimbursement({Key? key}) : super(key: key);

  @override
  State<ViewExpenseReimbursement> createState() =>
      _ViewExpenseReimbursementState();
}

class _ViewExpenseReimbursementState extends State<ViewExpenseReimbursement> {
  bool visible = true;

  // String from_date_Controller = 'Choose date';
  // String to_date_Controller = 'Choose date';
  bool loading = true;
  DateTime? startdateformat;
  DateTime? month_Controller = DateTime.now();

  // Future<void> _selectFromDate(BuildContext context) async {
  //   final DateTime? d = await showDatePicker(
  //     context: context,
  //     initialDate: DateTime.now().subtract(Duration(days: 1)),
  //     firstDate: DateTime(1900),
  //     lastDate: DateTime.now().add(Duration(days: 1000)),
  //   );
  //   if (d != null)
  //     setState(() {
  //       expenseReimbursementController.from_date = DateFormat('yyyy-MM-dd').format(d);
  //       // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
  //       from_date_Controller = DateFormat('dd MMM yyyy').format(d);
  //       print(expenseReimbursementController.from_date);
  //     });
  // }
  //
  // Future<void> _selectToDate(BuildContext context) async {
  //   final DateTime? d = await showDatePicker(
  //     context: context,
  //     initialDate: DateTime.now().subtract(Duration(days: 1)),
  //     firstDate: DateTime(1900),
  //     lastDate: DateTime.now().add(Duration(days: 1000)),
  //   );
  //   if (d != null)
  //     setState(() {
  //       expenseReimbursementController.to_date = DateFormat('yyyy-MM-dd').format(d);
  //       // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
  //       to_date_Controller = DateFormat('dd MMM yyyy').format(d);
  //       print(expenseReimbursementController.to_date);
  //     });
  // }

  Future<void> _selectDateRange(BuildContext context) async {
    await showMonthPicker(
      context: context,
      initialDate: DateTime.now(),
    ).then((date) {
      if (date != null) {
        setState(() {
          startdateformat = date;
        });
      }
    });
  }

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
      Get.find<ExpenseReimbursementController>().itemCount =
          Get.find<ExpenseReimbursementController>().itemCount + 10;
      Get.find<ExpenseReimbursementController>().startCount =
          Get.find<ExpenseReimbursementController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<ExpenseReimbursementController>().loadMore(true);
      List<Message> data =
          await Get.find<ExpenseReimbursementController>().viewExpenseAPICall();
      List<Message> newCustomerList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          newCustomerList.add(e);
        }
        Get.find<ExpenseReimbursementController>()
            .expenseList
            .addAll(newCustomerList);
        Get.find<ExpenseReimbursementController>().update();
      }
      print(
          'array length:${Get.find<ExpenseReimbursementController>().expenseList.length}');
      Get.find<ExpenseReimbursementController>().loadMore(false);
      Get.find<ExpenseReimbursementController>().update();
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
              Strings.view_expense,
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
          body: GetBuilder<ExpenseReimbursementController>(
              init: ExpenseReimbursementController(),
              initState: (state) {},
              didChangeDependencies: (state) async {
               await Get.put(HelperContrller()).fetchEmployee().then(
                        (value) => state.controller?.employeeList.addAll(value));
              },
              builder: (controller) {
                return Container(
                    margin: EdgeInsets.all(15),
                    color: bgGray,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DropdownSearch<Employee>(
                            popupProps: PopupProps.menu(
                              showSelectedItems: false,
                              showSearchBox: true,
                              searchDelay: Duration(microseconds: 500),
                            ),
                            items: controller.employeeList,
                            itemAsString: (Employee employee) {
                              return employee.customerName;
                            },
                            dropdownDecoratorProps: DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                border: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                hintText: Strings.employee,
                                label: RichText(
                                  text: TextSpan(
                                    style: const TextStyle(color: Colors.black),
                                    text: Strings.employee,
                                    children: [],
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical:
                                        15), // Adjusted padding to match InkWell height
                              ),
                            ),
                            autoValidateMode:
                                AutovalidateMode.onUserInteraction,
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
                            onChanged: (value) {
                              if(value!=null){
                                controller.employeeId =value.employee;
                                print('employee id:${value.employee}');
                              }
                            },
                          ),
                          SizedBox(height: 15),
                          InkWell(
                            onTap: () {
                              _selectDateRange(context);
                            },
                            child: Container(
                              width: double.infinity,
                              height: 53,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(color: Colors.grey.shade400),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 15),
                                        child: Text(
                                          Strings.month,
                                          style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontFamily: 'Poppins-Regular',
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 15),
                                        child: Text(
                                          startdateformat == null
                                              ? DateFormat("MMMM yyyy")
                                                  .format(month_Controller!)
                                              : DateFormat("MMMM yyyy")
                                                  .format(startdateformat!),
                                          style: TextStyle(
                                            fontFamily: 'Poppins-Regular',
                                            fontSize: 13,
                                            color: Colors.grey.shade800,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      _selectDateRange(context);
                                    },
                                    icon: Icon(
                                      Icons.calendar_today_outlined,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: GradientButton(
                                height: 45,
                                width: 130,
                                onPressed: () {
                                  controller.itemCount = 10;
                                  controller.startCount = 0;
                                  controller.expenseList.clear();
                                  if (startdateformat == null) {
                                    controller.month = month_Controller;
                                  } else {
                                    controller.month = startdateformat;
                                  }
                                  controller.Submit();
                                },
                                borderRadius: BorderRadius.circular(80),
                                child: Text(Strings.view.toUpperCase(),
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontFamily: 'Poppins-Regular',
                                        fontWeight: FontWeight.w600))),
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
                                          : Column(children: [
                                              ListView.builder(
                                                itemCount: controller
                                                    .expenseList.length,
                                                shrinkWrap: true,
                                                physics:
                                                    BouncingScrollPhysics(),
                                                itemBuilder: (context, i) {
                                                  return ItemExpense(
                                                    data: controller
                                                        .expenseList[i],
                                                    id: controller
                                                        .expenseList[i].claimId,
                                                  );
                                                },
                                              ),
                                              controller.loadMore.value
                                                  ? const Center(
                                                      child:
                                                          CircularProgressIndicator(),
                                                    )
                                                  : SizedBox()
                                            ]))))
                        ]));
              }));
    });
  }
}
