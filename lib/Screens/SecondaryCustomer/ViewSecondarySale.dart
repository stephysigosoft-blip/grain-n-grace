import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Controllers/HelperController.dart';
import '../../Model/SecondarySalesOrderModel.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../Widgets/NoDataWidget.dart';
import 'SecondarySalesOrderItem.dart';

class ViewSecondarySale extends StatefulWidget {
  ViewSecondarySale({Key? key}) : super(key: key);

  @override
  State<ViewSecondarySale> createState() => _ViewSecondarySaleState();
}

class _ViewSecondarySaleState extends State<ViewSecondarySale> {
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
      Get.find<SalesOrderController>().loadMore(true);
      List<SecondarySalesOrder> data = await Get.find<SalesOrderController>()
          .viewSecondarySalesOrderAPICall();
      if (data.isNotEmpty) {
        Get.find<SalesOrderController>().secondarySalesOrderList.addAll(data);
        Get.find<SalesOrderController>().update();
      }
      print(
          'array length:${Get.find<SalesOrderController>().secondarySalesOrderList.length}');
      Get.find<SalesOrderController>().loadMore(false);
      Get.find<SalesOrderController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

  Customer? secondarycustomers;
  Customer? customer;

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
              Strings.view_secondary_sale,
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
              await Get.put(HelperContrller()).customerIdAndName().then(
                  (value) => state.controller?.customerIdAndName.addAll(value));
              await Get.put(HelperContrller()).getItemName().then(
                  (value) => state.controller?.itemNameList.addAll(value));
              await Get.put(HelperContrller())
                  .secondaryCustomerIdAndName()
                  .then((value) => state.controller?.secondaryCustomerIdAndName2
                      .addAll(value));
              state.controller?.update();
              await Get.put(HelperContrller()).fetchEmployee().then(
                      (value) {
                        List<String> employeeNames = value
                            .map((
                            employee) => employee['employeeName'] as String)
                            .toList();
                        state.controller?.employeeList.addAll(employeeNames);
                      });
              Get.put(HelperContrller()).secondaryCustomerIdAndName().then(
                      (value) => state.controller?.secondaryCustomerIdAndName2
                      .addAll(value));
            },
            builder: (controller) {
              return controller.secondaryCustomerIdAndName2.isEmpty ||
                      controller.customerIdAndName.isEmpty ||
                      controller.itemNameList.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : Container(
                      color: bgGray,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                              Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownSearch<String>(
                                popupProps: PopupProps.menu(
                                  showSelectedItems: false,
                                  showSearchBox: true,
                                  searchDelay: Duration(microseconds: 500),
                                ),
                                itemAsString: (value) {
                                  return value;
                                },
                                items: controller.employeeList,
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
                                          borderRadius: const BorderRadius.all(Radius.circular(80)),
                                          borderSide: BorderSide(color: Colors.grey.shade300)),
                                      enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                      hintText: Strings.employee,
                                      label: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.employee, children: [])),
                                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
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
                                // onChanged: (value) {
                                //   controller.customer = value!.customerId;
                                //   customer = value;
                                //   if (controller.itemName.isNotEmpty &&
                                //       controller.secondaryCustomer.isNotEmpty) {
                                //     controller.secondarySalesOrderList.clear();
                                //     controller.itemCount = 10;
                                //     controller.startCount = 0;
                                //     controller.viewSecondarySalesOrder();
                                //   }
                                //
                                //   print(controller.customer);
                                // },
                                // selectedItem: customer,
                              ),
                            ),
                            SizedBox(height: 15),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownSearch<Customer>(
                                popupProps: PopupProps.menu(
                                  showSelectedItems: false,
                                  showSearchBox: true,
                                  searchDelay: Duration(microseconds: 500),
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
                                          borderRadius: const BorderRadius.all(Radius.circular(80)),
                                          borderSide: BorderSide(color: Colors.grey.shade300)),
                                      enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                      hintText: Strings.primaryCustomerName,
                                      label: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.primaryCustomerName, children: [])),
                                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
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
                                    return "Enter ${Strings.primaryCustomerName}";
                                  }
                                  return null;
                                },
                                onChanged: (Customer? value) {
                                  controller.customer = value!.customerId;
                                  customer = value;
                                  if (
                                      controller.secondaryCustomerIdAndName2.isNotEmpty) {
                                    controller.secondarySalesOrderList.clear();
                                    controller.itemCount = 10;
                                    controller.startCount = 0;
                                    controller.viewSecondarySalesOrder();
                                  }
                                  print(controller.customer);
                                },
                                selectedItem: customer,
                              ),
                            ),
                            SizedBox(height: 15),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownSearch<String>(
                                popupProps: const PopupProps.menu(
                                  showSelectedItems: false,
                                  showSearchBox: true,
                                ),
                                itemAsString: (value){
                                  return value;
                                },
                                items: controller.secondaryCustomerIdAndName2,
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
                                      enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                      hintText: Strings.secondarycustomers,
                                      label: Text(
                                        Strings.secondarycustomers,
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 13.0,
                                            fontFamily: "Poppins-Regular"),
                                      ),
                                      hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                ),
                                validator: (value) {
                                  if (value == null) {
                                    return "Enter the ${Strings.secondarycustomers}";
                                  }
                                  return null;
                                },
                                dropdownButtonProps: DropdownButtonProps(
                                  icon: Image.asset(
                                    'lib/Assets/Images/upanddownarrow.png',
                                    height: 14,
                                    width: 14,
                                    color: Colors.grey.shade900,
                                  ),
                                ),
                                // onChanged: (Customer? value) {
                                //   controller.secondaryCustomer =
                                //       value!.customerId;
                                //   secondarycustomers = value;
                                //   if (controller.customer.isNotEmpty &&
                                //       controller.itemName.isNotEmpty) {
                                //     controller.secondarySalesOrderList.clear();
                                //     controller.itemCount = 10;
                                //     controller.startCount = 0;
                                //     controller.viewSecondarySalesOrder();
                                //   }
                                // },
                                // selectedItem: secondarycustomers,
                              ),
                            ),
                            SizedBox(height: 15),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownSearch<String>(
                                popupProps: const PopupProps.menu(
                                  showSelectedItems: true,
                                  showSearchBox: true,
                                ),
                                items: controller.itemNameList,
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
                                      enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                      hintText: Strings.itemName,
                                      label: Text(
                                        Strings.itemName,
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 14.0,
                                            fontFamily: 'Poppins-Regular'),
                                      ),
                                      floatingLabelBehavior: FloatingLabelBehavior.never,
                                      hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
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
                                  if (controller.customer.isNotEmpty &&
                                      controller.secondaryCustomer.isNotEmpty) {
                                    controller.secondarySalesOrderList.clear();
                                    controller.itemCount = 10;
                                    controller.startCount = 0;
                                    controller.viewSecondarySalesOrder();
                                  }
                                },
                                selectedItem: controller.itemName.isEmpty
                                    ? null
                                    : controller.itemName,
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
                                      child: controller
                                              .secondarySalesOrderList.isEmpty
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
                                                    return SecondarySalesOrderItem(
                                                      data: controller
                                                              .secondarySalesOrderList[
                                                          index],
                                                    );
                                                  },
                                                  itemCount: controller
                                                      .secondarySalesOrderList
                                                      .length,
                                                ),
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
