import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Screens/Widgets/GradientButton.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/HelperController.dart';
import '../../Model/PriceListModel.dart';
import '../../Model/TaxTemplateModel.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class NewSecondarySalesOrder extends StatefulWidget {
  const NewSecondarySalesOrder({Key? key}) : super(key: key);

  @override
  State<NewSecondarySalesOrder> createState() => _NewSecondarySalesOrderState();
}

class _NewSecondarySalesOrderState extends State<NewSecondarySalesOrder> {
  Customer? customer;
  final formKey = GlobalKey<FormState>();
  ItemData? itemCode;
  final itemFormKey = GlobalKey<FormState>();
  ItemData? itemName;
  Customer? secondarycustomers;
  String? selectedCountryCode;

  TaxTemplateData? tax;

  final itemCodedropDownKey = GlobalKey<DropdownSearchState>();
  final itemNamedropDownKey = GlobalKey<DropdownSearchState>();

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
            title: const Text(
              Strings.newsecondarysalesorder,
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
                  margin: const EdgeInsets.only(right: 15),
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
            didChangeDependencies: (state)async {
               await Get.put(HelperContrller()).secondaryCustomerIdAndName("").then(
                      (value) => state.controller?.secondaryCustomerIdAndName
                      .addAll(value));
              Get.put(HelperContrller()).customerIdAndName("").then(
                  (value) => state.controller?.customerIdAndName.addAll(value));
              Get.put(HelperContrller()).itemNameAndCode().then(
                  (value) => state.controller?.itemCodeType.addAll(value));
              state.controller?.dateController.text =
                  DateFormat('dd MMM yyyy').format(DateTime.now());
              state.controller?.getTaxAndItems();
              state.controller?.update();
            },
            builder: (controller) {
              return SingleChildScrollView(
                  child: Container(
                color: bgGray,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomTextField(
                          readOnly: true,
                          padding: const EdgeInsets.only(left: 15, right: 15),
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

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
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
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(color: Colors.grey.shade300)),
                                  enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                  hintText: Strings.primaryCustomerName,
                                  label: RichText(
                                      text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.primary_customer_name, children: [
                                        TextSpan(
                                            text: '*',
                                            style:
                                            const TextStyle(
                                                color: Colors
                                                    .red)),
                                      ])),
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
                                return "select a primary customer";
                              }
                              return null;
                            },
                            onChanged: (Customer? value)async {
                              controller.distributorName = value!.customerId;
                              customer = value;
                              final helperController = Get.find<HelperContrller>();
                              final result = await helperController.secondaryCustomerIdAndName(controller.distributorName.toString());
                              controller.secondaryCustomerIdAndName.clear();
                              controller.secondaryCustomerIdAndName.addAll(result);
                              print(controller.distributorName);
                            },
                            selectedItem: customer,
                          ),
                        ),

                        SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: DropdownSearch<Customer>(
                            popupProps: const PopupProps.menu(
                              showSelectedItems: false,
                              showSearchBox: true,
                            ),
                            itemAsString:(Customer customer) {
                              return customer.customerName;
                            },
                            items: controller.secondaryCustomerIdAndName,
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
                                      borderSide:
                                          BorderSide(color: Colors.grey.shade300)),
                                  hintText: Strings.secondarycustomers,
                                  label:RichText(
                                      text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.secondaryCustomerName, children: [
                                        TextSpan(
                                            text: '*',
                                            style:
                                            const TextStyle(
                                                color: Colors
                                                    .red)),
                                      ])),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                            ),
                            validator: (value) {
                              if (value == null) {
                                return "select a secondary customer";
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
                            onChanged: (Customer? value) {
                              controller.secondaryCustomer = value!.customerId;
                              secondarycustomers = value;
                              print("The Secondary Customer Is ${controller.secondaryCustomer}");
                            },
                            selectedItem: secondarycustomers,
                          ),
                        ),

                        SizedBox(height: 15),
                        Form(
                          key: itemFormKey,
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: DropdownSearch<ItemData>(
                                  key: itemCodedropDownKey,
                                  popupProps: const PopupProps.menu(
                                    showSearchBox: true,
                                  ),
                                  itemAsString: (item) => item.itemCode,
                                  items: controller.itemCodeType,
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
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        errorBorder: OutlineInputBorder(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                                const BorderRadius.all(Radius.circular(80)),
                                            borderSide: BorderSide(color: Colors.grey.shade300)),
                                        enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                        hintText: Strings.itemCode,
                                        label:  RichText(
                                            text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.item_code, children: [
                                              TextSpan(
                                                  text: '*',
                                                  style:
                                                  const TextStyle(
                                                      color: Colors
                                                          .red)),
                                            ])),
                                        hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                  ),
                                  validator: (value) {
                                    if (value == null) {
                                      return "Enter the item code";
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
                                                  customerId: controller
                                                      .distributorName,
                                                  itemCode: value.itemCode,
                                                  customerName:
                                                      customer?.customerName ??
                                                          "");
                                      print('rate ${data.rate}');
                                      controller.getTaxAndItems(
                                          taxItemCode: controller.itemCode);
                                      controller.rateController.text =
                                          double.parse(data.rate)
                                              .toStringAsFixed(2);
                                      controller
                                          .quantityController.text = controller
                                              .quantityController.text.isEmpty
                                          ? ""
                                          : controller.quantityController.text;
                                      if (controller
                                          .quantityController.text.isNotEmpty) {
                                        controller.basicAmountController.text =
                                            (double.parse(data.rate) *
                                                    double.parse(controller
                                                        .quantityController
                                                        .text))
                                                .toStringAsFixed(2);
                                      }
                                      setState(() {});
                                    }
                                  },
                                  selectedItem: itemCode,
                                ),
                              ),
                              SizedBox(height: 15),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: DropdownSearch<ItemData>(
                                  key: itemNamedropDownKey,
                                  popupProps: const PopupProps.menu(
                                    showSearchBox: true,
                                  ),
                                  itemAsString: (item) => item.itemName,
                                  items: controller.itemCodeType,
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
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        errorBorder: OutlineInputBorder(
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                                const BorderRadius.all(Radius.circular(80)),
                                            borderSide: BorderSide(color: Colors.grey.shade300)),
                                        enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                        hintText: Strings.itemName,
                                        label:  RichText(
                                            text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.itemName, children: [
                                              TextSpan(
                                                  text: '*',
                                                  style:
                                                  const TextStyle(
                                                      color: Colors
                                                          .red)),
                                            ])),
                                        hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                  ),
                                  validator: (value) {
                                    if (value == null) {
                                      return "Enter the ${Strings.itemName}";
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
                                  onChanged: (value) async {
                                    if (value != null) {
                                      controller.itemName = value.itemName;
                                      itemCode = value;
                                      controller.itemCode = value.itemCode;
                                      PriceItem data =
                                          await Get.find<HelperContrller>()
                                              .priceList(
                                                  customerId: controller
                                                      .distributorName,
                                                  itemCode: value.itemCode,
                                                  customerName:
                                                      customer?.customerName ??
                                                          "");
                                      print('rate ${data.rate}');
                                      controller.getTaxAndItems(
                                          taxItemCode: controller.itemCode!);
                                      controller.rateController.text =
                                          double.parse(data.rate)
                                              .toStringAsFixed(2);
                                      controller
                                          .quantityController.text = controller
                                              .quantityController.text.isEmpty
                                          ? ""
                                          : controller.quantityController.text;
                                      if (controller
                                          .quantityController.text.isNotEmpty) {
                                        controller.basicAmountController.text =
                                            (double.parse(data.rate) *
                                                    double.parse(controller
                                                        .quantityController
                                                        .text))
                                                .toStringAsFixed(2);
                                      }
                                      setState(() {});
                                    }
                                  },
                                  selectedItem: itemName,
                                ),
                              ),
                              SizedBox(height: 15),
                              CustomTextField(
                                isRequired: true,
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                controller: controller.quantityController,
                                textInputType: TextInputType.number,
                                label: Strings.quantity,
                                onChanged: (value) {
                                  controller.basicAmountController
                                      .text = (double.parse(
                                              controller.rateController.text) *
                                          double.parse(
                                              value == null ? "1" : value))
                                      .toString();
                                  setState(() {});
                                },
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Enter the quantity";
                                  }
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
                                label: Strings.basic_amount, readOnly: true,
                                fillColor: Colors.grey[300]!,
                                textInputType: TextInputType.number,

                              ),
                              SizedBox(height: 15),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: DropdownSearch<TaxTemplateData>(
                                    popupProps: const PopupProps.menu(
                                      showSelectedItems: false,
                                      searchDelay: Duration(microseconds: 500),
                                      showSearchBox: true,
                                    ),
                                    itemAsString: (item) => item.taxTemplate,
                                    items: controller.taxTemplateList,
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
                                          focusedErrorBorder:
                                              OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          hintText: Strings.tax,
                                          label: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.tax, children: [])),
                                          contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                    ),
                                    validator: (value) {
                                      if (value == null) {
                                        return "Enter the ${Strings.tax}";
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
                                    onChanged: (TaxTemplateData? value) async {
                                      if (value != null) {
                                        controller.taxTemplate = value;
                                        controller.tax =
                                            controller.taxTemplate!.taxTemplate;
                                        tax = value;
                                        setState(() {});
                                      }
                                    },
                                    selectedItem: controller.taxTemplate),
                              ),
                              Container(
                                margin: EdgeInsets.only(right: 15, top: 15),
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: GradientButton(
                                      onPressed: () {
                                        if (itemFormKey.currentState!
                                            .validate()) {
                                          controller.addItems();
                                          setState(() {
                                            itemCode = null;
                                            itemName = null;
                                            itemCodedropDownKey.currentState!
                                                .clear();
                                            itemNamedropDownKey.currentState!
                                                .clear();
                                          });
                                          controller
                                                  .finalAmountController.text =
                                              controller.getFinalAmount();
                                        }
                                      },
                                      height: 40,
                                      width: 140,
                                      borderRadius: BorderRadius.circular(20),
                                      child: const Text(Strings.addNewItem,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontFamily: 'Poppins-Bold',
                                              fontWeight: FontWeight.normal))),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 15),
                        CustomTextField(
                          readOnly: true,
                          fillColor: Colors.grey[300]!,
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          controller: controller.finalAmountController,
                          textInputType: TextInputType.number,
                          label: Strings.final_amount,
                          // validator: (value) {
                          //   if (value!.isEmpty) {
                          //     return "Enter the final amount";
                          //   }
                          //   return null;
                          // },
                        ),
                        SizedBox(height: 15),
                        // CustomTextField(
                        //   fillColor: Colors.white,
                        //   padding: EdgeInsets.symmetric(horizontal: 15),
                        //   controller: controller.schemeController,
                        //   textInputType: TextInputType.number,
                        //   label: Strings.scheme,
                        // ),
                        SizedBox(height: 15),

                        Container(
                          margin: const EdgeInsets.all(15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  height: 40,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: colorPrimary,
                                      borderRadius: BorderRadius.circular(50),
                                      border: Border.all(color: colorPrimary)),
                                  child: TextButton(
                                      child: const Text(Strings.cancel,
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: colorPrimary,
                                              fontFamily: 'Poppins-Regular',
                                              fontWeight: FontWeight.normal)),
                                      style: ButtonStyle(
                                          backgroundColor:
                                              MaterialStateProperty.all<Color>(
                                                  Colors.white),
                                          foregroundColor:
                                              MaterialStateProperty.all<Color>(
                                                  colorPrimary),
                                          fixedSize: MaterialStateProperty.all(
                                              const Size(200, 40)),
                                          shape: MaterialStateProperty.all<
                                                  RoundedRectangleBorder>(
                                              RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(50.0),
                                          ))),
                                      onPressed: () =>
                                          {Navigator.pop(context)}),
                                ),
                              ),
                              const SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                  child: GradientButton(
                                      // isButtonDisable:
                                      //     controller.orderitems.isEmpty
                                      //         ? true
                                      //         : false,
                                      onPressed: () {
                                        if (formKey.currentState!.validate()) {
                                          if (controller
                                              .orderitems.isNotEmpty) {
                                            controller
                                                .createSecondarySalesOrder();
                                          } else {
                                            showToast("Please add a item");
                                          }
                                        }
                                      },
                                      height: 40,
                                      borderRadius: BorderRadius.circular(20),
                                      child: const Text(Strings.submit,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontFamily: 'Poppins-Regular',
                                              fontWeight: FontWeight.normal))))
                            ],
                          ),
                        ),
                        // SizedBox(
                        //   height: 30,
                        // ),
                      ],
                    ),
                  ),
                ),
              ));
            },
          ));
    });
  }
}
