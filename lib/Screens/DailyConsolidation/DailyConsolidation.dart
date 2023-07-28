import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Screens/DailyConsolidation/CommonItem.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/HelperController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class DailyConsolidation extends StatefulWidget {
  const DailyConsolidation({Key? key}) : super(key: key);

  @override
  State<DailyConsolidation> createState() => _DailyConsolidationState();
}

class _DailyConsolidationState extends State<DailyConsolidation> {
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
              await Get.put(HelperContrller()).getCustomerName().then(
                  (value) => state.controller?.customerNameList.addAll(value));
            },
            initState: (_) {},
            builder: (controller) {
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Container(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: TextFormField(
                                  readOnly: true,
                                  onTap: () async {
                                    DateTime? date =
                                        await selectDatePicker(context);
                                    if (date != null) {
                                      fromDateController.text =
                                          DateFormat('dd MMM yyyy')
                                              .format(date);
                                    }
                                  },
                                  decoration: InputDecoration(
                                    fillColor: Colors.white,
                                    filled: true,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(80))),
                                    label: Text(
                                      "From Date",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.grey.shade600,
                                          fontFamily: 'Poppins-Regular',
                                          fontSize: 14),
                                    ),
                                    suffixIcon: Icon(
                                      Icons.calendar_today_outlined,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 50),
                              Expanded(
                                child: TextFormField(
                                  controller: toDateController,
                                  readOnly: true,
                                  onTap: () async {
                                    DateTime? date =
                                        await selectDatePicker(context);
                                    if (date != null) {
                                      toDateController.text =
                                          DateFormat('dd MMM yyyy')
                                              .format(date);
                                    }
                                  },
                                  decoration: InputDecoration(
                                      fillColor: Colors.white,
                                      filled: true,
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(80))),
                                      label: Text(
                                        "To Date",
                                        style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: 'Poppins-Regular',
                                            fontSize: 14),
                                      ),
                                      suffixIcon: Icon(
                                        Icons.calendar_today_outlined,
                                        color: Colors.grey.shade700,
                                      )),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          height: 65,
                          child: DropdownSearch<String>(
                            popupProps: PopupProps.menu(
                              showSelectedItems: true,
                              showSearchBox: true,
                            ),
                            items: controller.customerNameList,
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
                            onChanged: (value) {
                              controller.customer = value!;
                            },
                            selectedItem: controller.customer.isEmpty
                                ? null
                                : controller.customer,
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(right: 15, top: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                onTap: () {},
                                child: Container(
                                  height: 35,
                                  width: 120,
                                  decoration: BoxDecoration(
                                      color: colorPrimary,
                                      borderRadius: BorderRadius.circular(100)),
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
                        SizedBox(
                          height: 10,
                        ),
                        CustomContainer(),
                        SizedBox(
                          height: 10,
                        ),
                        CustomContainer(),
                        SizedBox(
                          height: 10,
                        ),
                        CustomContainer(),
                        SizedBox(
                          height: 10,
                        ),
                        CustomContainer(),
                      ],
                    ),
                  ),
                ),
              );
            },
          )),
    );
  }
}
