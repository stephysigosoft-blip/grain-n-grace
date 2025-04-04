import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Screens/Widgets/GradientButton.dart';
import 'package:intl/intl.dart';

import '../../Controllers/HelperController.dart';
import '../../Model/PriceListModel.dart';
import '../../Model/TaxTemplateModel.dart';
import '../../Model/ViewSalesOrderModel.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class EditPrimarySalesOrder extends StatefulWidget {
  const EditPrimarySalesOrder({
    Key? key,
    required this.salesData,
  }) : super(key: key);

  final SalesData salesData;

  @override
  State<EditPrimarySalesOrder> createState() => _EditPrimarySalesOrderState();
}

class _EditPrimarySalesOrderState extends State<EditPrimarySalesOrder> {
  SalesOrderController controller = Get.put(SalesOrderController());
  Customer? customer;
  final formKey = GlobalKey<FormState>();
  ItemData? itemCode;
  final itemForm = GlobalKey<FormState>();
  ItemData? itemName;
  TaxTemplateData? tax;

  @override
  void initState() {
    controller.name=widget.salesData.name;
    controller.customer = widget.salesData.customer;
    controller.distributorName = widget.salesData.customer;
    controller.itemCode = widget.salesData.itemCode;
    controller.itemName = widget.salesData.itemName;
    controller.brandName=widget.salesData.brand;
    controller.packageSize =
        widget.salesData.packagingSize.isNotEmpty?
        double.parse(widget.salesData.packagingSize):0.00;
    customer = Customer(
        customerId: widget.salesData.customer,
        customerName: widget.salesData.customerName);
    itemName = ItemData(
        itemName: widget.salesData.itemName,
        itemCode: widget.salesData.itemCode);
    itemCode = ItemData(
        itemName: widget.salesData.itemName,
        itemCode: widget.salesData.itemCode);
    controller.quantityController.text = widget.salesData.qty;
    controller.dateController.text =
        DateFormat('dd MMM yyyy').format(DateTime.now());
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
        .toStringAsFixed(2);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await controller.getTaxAndItems(taxItemCode: widget.salesData.itemCode);
      // if (itemForm.currentState!
      //     .validate()) {
      //   // controller.addItems();
      //   setState(() {
      //     itemCode = null;
      //     itemName = null;
      //   });
      // }
      controller.taxTemplate = controller
          .getTaxTemplateFromItemName(widget.salesData.itemTaxTemplate);
      controller.update(); // controller.addItems();
    });
    setState(() {});
    super.initState();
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
            "Edit Primary Sales Order",
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontFamily: 'Poppins-Regular',
                fontWeight: FontWeight.bold),
          ),
          actions: [
            InkWell(
              onTap: () {
                Get.to(const NotificationsListing());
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
          initState: (_) {},
          didChangeDependencies: (state) async {
            await Get.put(HelperContrller()).fetchBrandName().then(
                    (value) => state.controller?.brandNames.addAll(value));
            await Get.put(HelperContrller()).getPackageSize().then(
                    (value) =>
                    state.controller?.packageSizeList.addAll(value!));
            await Get.put(HelperContrller()).customerIdAndName("").then(
                (value) => state.controller?.customerIdAndName.addAll(value));
            await Get.put(HelperContrller()).itemNameAndCode().then((value) {
              state.controller?.itemCodeType.addAll(value);
            });
            state.controller?.update();
          },
          builder: (_) {
            return controller.itemCodeType.isEmpty ||
                    controller.customerIdAndName.isEmpty
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            // height: 45,
                            child: TextFormField(
                              controller: controller.dateController,
                              readOnly: true,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Enter the Date";
                                }
                                return null;
                              },
                              onTap: () {
                                controller.selectDatePicker(context);
                              },
                              decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                border: InputBorder.none,
                                fillColor: Colors.white,
                                filled: true,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(30.0)),
                                  borderSide: BorderSide(
                                      color: colorPrimaryDark.withOpacity(0.2),
                                      width: 1),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(30.0)),
                                  borderSide: BorderSide(
                                      color: colorPrimaryDark.withOpacity(0.2),
                                      width: 1),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(30.0)),
                                  borderSide: BorderSide(
                                      color: colorPrimaryDark.withOpacity(0.2),
                                      width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(30.0)),
                                  borderSide: BorderSide(
                                      color: colorPrimaryDark.withOpacity(0.2),
                                      width: 1),
                                ),
                                label: RichText(
                                    text: TextSpan(
                                        style: const TextStyle(
                                            color: Colors.black),
                                        text: "Date",
                                        children: [
                                      TextSpan(
                                          text: '*',
                                          style: const TextStyle(
                                              color: Colors.red))
                                    ])),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Column(
                              children: [
                                DropdownSearch<Customer>(
                                  popupProps: PopupProps.menu(
                                    showSelectedItems: false,
                                    showSearchBox: true,
                                    searchDelay: Duration(microseconds: 500),
                                  ),
                                  itemAsString: (Customer customer) =>
                                      customer.customerName,
                                  items: controller.customerIdAndName,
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
                                        hintText: Strings.distributor_name,
                                        label: RichText(
                                            text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.distributor_name, children: [
                                          TextSpan(
                                              text: '*',
                                              style: const TextStyle(
                                                  color: Colors.red)),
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
                                      return "Enter distributor name";
                                    }
                                    return null;
                                  },
                                  onChanged: (Customer? value) {
                                    controller.distributorName =
                                        value!.customerId;
                                    customer = value;
                                    print(controller.distributorName);
                                  },
                                  selectedItem: customer,
                                ),
                                SizedBox(height: 10),
                                Form(
                                  key: itemForm,
                                  child: Column(
                                    children: [
                                      DropdownSearch<ItemData>(
                                        popupProps: const PopupProps.menu(
                                          showSelectedItems: false,
                                          searchDelay:
                                              Duration(microseconds: 500),
                                          showSearchBox: true,
                                        ),
                                        itemAsString: (item) => item.itemCode,
                                        items: controller.itemCodeType,
                                        dropdownDecoratorProps:
                                            DropDownDecoratorProps(
                                          dropdownSearchDecoration:
                                              InputDecoration(
                                                  fillColor: Colors.white,
                                                  filled: true,
                                                  border: OutlineInputBorder(
                                                      borderRadius: const BorderRadius.all(
                                                          Radius.circular(80)),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade300)),
                                                  focusedBorder: OutlineInputBorder(
                                                      borderRadius: const BorderRadius.all(
                                                          Radius.circular(80)),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade300)),
                                                  errorBorder: OutlineInputBorder(
                                                      borderRadius: const BorderRadius.all(
                                                          Radius.circular(80)),
                                                      borderSide: BorderSide(
                                                          color: Colors.grey.shade300)),
                                                  focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                  enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                  hintText: Strings.item_code,
                                                  label: RichText(
                                                      text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.item_code, children: [
                                                    TextSpan(
                                                        text: '*',
                                                        style: const TextStyle(
                                                            color: Colors.red)),
                                                  ])),
                                                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                        ),
                                        validator: (value) {
                                          if (value == null) {
                                            return "Enter the item code";
                                          }
                                          return null;
                                        },
                                        dropdownButtonProps:
                                            DropdownButtonProps(
                                          icon: Image.asset(
                                            'lib/Assets/Images/upanddownarrow.png',
                                            height: 14,
                                            width: 14,
                                            color: Colors.grey.shade900,
                                          ),
                                        ),
                                        onChanged: (value) async {
                                          itemName = value;
                                          controller.itemCode =
                                              itemName?.itemCode ?? "";
                                          controller.itemName =
                                              itemName?.itemName ?? "";
                                          print('${value!.itemName}');
                                          print('${value.itemCode}');
                                          controller.getTaxAndItems(
                                              taxItemCode:
                                                  controller.itemCode!);
                                          PriceItem data =
                                              await Get.find<HelperContrller>()
                                                  .priceList(
                                                      customerId: controller
                                                          .distributorName,
                                                      itemCode: value.itemCode,
                                                      customerName: customer
                                                              ?.customerName ??
                                                          "");
                                          print('rate ${data.rate}');
                                          controller.rateController.text =
                                              double.parse(data.rate)
                                                  .toStringAsFixed(2);
                                          controller.quantityController.text =
                                              controller.quantityController.text
                                                      .isEmpty
                                                  ? "1"
                                                  : controller
                                                      .quantityController.text;

                                          controller.basicAmountController
                                              .text = (double.parse(data.rate) *
                                                  double.parse(controller
                                                      .quantityController.text))
                                              .toStringAsFixed(2);
                                          setState(() {});
                                        },
                                        selectedItem: itemCode,
                                      ),
                                      SizedBox(height: 10),
                                      DropdownSearch<ItemData>(
                                          popupProps: const PopupProps.menu(
                                            showSelectedItems: false,
                                            searchDelay:
                                                Duration(microseconds: 500),
                                            showSearchBox: true,
                                          ),
                                          itemAsString: (item) => item.itemName,
                                          items: controller.itemCodeType,
                                          dropdownDecoratorProps:
                                              DropDownDecoratorProps(
                                            dropdownSearchDecoration:
                                                InputDecoration(
                                                    fillColor: Colors.white,
                                                    filled: true,
                                                    border: OutlineInputBorder(
                                                        borderRadius: const BorderRadius.all(Radius.circular(
                                                            80)),
                                                        borderSide: BorderSide(
                                                            color: Colors.grey
                                                                .shade300)),
                                                    focusedBorder: OutlineInputBorder(
                                                        borderRadius: const BorderRadius.all(
                                                            Radius.circular(
                                                                80)),
                                                        borderSide: BorderSide(
                                                            color: Colors.grey
                                                                .shade300)),
                                                    errorBorder: OutlineInputBorder(
                                                        borderRadius: const BorderRadius.all(Radius.circular(80)),
                                                        borderSide: BorderSide(color: Colors.grey.shade300)),
                                                    focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                    enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                    hintText: Strings.itemName,
                                                    label: RichText(
                                                        text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.itemName, children: [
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
                                              return "Enter the ${Strings.itemName}";
                                            }
                                            return null;
                                          },
                                          dropdownButtonProps:
                                              DropdownButtonProps(
                                            icon: Image.asset(
                                              'lib/Assets/Images/upanddownarrow.png',
                                              height: 14,
                                              width: 14,
                                              color: Colors.grey.shade900,
                                            ),
                                          ),
                                          onChanged: (value) async {
                                            itemCode = value;
                                            controller.itemName =
                                                itemCode?.itemName ?? "";
                                            print('${value!.itemName}');
                                            controller.itemCode =
                                                itemCode?.itemCode ?? "";
                                            controller.getTaxAndItems(
                                                taxItemCode:
                                                    controller.itemCode!);
                                            PriceItem data = await Get.find<
                                                    HelperContrller>()
                                                .priceList(
                                                    customerId: controller
                                                        .distributorName,
                                                    itemCode: value.itemCode,
                                                    customerName: customer
                                                            ?.customerName ??
                                                        "");
                                            print('rate ${data.rate}');
                                            controller.rateController.text =
                                                double.parse(data.rate)
                                                    .toStringAsFixed(2);
                                            controller.quantityController.text =
                                                controller.quantityController
                                                        .text.isEmpty
                                                    ? "1"
                                                    : controller
                                                        .quantityController
                                                        .text;
                                            controller.basicAmountController
                                                    .text =
                                                (double.parse(data.rate) *
                                                        double.parse(controller
                                                            .quantityController
                                                            .text))
                                                    .toStringAsFixed(2);
                                            setState(() {});
                                          },
                                          selectedItem: itemName),
                                      SizedBox(height: 10),
                                      DropdownSearch(
                                          popupProps: const PopupProps.menu(
                                            searchDelay:
                                            Duration(microseconds: 500),
                                            showSearchBox: true,
                                          ),
                                          items: controller.brandNames,
                                          dropdownDecoratorProps:
                                          DropDownDecoratorProps(
                                            dropdownSearchDecoration:
                                            InputDecoration(
                                                fillColor: Colors.white,
                                                filled: true,
                                                border: OutlineInputBorder(
                                                    borderRadius: const BorderRadius
                                                        .all(Radius.circular(
                                                        80)),
                                                    borderSide: BorderSide(
                                                        color: Colors.grey
                                                            .shade300)),
                                                focusedBorder: OutlineInputBorder(
                                                    borderRadius: const BorderRadius
                                                        .all(
                                                        Radius.circular(
                                                            80)),
                                                    borderSide: BorderSide(
                                                        color: Colors.grey
                                                            .shade300)),
                                                errorBorder: OutlineInputBorder(
                                                    borderRadius: const BorderRadius
                                                        .all(Radius.circular(80)),
                                                    borderSide: BorderSide(
                                                        color: Colors.grey
                                                            .shade300)),
                                                focusedErrorBorder: OutlineInputBorder(
                                                    borderRadius: const BorderRadius
                                                        .all(Radius.circular(80)),
                                                    borderSide: BorderSide(
                                                        color: Colors.grey
                                                            .shade300)),
                                                enabledBorder: OutlineInputBorder(
                                                    borderRadius: const BorderRadius
                                                        .all(Radius.circular(80)),
                                                    borderSide: BorderSide(
                                                        color: Colors.grey
                                                            .shade300)),
                                                hintText: Strings.brandName,
                                                label: RichText(
                                                    text: TextSpan(
                                                        style: const TextStyle(
                                                            color: Colors.black),
                                                        text: Strings.brandName,
                                                        children: [
                                                          TextSpan(
                                                              text: '*',
                                                              style:
                                                              const TextStyle(
                                                                  color: Colors
                                                                      .red)),
                                                        ])),
                                                contentPadding: EdgeInsets
                                                    .symmetric(horizontal: 15,
                                                    vertical: 15)),
                                          ),
                                          validator: (value) {
                                            if (value == null) {
                                              return "Enter the ${Strings
                                                  .brandName}";
                                            }
                                            return null;
                                          },
                                          dropdownButtonProps:
                                          DropdownButtonProps(
                                            icon: Image.asset(
                                              'lib/Assets/Images/upanddownarrow.png',
                                              height: 14,
                                              width: 14,
                                              color: Colors.grey.shade900,
                                            ),
                                          ),
                                          onChanged: (value) async {
                                            controller.brandName =
                                                value.toString();
                                          },
                                          selectedItem: controller.brandName),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      DropdownSearch(
                                        popupProps: const PopupProps.menu(
                                          showSelectedItems: false,
                                          searchDelay:
                                          Duration(microseconds: 500),
                                          showSearchBox: true,
                                        ),
                                        items: controller.packageSizeList,
                                        dropdownDecoratorProps:
                                        DropDownDecoratorProps(
                                          dropdownSearchDecoration: InputDecoration(
                                              fillColor: Colors.white,
                                              filled: true,
                                              border: OutlineInputBorder(
                                                  borderRadius: const BorderRadius
                                                      .all(
                                                      Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                              focusedBorder: OutlineInputBorder(
                                                  borderRadius: const BorderRadius
                                                      .all(
                                                      Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                              errorBorder: OutlineInputBorder(
                                                  borderRadius: const BorderRadius
                                                      .all(
                                                      Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors.grey
                                                          .shade300)),
                                              focusedErrorBorder: OutlineInputBorder(
                                                  borderRadius: const BorderRadius
                                                      .all(Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors.grey
                                                          .shade300)),
                                              enabledBorder: OutlineInputBorder(
                                                  borderRadius: const BorderRadius
                                                      .all(Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors.grey
                                                          .shade300)),
                                              label: RichText(text: TextSpan(
                                                  style: const TextStyle(
                                                      color: Colors.black),
                                                  text: Strings
                                                      .sampleOrderpackage,
                                                  children: [])),
                                              contentPadding: EdgeInsets
                                                  .symmetric(
                                                  horizontal: 15, vertical: 15)),
                                        ),
                                        validator: (value) {
                                          if (value == null) {
                                            return "Enter the ${Strings
                                                .sampleOrderpackage}";
                                          }
                                          return null;
                                        },
                                        dropdownButtonProps:
                                        DropdownButtonProps(
                                          icon: Image.asset(
                                            'lib/Assets/Images/upanddownarrow.png',
                                            height: 14,
                                            width: 14,
                                            color: Colors.grey.shade900,
                                          ),
                                        ),
                                        onChanged: (value) async {
                                          if(value!=null){
                                            controller.packageSize=double.parse(value);
                                          }
                                          BrandToItemModel? item = await Get
                                              .put(HelperContrller())
                                              .getItemBasedOnBrand(
                                              controller.brandName??"",controller.packageSize??0.00
                                          );
                                          print(item?.message?.message
                                              .toString());
                                          for (int i = 0; i <
                                              controller.itemCodeType
                                                  .length; i++) {
                                            if (controller.itemCodeType[i]
                                                .itemCode ==
                                                item?.message?.message) {
                                              itemCode =
                                              controller.itemCodeType[i];
                                              itemName =
                                              controller.itemCodeType[i];
                                            }
                                          }
                                          controller.itemCode=itemCode?.itemCode??"";
                                          controller.getTaxAndItems(taxItemCode:controller.itemCode);
                                          PriceItem data = await Get.find<
                                              HelperContrller>()
                                              .priceList(
                                              customerId: controller
                                                  .distributorName,
                                              itemCode:
                                              controller.itemCode,
                                              customerName: customer
                                                  ?.customerName ??
                                                  "");
                                          print('rate ${data.rate}');
                                          if (data.rate.isNotEmpty) {
                                            controller.rateController.text =
                                                double.parse(data.rate)
                                                    .toStringAsFixed(2);
                                          }
                                          controller.quantityController
                                              .text = controller
                                              .quantityController
                                              .text
                                              .isEmpty
                                              ? ""
                                              : controller
                                              .quantityController.text;
                                          if (controller.quantityController
                                              .text.isNotEmpty) {
                                            controller.basicAmountController
                                                .text = (double.parse(
                                                data.rate) *
                                                double.parse(controller
                                                    .quantityController
                                                    .text))
                                                .toStringAsFixed(2);
                                          }
                                          controller.getTaxAndItems(
                                              taxItemCode:
                                              controller.itemCode);

                                          setState(() {});
                                        },
                                        selectedItem: controller.packageSize,
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      CustomTextField(
                                        padding: EdgeInsets.zero,
                                        controller:
                                            controller.quantityController,
                                        label: Strings.quantity,
                                        isRequired: true,
                                        textInputType: TextInputType.number,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "Enter the qunatity";
                                          }
                                          return null;
                                        },
                                        onChanged: (value) {
                                          controller.basicAmountController
                                              .text = (double.parse(controller
                                                      .rateController.text) *
                                                  double.parse(value == null
                                                      ? "1"
                                                      : value))
                                              .toString();
                                          setState(() {});
                                          return null;
                                        },
                                      ),
                                      SizedBox(height: 10),
                                      CustomTextField(
                                        padding: EdgeInsets.zero,
                                        controller: controller.rateController,
                                        label: Strings.rate,
                                        onChanged: (value) {
                                          controller.basicAmountController
                                              .text = (double.parse(controller
                                                      .quantityController
                                                      .text) *
                                                  double.parse(value == null
                                                      ? "1"
                                                      : value))
                                              .toString();
                                          setState(() {});
                                          return null;
                                        },
                                        textInputType: TextInputType.number,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "Enter the rate";
                                          }
                                          return null;
                                        },
                                      ),
                                      SizedBox(height: 10),
                                      CustomTextField(
                                        padding: EdgeInsets.zero,
                                        fillColor: Colors.grey[300]!,
                                        readOnly: true,
                                        controller:
                                            controller.basicAmountController,
                                        label: Strings.basic_amount,
                                        textInputType: TextInputType.number,
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "Enter the amount";
                                          }
                                          return null;
                                        },
                                      ),
                                      SizedBox(height: 10),
                                      DropdownSearch<TaxTemplateData>(
                                          popupProps: const PopupProps.menu(
                                            showSelectedItems: false,
                                            searchDelay:
                                                Duration(microseconds: 500),
                                            showSearchBox: true,
                                          ),
                                          itemAsString: (item) =>
                                              item.taxTemplate,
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
                                                        color: Colors
                                                            .grey.shade300)),
                                                focusedBorder: OutlineInputBorder(
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(80)),
                                                    borderSide: BorderSide(
                                                        color: Colors
                                                            .grey.shade300)),
                                                errorBorder: OutlineInputBorder(
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(80)),
                                                    borderSide: BorderSide(color: Colors.grey.shade300)),
                                                focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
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
                                          dropdownButtonProps:
                                              DropdownButtonProps(
                                            icon: Image.asset(
                                              'lib/Assets/Images/upanddownarrow.png',
                                              height: 14,
                                              width: 14,
                                              color: Colors.grey.shade900,
                                            ),
                                          ),
                                          onChanged:
                                              (TaxTemplateData? value) async {
                                            controller.taxTemplate = value;
                                            controller.tax = controller
                                                .taxTemplate!.taxTemplate;
                                            tax = value;
                                            setState(() {});
                                          },
                                          selectedItem: controller.taxTemplate),
                                    ],
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 15, top: 15),
                                  child: Align(
                                    alignment: Alignment.topRight,
                                    child: GradientButton(
                                        onPressed: () {
                                          if (itemForm.currentState!
                                              .validate()) {
                                            controller.addItems();
                                            setState(() {
                                              itemCode = null;
                                              itemName = null;
                                            });
                                            controller.finalAmountController
                                                    .text =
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
                                                fontFamily: 'Poppins-Regular',
                                                fontWeight: FontWeight.bold))),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 5),
                          CustomTextField(
                            readOnly: true,
                            controller: controller.finalAmountController,
                            label: Strings.final_amount,
                            fillColor: Colors.grey[300]!,
                            textInputType: TextInputType.number,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Enter the final amount";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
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
                                        border:
                                            Border.all(color: colorPrimary)),
                                    child: TextButton(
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
                                              // side: BorderSide(color: colorPrimary),
                                            ))),
                                        onPressed: () =>
                                            {Navigator.pop(context)},
                                        child: const Text(Strings.cancel,
                                            style: TextStyle(
                                                fontSize: 14,
                                                color: colorPrimary,
                                                fontFamily: 'Poppins-Bold ',
                                                fontWeight: FontWeight.normal))),
                                  ),
                                ),
                                const SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                    child: GradientButton(
                                        onPressed: () {
                                          if (formKey.currentState!
                                              .validate()) {
                                            controller.editPrimarySalesOrder(
                                              name1: controller.name
                                            );
                                          }
                                        },
                                        height: 40,
                                        borderRadius: BorderRadius.circular(20),
                                        child: Text(Strings.submit,
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontFamily: 'Poppins-Regular',
                                                fontWeight:
                                                    FontWeight.normal))))
                              ],
                            ),
                          ),
                          // SizedBox(
                          //   height: 30,
                          // ),
                        ],
                      ),
                    ));
          },
        ));
  }
}
