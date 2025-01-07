import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../Controllers/HelperController.dart';
import '../../Controllers/SalesOrderController.dart';
import '../../Model/PriceListModel.dart';
import '../../Model/SecondarySalesOrderModel.dart';
import '../../Model/TaxTemplateModel.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../../Utils/Utils.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';
import '../Widgets/GradientButton.dart';

class EditSecondarySalesOrder extends StatefulWidget {
  final SecondarySalesOrder salesData;

  const EditSecondarySalesOrder({Key? key, required this.salesData})
      : super(key: key);
  @override
  State<EditSecondarySalesOrder> createState() =>
      _EditSecondarySalesOrderState();
}

class _EditSecondarySalesOrderState extends State<EditSecondarySalesOrder> {
  final formKey = GlobalKey<FormState>();
  final itemFormKey = GlobalKey<FormState>();
  SalesOrderController controller = Get.put(SalesOrderController());

  late Customer customer;
  late Customer secondarycustomers;
  ItemData? itemName;
  ItemData? itemCode;
  final itemCodedropDownKey = GlobalKey<DropdownSearchState>();
  final itemNamedropDownKey = GlobalKey<DropdownSearchState>();

  @override
  void initState() {
    super.initState();
    controller.customer = widget.salesData.customer;
    controller.distributorName = widget.salesData.customer;
    controller.itemCode = widget.salesData.itemCode;
    controller.itemName = widget.salesData.itemName;
    controller.dateController.text =
        DateFormat('dd MMM yyyy').format(DateTime.now());
    customer = Customer(
        customerId: widget.salesData.customer,
        customerName: widget.salesData.customerName);
    secondarycustomers = Customer(
        customerId: widget.salesData.secondaryCustomer,
        customerName: "Secondary Customer");
    itemName = ItemData(
        itemName: widget.salesData.itemName,
        itemCode: widget.salesData.itemCode);
    itemCode = ItemData(
        itemName: widget.salesData.itemName,
        itemCode: widget.salesData.itemCode);
    controller.quantityController.text = widget.salesData.qty;
    controller.rateController.text = widget.salesData.rate;
    controller.finalAmountController.text = widget.salesData.finalAmount;
    controller.taxController.text = widget.salesData.tax;
    controller.basicAmountController.text = (double.parse(
                controller.rateController.text.isEmpty
                    ? "0"
                    : controller.rateController.text) *
            double.parse(controller.quantityController.text.isEmpty
                ? "0"
                : controller.quantityController.text))
        .toStringAsFixed(3);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await controller.getTaxAndItems(taxItemCode: widget.salesData.itemCode);
      controller.taxTemplate = controller
          .getTaxTemplateFromItemName(widget.salesData.itemTaxTemplate);
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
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
            'Edit Secondary Sales Order',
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
          didChangeDependencies: (state) {
            // Get.put(HelperContrller())
            //     .secondaryCustomerIdAndName()
            //     .then((value) {
            //   value.forEach((e) {
            //     if (secondarycustomers.customerId == e.customerId) {
            //       secondarycustomers.customerName = e.customerName;
            //       setState(() {});
            //     }
            //   });
            //   state.controller?.secondaryCustomerIdAndName.addAll(value);
            // });
            Get.put(HelperContrller()).customerIdAndName().then(
                (value) => state.controller?.customerIdAndName.addAll(value));
            Get.put(HelperContrller())
                .itemNameAndCode()
                .then((value) => state.controller?.itemCodeType.addAll(value));
          },
          builder: (_) {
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
                                    borderSide:
                                        BorderSide(color: Colors.grey.shade300)),
                                enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                hintText: Strings.primaryCustomerName,
                                label: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.primaryCustomerName, children: [])),
                                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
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
                              return "Enter ${Strings.primaryCustomerName}";
                            }
                            return null;
                          },
                          onChanged: (Customer? value) {
                            controller.distributorName = value!.customerId;
                            customer = value;
                            print(controller.customer);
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
                          itemAsString: (Customer customer) =>
                              customer.customerName,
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
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                hintText: Strings.secondarycustomers,
                                label: Text(
                                  Strings.secondarycustomers,
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14.0,
                                      fontFamily: "Poppins-Regular"),
                                ),
                                hintStyle:
                                    TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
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
                          onChanged: (Customer? value) {
                            controller.secondaryCustomer = value!.customerId;
                            secondarycustomers = value;
                            print(controller.secondaryCustomer);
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
                                      hintText: Strings.itemCode,
                                      label: Text(
                                        Strings.itemCode,
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 14.0,
                                            fontFamily: "Poppins-Regular"),
                                      ),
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
                                    itemName = value;
                                    controller.itemCode =
                                        itemName?.itemCode ?? "";
                                    controller.itemName =
                                        itemName?.itemName ?? "";
                                    print('${value!.itemName}');
                                    print('${value.itemCode}');
                                    controller.getTaxAndItems(
                                        taxItemCode: controller.itemCode!);
                                    PriceItem data =
                                        await Get.find<HelperContrller>()
                                            .priceList(
                                                customerId:
                                                    controller.distributorName,
                                                itemCode: value.itemCode,
                                                customerName:
                                                    customer?.customerName ??
                                                        "");
                                    print('rate ${data.rate}');
                                    controller.rateController.text =
                                        double.parse(data.rate)
                                            .toStringAsFixed(2);
                                    controller
                                        .quantityController.text = controller
                                            .quantityController.text.isEmpty
                                        ? "1"
                                        : controller.quantityController.text;

                                    controller.basicAmountController.text =
                                        (double.parse(data.rate) *
                                                double.parse(controller
                                                    .quantityController.text))
                                            .toStringAsFixed(2);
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
                                            fontFamily: "Poppins-Regular"),
                                      ),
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
                                    itemCode = value;
                                    controller.itemName =
                                        itemCode?.itemName ?? "";
                                    print('${value!.itemName}');
                                    controller.itemCode =
                                        itemCode?.itemCode ?? "";
                                    controller.getTaxAndItems(
                                        taxItemCode: controller.itemCode!);
                                    PriceItem data =
                                        await Get.find<HelperContrller>()
                                            .priceList(
                                                customerId:
                                                    controller.distributorName,
                                                itemCode: value.itemCode,
                                                customerName:
                                                    customer?.customerName ??
                                                        "");
                                    print('rate ${data.rate}');
                                    controller.rateController.text =
                                        double.parse(data.rate)
                                            .toStringAsFixed(2);
                                    controller
                                        .quantityController.text = controller
                                            .quantityController.text.isEmpty
                                        ? "1"
                                        : controller.quantityController.text;

                                    controller.basicAmountController.text =
                                        (double.parse(data.rate) *
                                                double.parse(controller
                                                    .quantityController.text))
                                            .toStringAsFixed(2);
                                    setState(() {});
                                  }
                                },
                                selectedItem: itemName,
                              ),
                            ),
                            SizedBox(height: 15),
                            CustomTextField(
                              padding: EdgeInsets.symmetric(horizontal: 15),
                              controller: controller.quantityController,
                              textInputType: TextInputType.number,
                              label: Strings.quantity,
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
                                return null;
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
                              fillColor: Colors.grey[300]!,
                              readOnly: true,
                              textInputType: TextInputType.number,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter the basic amount";
                                }
                                return null;
                              },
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
                                    controller.taxTemplate = value;
                                    controller.tax =
                                        controller.taxTemplate!.taxTemplate;
                                    setState(() {});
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
                                        });
                                        itemCodedropDownKey.currentState!
                                            .clear();
                                        itemNamedropDownKey.currentState!
                                            .clear();
                                        controller.finalAmountController.text =
                                            controller.getFinalAmount();
                                      }
                                    },
                                    height: 40,
                                    width: 140,
                                    borderRadius: BorderRadius.circular(20),
                                    child: const Text(Strings.addNewItem,
                                        style: TextStyle(
                                            color: Colors.white,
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
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Enter the final amount";
                          }
                          return null;
                        },
                      ),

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
                                            fontFamily: 'Poppins-Bold',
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
                                    onPressed: () => {Navigator.pop(context)}),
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
                                        if (controller.orderitems.isNotEmpty) {
                                          controller.editSecondarySalesOrder(
                                              name: widget.salesData.name);
                                        } else {
                                          showToast("Please add items");
                                        }
                                      }
                                    },
                                    height: 40,
                                    borderRadius: BorderRadius.circular(20),
                                    child: const Text(Strings.submit,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontFamily: 'Poppins-Bold',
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
  }
}
