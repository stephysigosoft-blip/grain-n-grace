import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Controllers/ChefController.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/HelperController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class ProductDemoFeedback extends StatefulWidget {
  const ProductDemoFeedback({Key? key}) : super(key: key);

  @override
  State<ProductDemoFeedback> createState() => _ProductDemoFeedbackState();
}

enum Radiovalue { Approve, Notapproved, Noresponse }

class _ProductDemoFeedbackState extends State<ProductDemoFeedback> {
  bool visible = true;
  String month_Controller = "01 Jan 2023";
  bool loading = true;
  ItemData? item;
  Customer? customer;
  Customer? secondaryCustomer;
  ItemData? itemName;
  ItemData? itemCode;
  final formKey = GlobalKey<FormState>();

  String month = '';
  Future<DateTime?> _selectMonth(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null)
      // ignore: curly_braces_in_flow_control_structures
      setState(() {
        month = DateFormat('yyyy-MM-dd').format(d);
        // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
        month_Controller = DateFormat('dd MMM yyyy').format(d);
        print(month);
      });
    return d;
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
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
              Strings.productdemofeedback,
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
          body: SingleChildScrollView(
            child: GetBuilder<ChefController>(
                init: ChefController(),
                initState: (_) {},
                didChangeDependencies: (state) async {
                  ChefController chefController = Get.find<ChefController>();

                  await Get.put(HelperContrller())
                      .getChefName()
                      .then((value) => state.controller?.chefs.addAll(value));
                  var controller = Get.put(HelperContrller());
                  controller.customerIdAndName().then(
                      (value) => state.controller?.customerList.addAll(value));
                  controller.secondaryCustomerIdAndName().then((value) =>
                      state.controller?.secondaryCustomerList.addAll(value));
                  controller.itemNameAndCode().then(
                      (value) => state.controller?.itemList.addAll(value));
                  chefController.fetchproductdemoitems();
                },
                builder: (controller) {
                  return controller.isLoading.value
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : Form(
                          key: formKey,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  ////
                                  DropdownSearch<String>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: true,
                                      showSearchBox: true,
                                    ),
                                    itemAsString: (item) => item,
                                    items: controller.productdemoitem,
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
                                          hintText: 'Product demo',
                                          floatingLabelBehavior: FloatingLabelBehavior.never,
                                          hintStyle: TextStyle(color: colorPrimary, fontSize: 14.0, fontFamily: "Poppins-Regular"),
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
                                    autoValidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onChanged: (value) {
                                      controller.productdemo = value!;
                                    },
                                    validator: (value) {
                                      if (value == null) {
                                        return "Select Product demo";
                                      }
                                      return null;
                                    },
                                    selectedItem: controller.productdemo.isEmpty
                                        ? null
                                        : controller.productdemo,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  DropdownSearch<String>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: true,
                                      showSearchBox: true,
                                    ),
                                    itemAsString: (item) => item,
                                    items: controller.chefs,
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
                                          hintText: Strings.chefname,
                                          floatingLabelBehavior: FloatingLabelBehavior.never,
                                          hintStyle: TextStyle(color: colorPrimary, fontSize: 14.0, fontFamily: "Poppins-Regular"),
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
                                    autoValidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onChanged: (value) {
                                      controller.Chefname = value!;
                                    },
                                    validator: (value) {
                                      if (value == null) {
                                        return "Select Chef";
                                      }
                                      return null;
                                    },
                                    selectedItem: controller.Chefname.isEmpty
                                        ? null
                                        : controller.Chefname,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  DropdownSearch<Customer>(
                                    popupProps: const PopupProps.menu(
                                      showSearchBox: true,
                                    ),
                                    itemAsString: (Customer item) =>
                                        item.customerName,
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
                                          focusedErrorBorder:
                                              OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          hintText: Strings.primarycustomers,
                                          floatingLabelBehavior: FloatingLabelBehavior.never,
                                          hintStyle: TextStyle(fontSize: 13.0, fontFamily: "Poppins-Regular"),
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
                                    autoValidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onChanged: (Customer? value) {
                                      controller.distributorName =
                                          value?.customerId ?? "";
                                      customer = value;
                                    },
                                    validator: (value) {
                                      if (value == null) {
                                        return "Select Primary customer";
                                      }
                                      return null;
                                    },
                                    selectedItem: customer,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  DropdownSearch<Customer>(
                                    popupProps: const PopupProps.menu(
                                      showSearchBox: true,
                                    ),
                                    itemAsString: (Customer item) =>
                                        item.customerName,
                                    items: controller.secondaryCustomerList,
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
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          hintText: Strings.secondarycustomers,
                                          floatingLabelBehavior: FloatingLabelBehavior.never,
                                          hintStyle: TextStyle(fontSize: 13.0, fontFamily: "Poppins-Regular"),
                                          contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                    ),
                                    autoValidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    validator: (value) {
                                      if (value == null) {
                                        return "Select secondary customer";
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
                                      controller.secondaryCustomer =
                                          value?.customerId ?? "";
                                      secondaryCustomer = value;
                                      print(controller.secondaryCustomer);
                                    },
                                    selectedItem: secondaryCustomer,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  TextFormField(
                                    onTap: () async {
                                      var dateTime =
                                          await _selectMonth(context);
                                      controller.dates =
                                          DateFormat('yyyy-MM-dd')
                                              .format(dateTime!);
                                      controller.date.text =
                                          DateFormat('dd MMM yyyy')
                                              .format(dateTime);
                                    },
                                    controller: controller.date,
                                    readOnly: true,
                                    decoration: InputDecoration(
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
                                      contentPadding:
                                          EdgeInsets.symmetric(horizontal: 16),
                                      fillColor: Colors.white,
                                      filled: true,
                                      hintText: "Date",
                                      hintStyle: const TextStyle(
                                          fontSize: 13.0,
                                          fontFamily: "Poppins-Regular"),
                                      suffixIcon: IconButton(
                                          onPressed: () async {
                                            var dateTime =
                                                await _selectMonth(context);
                                            controller.dates =
                                                DateFormat('yyyy-MM-dd')
                                                    .format(dateTime!);
                                            controller.date.text =
                                                DateFormat('dd MMM yyyy')
                                                    .format(dateTime);
                                          },
                                          icon: Icon(
                                            Icons.calendar_today_outlined,
                                            color: Colors.grey.shade700,
                                          )),
                                    ),
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Select Date";
                                      }
                                      return null;
                                    },
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  DropdownSearch<ItemData>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: false,
                                      showSearchBox: true,
                                      itemBuilder: (_, item, isSelected) =>
                                          Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 5),
                                        child: Text(
                                          "${item.itemName}(${item.itemCode})",
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ),
                                    dropdownBuilder: (_, item) {
                                      return item == null
                                          ? Text(
                                              "Item Name",
                                              style: TextStyle(fontSize: 14),
                                            )
                                          : controller.itemName.isEmpty
                                              ? Text(
                                                  "Item name",
                                                  style:
                                                      TextStyle(fontSize: 14),
                                                )
                                              : Text(
                                                  item.itemName,
                                                  style:
                                                      TextStyle(fontSize: 14),
                                                );
                                    },
                                    itemAsString: (item) =>
                                        "${item.itemName}(${item.itemCode})",
                                    items: controller.itemList,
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
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                          hintText: Strings.secondarycustomers,
                                          floatingLabelBehavior: FloatingLabelBehavior.never,
                                          hintStyle: TextStyle(fontSize: 13.0, fontFamily: "Poppins-Regular"),
                                          contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                    ),
                                    autoValidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    validator: (value) {
                                      if (value == null) {
                                        return "Select item";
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
                                    onChanged: (ItemData? value) {
                                      //  print(item);
                                      item = value!;
                                      controller.itemName = value.itemName;
                                      controller.itemCode = value.itemCode;
                                    },
                                    //    selectedItem: item,
                                  ),
                                  RadioGroup(),
                                  TextFormField(
                                      keyboardType: TextInputType.text,
                                      controller: controller.feedback,
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(60)),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade300),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(60)),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade300),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(60)),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade300),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(60)),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade300),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(80)),
                                          borderSide: BorderSide(
                                              color: Colors.grey.shade300),
                                        ),
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 16),
                                        fillColor: Colors.white,
                                        filled: true,
                                        hintText: "Feedback",
                                        hintStyle: TextStyle(
                                            fontSize: 13.0,
                                            fontFamily: "Poppins-Regular"),
                                      ),
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (value) {
                                        if (controller.itemfeedback.isEmpty) {
                                          if (value!.isEmpty) {
                                            return "Please enter feedback";
                                          }
                                          return null;
                                        }
                                        return null;
                                      }),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Align(
                                    alignment: Alignment.topRight,
                                    child: InkWell(
                                      onTap: () async {
                                        if (formKey.currentState!.validate()) {
                                          await controller.addItem();
                                        }
                                      },
                                      child: Container(
                                        width: 170,
                                        height: 37,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            color: Color(0xff554625)),
                                        child: Center(
                                          child: Text(
                                            "ADD MORE",
                                            style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                              fontSize: 15,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 115,
                                  ),
                                  Container(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Container(
                                          width: 160,
                                          height: 40,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                              border: Border.all(
                                                  color: Color(0xff554625),
                                                  width: 2),
                                              color: Colors.white),
                                          child: Center(
                                            child: Text(
                                              Strings.cancel,
                                              style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xff554625),
                                                fontSize: 15,
                                              ),
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            if (controller
                                                .itemfeedback.isNotEmpty) {
                                              controller.adddemofeedback();
                                            } else {
                                              showToast("Please add item");
                                            }
                                          },
                                          child: Container(
                                            width: 170,
                                            height: 40,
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
                                                  fontSize: 15,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                ]),
                          ),
                        );
                }),
          )),
    );
  }
}

class RadioGroup extends StatefulWidget {
  @override
  RadioGroupWidget createState() => RadioGroupWidget();
}

class RadioGroupWidget extends State {
  int id = 1;
  Radiovalue? value = Radiovalue.Approve;
  Widget build(BuildContext context) {
    return GetBuilder<ChefController>(
      initState: (_) {},
      builder: (controller) {
        return Container(
          width: MediaQuery.of(context).size.width,
          child: Row(
            children: <Widget>[
              Row(
                children: [
                  Radio<Radiovalue>(
                    splashRadius: 1,
                    value: Radiovalue.Approve,
                    groupValue: value,
                    onChanged: (val) {
                      setState(() {
                        value = val;
                        controller.radioButtonItem = 'Approved';
                        id = 1;
                      });
                    },
                  ),
                  Text(
                    'Approved',
                    style: new TextStyle(fontSize: 11.0),
                  ),
                ],
              ),
              Row(
                children: [
                  Radio<Radiovalue>(
                    value: Radiovalue.Notapproved,
                    groupValue: value,
                    onChanged: (val) {
                      value = val;
                      setState(() {
                        controller.radioButtonItem = 'Not Approved';
                        id = 2;
                      });
                    },
                  ),
                  Text(
                    'Not Approved',
                    style: new TextStyle(
                      fontSize: 11.0,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Row(
                  children: [
                    Radio<Radiovalue>(
                      value: Radiovalue.Noresponse,
                      groupValue: value,
                      onChanged: (val) {
                        value = val;
                        setState(() {
                          controller.radioButtonItem = 'Not Approved';
                          id = 3;
                        });
                      },
                    ),
                    Text(
                      'No Response',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: new TextStyle(
                        fontSize: 11.0,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
