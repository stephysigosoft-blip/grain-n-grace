// ignore_for_file: prefer_const_constructors

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/PaymentOutstandingController.dart';

import 'package:grain_n_grace/Screens/PaymentOutStanding/AmountsTile.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class PaymentOutStanding extends StatelessWidget {
  const PaymentOutStanding({Key? key}) : super(key: key);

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
                Strings.paymentOtStanding,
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
            body: GetBuilder<PaymentOutstandingController>(
              init: PaymentOutstandingController(),
              initState: (_) async {
                // Get.put(PaymentOutstandingController()).assignCustomerName();
              },
              didChangeDependencies: (state) async {
                await Get.put(HelperContrller()).customerIdAndName().then(
                    (value) => state.controller?.customerList.addAll(value));
                state.controller?.getPaymentOutstandingReport();
                state.controller?.update();
              },
              builder: (controller) {
                return controller.isLoading == true
                    ? Center(child: CircularProgressIndicator())
                    : Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 30,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                height: 65,
                                child: DropdownSearch<Customer>(
                                  popupProps: PopupProps.menu(
                                    showSelectedItems: false,
                                    showSearchBox: true,
                                  ),
                                  itemAsString: (Customer customer) =>
                                      customer.customerName,
                                  items: controller.customerList,
                                  dropdownDecoratorProps:
                                      DropDownDecoratorProps(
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
                                            fontSize: 14,
                                            fontFamily: 'Poppins-Regular',
                                            fontWeight: FontWeight.normal),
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
                                  onChanged: (Customer? value) {
                                    controller.customer_id = value!.customerId;
                                    controller.customer = value;
                                    controller.customer_name =
                                        value.customerName;
                                    controller.update();
                                  },
                                  selectedItem: controller.customer,
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 15),
                                alignment: Alignment.topRight,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        controller
                                            .getPaymentOutstandingReport();
                                        showToast( controller.message.last.totalOutstanding.toString());
                                        controller.update();
                                      },
                                      child: Container(
                                        width: 115,
                                        height: 35,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            color: Color(0xff554625)),
                                        child: Center(
                                          child: Text(
                                            Strings.submit,
                                            style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 9,
                                    ),
                                    RichText(
                                        text: TextSpan(children: [
                                      TextSpan(
                                        text: "Total amount :",
                                        style: TextStyle(
                                          fontFamily: "Poppins-Regular",
                                          color: Colors.black,
                                          fontSize: 12,
                                        ),
                                      ),
                                      TextSpan(
                                        text:controller.message.isNotEmpty?controller.message.last.totalOutstanding.toString():"",
                                        style: TextStyle(
                                          fontFamily: "Poppins-Bold",
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      )
                                    ]))
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              controller.message.length == 0
                                  ? Container(
                                      margin: EdgeInsets.only(top: 220),
                                      child: Text(
                                        Strings.noResultsFound,
                                        style: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontWeight: FontWeight.bold,
                                            color: Colors.grey.shade800,
                                            fontSize: 18),
                                      ),
                                    )
                                  : SingleChildScrollView(
                                      physics: ScrollPhysics(),
                                      child: ListView.builder(
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemCount: controller.message.length-1,
                                          itemBuilder: (context, index) {
                                            return Column(
                                              children: [
                                                SizedBox(
                                                  height: 10,
                                                ),
                                                AmountsTile(
                                                    data: controller
                                                        .message[index]),
                                              ],
                                            );
                                          }),
                                    ),
                            ],
                          ),
                        ),
                      );
              },
            )));
  }
}
