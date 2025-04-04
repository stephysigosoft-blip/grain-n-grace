import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Model/TaxTemplateModel.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Screens/LeaveApplication/LeaveApplication.dart';
import 'package:grain_n_grace/Screens/Notifications/NotificationsListing.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/widgets.dart';
import 'package:sizer/sizer.dart';
import '../../Controllers/NewSalesOrderController.dart';
import '../../Model/PriceListModel.dart';
import '../../Resource/colors.dart';
import '../Widgets/CustomTextField.dart';
import '../Widgets/GradientButton.dart';

class EditThirdSalesOrder extends StatefulWidget {
  const EditThirdSalesOrder({super.key});

  @override
  State<EditThirdSalesOrder> createState() => _EditThirdSalesOrderState();
}

class _EditThirdSalesOrderState extends State<EditThirdSalesOrder> {
  ItemData? itemCode;
  ItemData? itemName;
  Customer? customer;
  TaxTemplateData? tax;
  final itemCodedropDownKey = GlobalKey<DropdownSearchState>();
  final itemNamedropDownKey = GlobalKey<DropdownSearchState>();
  final itemFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return Scaffold(
            appBar: AppBarWidget(
                onTap1: () {
                  Get.to(NotificationsListing());
                },
                title: Strings.editThirdSalesOrder),
            body: GetBuilder<NewThirdSalesOrderController>(
              init: NewThirdSalesOrderController(),
              initState: (state) {
              },
              didChangeDependencies: (state) async {
              await  Get.put(HelperContrller()).secondaryCustomerIdAndName("").then(
                        (value) => state.controller?.secondaryCustomerIdAndName
                        .addAll(value));
             await   Get.put(HelperContrller()).customerIdAndName("").then((value) =>
                    state.controller?.customerIdAndName.addAll(value));
              await  Get.put(HelperContrller()).itemNameAndCode().then(
                        (value) => state.controller?.itemCodeType.addAll(value));
              await  Get.put(HelperContrller()).fetchThirdCustomers("").then((value) =>
                    state.controller?.thirdCustomerList.addAll(value));
                state.controller?.finalAmountController.clear();
                String? index =
                    Get.arguments != null ? Get.arguments as String : null;
                state.controller?.salesOrderId = index.toString();
                print("the salesOrder Id assigned ${index.toString()}");
                await Get.put(NewThirdSalesOrderController())
                    .fetchThirdSalesDataForEdit(index.toString());
                await state.controller?.getTaxAndItems();
                state.controller?.update();
              },
              builder: (controller) {
                if (controller.isEditLoading == true) {
                  return Center(child: CircularProgressIndicator());
                } else {
                  return SingleChildScrollView(
                    child: Form(
                      key: itemFormKey,
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: 15),
                            CustomTextField(
                              readOnly: true,
                              padding:
                                  const EdgeInsets.only(left: 15, right: 15),
                              controller: controller.dateController,
                              label: Strings.date,
                              onTap: () {
                                controller.selectDatePicker(context);
                              },
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter the Date";
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),
                            DropDownWidget(
                              isRequired: false,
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
                              validator: (value) {
                                if (value == null) {
                                  return "select a Primary customer";
                                }
                                return "";
                              },
                              onChanged: (value) {
                                controller.distributorName = value!.customerId;
                                customer = value;
                                print(controller.distributorName);
                              },
                              selectedItem: controller.customers,
                            ),
                            SizedBox(height: 15),
                            DropDownWidget(
                              isRequired: false,
                              hintText: Strings.secondaryCustomerName,
                              labelText: Strings.secondaryCustomerName,
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                              itemAsString: (Customer customer) =>
                                  customer.customerName,
                              items: controller.secondaryCustomerIdAndName,
                              onChanged: (value) {
                                if (value != null) {
                                  controller.secondaryCustomer =
                                      value.customerId;
                                  print(controller.secondaryCustomer);
                                }
                              },
                            ),
                            SizedBox(height: 15),
                            DropDownWidget(
                              isRequired: false,
                              hintText: Strings.thirdCustomername,
                              labelText: Strings.thirdCustomername,
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                              itemAsString: (Customer customer) =>
                                  customer.customerName,
                              items: controller.thirdCustomerList,
                              selectedItem: controller.customer3,
                              onChanged: (value) {
                                if (value != null) {
                                  controller.thirdCustomer = value.customerId;
                                  print(controller.thirdCustomer);
                                }
                              },
                            ),
                            SizedBox(height: 15),
                            DropDownWidgetWithTypeItem(
                              hintText: Strings.itemCode,
                              labelText: Strings.itemCode,
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                              itemAsString: (item) => item.itemCode,
                              items: controller.itemCodeType,
                              validation: (value) {
                                if (value == null) {
                                  return "select a Item Code customer";
                                }
                                return "";
                              },
                              selectedItem: itemCode,
                              onChanged: (value) async {
                                if (value != null) {
                                  controller.itemCode = value.itemCode;
                                  itemName = value;
                                  controller.itemName = value.itemName;
                                  print('${value.itemName}');
                                  print('${value.itemCode}');
                                  PriceItem data =
                                      await Get.find<HelperContrller>()
                                          .priceList(
                                              customerId:
                                                  controller.distributorName,
                                              itemCode: value.itemCode,
                                              customerName:
                                                  customer?.customerName ?? "");
                                  print('rate  to be printed ${data.rate}');
                                  print(
                                      "the item code is ${controller.itemCode}");
                                  controller.getTaxAndItems(
                                      taxItemCode: controller.itemCode);
                                  if (data.rate.isNotEmpty) {
                                    controller.rateController.text =
                                        double.parse(data.rate)
                                            .toStringAsFixed(2);
                                  }
                                  controller.quantityController.text =
                                      controller.quantityController.text.isEmpty
                                          ? ""
                                          : controller.quantityController.text;
                                  if (controller
                                      .quantityController.text.isNotEmpty) {
                                    controller.basicAmountController.text =
                                        (double.parse(data.rate) *
                                                double.parse(controller
                                                    .quantityController.text))
                                            .toStringAsFixed(2);
                                  }
                                  setState(() {});
                                }
                              },
                            ),
                            SizedBox(height: 15),
                            DropDownWidgetWithTypeItem(
                              hintText: Strings.itemName,
                              labelText: Strings.itemName,
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                              itemAsString: (item) => item.itemName,
                              items: controller.itemCodeType,
                              selectedItem: itemCode,
                              onChanged: (value) async {
                                if (value != null) {
                                  controller.itemName = value.itemName;
                                  itemCode = value;
                                  controller.itemCode = value.itemCode;
                                  PriceItem data =
                                      await Get.find<HelperContrller>()
                                          .priceList(
                                              customerId:
                                                  controller.distributorName,
                                              itemCode: value.itemCode,
                                              customerName:
                                                  customer?.customerName ?? "");
                                  print('rate ${data.rate}');
                                  controller.getTaxAndItems(
                                      taxItemCode: controller.itemCode!);
                                  if (data.rate.isNotEmpty) {
                                    controller.rateController.text =
                                        double.parse(data.rate)
                                            .toStringAsFixed(2);
                                  }
                                  controller.quantityController.text =
                                      controller.quantityController.text.isEmpty
                                          ? ""
                                          : controller.quantityController.text;
                                  if (controller
                                      .quantityController.text.isNotEmpty) {
                                    controller.basicAmountController.text =
                                        (double.parse(data.rate) *
                                                double.parse(controller
                                                    .quantityController.text))
                                            .toStringAsFixed(2);
                                  }
                                  setState(() {});
                                }
                              },
                            ),
                            SizedBox(height: 15),
                            CustomTextField(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              controller: controller.quantityController,
                              textInputType: TextInputType.number,
                              label: Strings.quantity,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter the quantity";
                                }
                                return null;
                              },
                              onChanged: (value) {
                                controller
                                    .basicAmountController.text = (double.parse(
                                            controller.rateController.text) *
                                        double.parse(
                                            value == null ? "1" : value))
                                    .toString();
                                setState(() {});
                                return null;
                              },
                            ),
                            SizedBox(height: 15),
                            CustomTextField(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              controller: controller.rateController,
                              textInputType: TextInputType.number,
                              label: Strings.rate,
                              onChanged: (value) {
                                controller.basicAmountController.text =
                                    (double.parse(controller
                                                .quantityController.text) *
                                            double.parse(
                                                value == null ? "1" : value))
                                        .toString();
                                setState(() {});
                              },
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter the rate";
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 15),
                            CustomTextField(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              controller: controller.basicAmountController,
                              label: Strings.basic_amount,
                              readOnly: true,
                              fillColor: Colors.grey[300]!,
                              textInputType: TextInputType.number,
                            ),
                            SizedBox(height: 15),
                            DropDownWidgetWithTaxTemplate(
                              hintText: Strings.tax,
                              labelText: Strings.tax,
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                              itemAsString: (item) => item.taxTemplate,
                              items: controller.taxTemplateList,
                              selectedItem: controller.taxTemplate,
                              onChanged: (TaxTemplateData? value) async {
                                if (value != null) {
                                  controller.taxTemplate = value;
                                  controller.tax =
                                      controller.taxTemplate!.taxTemplate;
                                  print(
                                      "the tax to be fetched ${controller.tax}");
                                  tax = value;
                                  setState(() {});
                                }
                              },
                            ),
                            SizedBox(height: 15),
                            AddNewItemButton(
                              buttonText: Strings.addNewItem,
                              onPressed: () {
                                setState(() {
                                  controller.addItems();
                                  itemCode = null;
                                  itemName = null;
                                  tax = null;
                                  controller.finalAmountController.text =
                                      controller.getFinalAmount();
                                });
                              },
                            ),
                            SizedBox(height: 15),
                            CustomTextField(
                              readOnly: true,
                              fillColor: Colors.grey[300]!,
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              controller: controller.finalAmountController,
                              textInputType: TextInputType.number,
                              label: Strings.final_amount,
                            ),
                            SizedBox(height: 15),
                            CancelAndSubmitButtonSet(
                              onCancelPressed: () {
                               Get.back();
                              },
                              onSavePressed: () {
                                if (controller
                                    .finalAmountController.text.isNotEmpty) {
                                  controller.postEditThirdSalesOrder();
                                }
                              },
                            ),
                          ]),
                    ),
                  );
                }
              },
            ));
      },
    );
  }
}
