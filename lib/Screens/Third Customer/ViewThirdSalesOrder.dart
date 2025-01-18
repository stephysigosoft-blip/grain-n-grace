import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/ViewThirdSalesOrderController.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/EditPrimaryCustomer.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/ExpansionTileCustom.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/EditThirdSalesOrder.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/NewThirdSalesOrder.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/widgets.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/HelperController.dart';
import '../Widgets/MySeperator.dart';

class ViewthirdSalesOrder extends StatefulWidget {
  const ViewthirdSalesOrder({super.key});

  @override
  State<ViewthirdSalesOrder> createState() => _ViewthirdSalesOrderState();
}

class _ViewthirdSalesOrderState extends State<ViewthirdSalesOrder> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return Scaffold(
            backgroundColor: bgGray,
            appBar:
                AppBarWidget(onTap1: () {}, title: Strings.view_Third_sales),
            body: GetBuilder<ViewThirdSalesOrderController>(
              init: ViewThirdSalesOrderController(),
              initState: (state) {
                Get.put(HelperContrller()).getSecondaryCustomer().then(
                    (value) =>
                        state.controller?.customerNameList.addAll(value));
                Get.put(HelperContrller())
                    .getItemName()
                    .then((value) => state.controller?.itemList.addAll(value));
                Get.put(HelperContrller()).fetchThirdCustomers().then((value) =>
                    state.controller?.thirdCustomerNameList.addAll(value));
                Get.put(ViewThirdSalesOrderController()).getDistributors();
                Get.put(HelperContrller()).fetchEmployee().then((value) {
                  List<String> employeeNames = value
                      .map((employee) => employee['employeeName'] as String)
                      .toList();
                  state.controller?.employeeList.addAll(employeeNames);
                  Get.put(HelperContrller()).secondaryCustomerIdAndName().then(
                      (value) => state.controller?.secondaryCustomerIdAndName
                          .addAll(value));
                });
              },
              builder: (controller) => Container(
                color: bgGray,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropDownWidgetWithStringValue(
                        hintText: Strings.employee,
                        labelText: Strings.employee,
                        icon: Image.asset(
                          'lib/Assets/Images/upanddownarrow.png',
                          height: 14,
                          width: 14,
                          color: Colors.grey.shade900,
                        ),
                        itemAsString: (value) {
                          return value;
                        },
                        items: controller.employeeList,
                        onChanged: (value) {
                          if (value != null) {
                            controller.employee = value;
                            controller.thirdsalescontrollerlist.clear();
                            controller.fetchThirdSalesData();
                            setState(() {});
                          }
                        },
                      ),
                      DropDownWidget(
                        hintText: Strings.primary_customer_name,
                        labelText: Strings.primary_customer_name,
                        icon: Image.asset(
                          'lib/Assets/Images/upanddownarrow.png',
                          height: 14,
                          width: 14,
                          color: Colors.grey.shade900,
                        ),
                        itemAsString: (Customer customer) =>
                            customer.customerName,
                        items: controller.customerIdAndName,
                        onChanged: (Customer? value) {
                          if (value != null) {
                            controller.primaryCustomerName = value.customerName;
                            controller.thirdsalescontrollerlist.clear();
                            controller.fetchThirdSalesData();
                            setState(() {});
                          }
                        },
                      ),
                      DropDownWidgetWithStringValue(
                        hintText: Strings.secondaryCustomerName,
                        labelText: Strings.secondaryCustomerName,
                        icon: Image.asset(
                          'lib/Assets/Images/upanddownarrow.png',
                          height: 14,
                          width: 14,
                          color: Colors.grey.shade900,
                        ),
                        itemAsString: (value) => value,
                        items: controller.secondaryCustomerIdAndName2,
                        onChanged: (value) {
                          if (value != null) {
                            controller.secondaryCustomerName = value;
                            controller.thirdsalescontrollerlist.clear();
                            controller.fetchThirdSalesData();
                            setState(() {});
                          }
                        },
                      ),
                      DropDownWidgetWithStringValue(
                          hintText: Strings.thirdCustomername,
                          labelText: Strings.thirdCustomername,
                          icon: Image.asset(
                            'lib/Assets/Images/upanddownarrow.png',
                            height: 14,
                            width: 14,
                            color: Colors.grey.shade900,
                          ),
                          itemAsString: (value) {
                            return value;
                          },
                          items: controller.thirdCustomerNameList),
                      DropDownWidgetWithStringValue(
                        hintText: Strings.item_name,
                        labelText: Strings.item_name,
                        icon: Image.asset(
                          'lib/Assets/Images/upanddownarrow.png',
                          height: 14,
                          width: 14,
                          color: Colors.grey.shade900,
                        ),
                        itemAsString: (value) => value,
                        items: controller.itemList,
                        onChanged: (value) {
                          if (value != null) {
                            controller.itemName = value;
                            controller.thirdsalescontrollerlist.clear();
                            controller.fetchThirdSalesData();
                            setState(() {});
                          }
                        },
                      ),
                      Obx(
                        () {
                          if (controller.isLoading.value == true) {
                            return LoadingWidget();
                          } else {
                            return Expanded(
                                child: controller
                                        .thirdsalescontrollerlist.isEmpty
                                    ? NoDataWidget()
                                    : ListView.builder(
                                        itemCount: controller
                                            .thirdsalescontrollerlist.length,
                                        itemBuilder: (context, index) {
                                          var currency = controller
                                              .thirdsalescontrollerlist[index];
                                          return ExpansionTileCustom(
                                            editClick: () {
                                              Get.off(EditThirdSalesOrder(),
                                                  arguments:
                                                      "Edit ThirdSalesOrder");
                                            },
                                            title: Column(
                                              children: [
                                                const SizedBox(
                                                  height: 15,
                                                ),
                                                ExpansionTileRowWidget(
                                                    text1: Strings.item_code,
                                                    text2: currency.name
                                                        .toString()),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                ExpansionTileRowWidget(
                                                    text1: Strings.item_name,
                                                    text2: currency.name
                                                        .toString()),
                                              ],
                                            ),
                                            children: [
                                              Container(
                                                alignment: Alignment.topLeft,
                                                color: Colors.white,
                                                padding: EdgeInsets.only(
                                                    bottom: 10, top: 10),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    ExpansionTileRowWidget(
                                                        text1: Strings.quantity,
                                                        text2: currency.totalQty
                                                            .toString()),
                                                    SizedBox(
                                                      height: 15,
                                                    ),
                                                    ExpansionTileRowWidget(
                                                        text1: Strings.rate,
                                                        text2: currency
                                                            .plcConversionRate
                                                            .toString()),
                                                    SizedBox(
                                                      height: 15,
                                                    ),
                                                    ExpansionTileRowWidget(
                                                        text1: Strings
                                                            .basic_amount,
                                                        text2: currency.total
                                                            .toString()),
                                                    SizedBox(
                                                      height: 15,
                                                    ),
                                                    ExpansionTileRowWidget(
                                                        text1: Strings.tax,
                                                        text2: currency
                                                            .totalTaxesAndCharges
                                                            .toString()),
                                                    SizedBox(
                                                      height: 15,
                                                    ),
                                                    ExpansionTileRowWidget(
                                                        text1: Strings
                                                            .final_amount,
                                                        text2: currency
                                                            .roundedTotal
                                                            .toString()),
                                                    SizedBox(
                                                      height: 15,
                                                    ),
                                                    ExpansionTileRowWidget(
                                                        text1: Strings
                                                            .scheme_discount,
                                                        text2: currency
                                                            .discountAmount
                                                            .toString()),
                                                    Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .end,
                                                        children: [
                                                          SizedBox(
                                                            height: 10,
                                                          ),
                                                          MySeparator(
                                                            color: lineColor,
                                                            height: 1,
                                                          ),
                                                          EditButton(
                                                            onPressed: () {
                                                              Get.off(
                                                                  NewThirdSalesOrder(),
                                                                  arguments:
                                                                      "Edit ThirdSalesOrder");
                                                              print(
                                                                  "Button Tapped");
                                                            },
                                                          ),
                                                        ]),
                                                  ],
                                                ),
                                              )
                                            ],
                                          );
                                        },
                                      ));
                          }
                        },
                      )
                    ]),
              ),
            ));
      },
    );
  }
}
