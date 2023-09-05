import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:grain_n_grace/Utils/Utils.dart';

import 'package:sizer/sizer.dart';
import '../../Controllers/ChefController.dart';
import '../../Controllers/HelperController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class NewProductDemo extends StatelessWidget {
  NewProductDemo({Key? key}) : super(key: key);

  Customer? customer;
  Customer? secondaryCustomer;
  ItemData? item;
  final formKey = GlobalKey<FormState>();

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
                  Strings.NewProductDemo,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'Poppins-Regular',
                      fontWeight: FontWeight.bold),
                ),
                actions: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => NotificationsListing(),
                      ));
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
              resizeToAvoidBottomInset: false,
              body: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: GetBuilder<ChefController>(
                    init: ChefController(),
                    initState: (_) {},
                    didChangeDependencies: (state) async {
                      await Get.put(HelperContrller()).getChefName().then(
                          (value) => state.controller?.chefs.addAll(value));
                      var controller = Get.put(HelperContrller());
                      controller.customerIdAndName().then((value) =>
                          state.controller?.customerList.addAll(value));
                      controller.secondaryCustomerIdAndName().then((value) =>
                          state.controller?.secondaryCustomerList
                              .addAll(value));
                      controller.itemNameAndCode().then(
                          (value) => state.controller?.itemList.addAll(value));
                    },
                    builder: (controller) {
                      return Container(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownSearch<String>(
                                popupProps: PopupProps.menu(
                                  showSelectedItems: true,
                                  showSearchBox: true,
                                ),
                                itemAsString: (item) => item,
                                items: controller.chefs,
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
                                      hintText: Strings.customerNamep,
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
                            ),
                            SizedBox(height: 10),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownSearch<Customer>(
                                popupProps: const PopupProps.menu(
                                  showSearchBox: true,
                                ),
                                itemAsString: (Customer item) =>
                                    item.customerName,
                                items: controller.customerList,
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
                                      hintText: Strings.customerNamep,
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
                            ),
                            SizedBox(height: 10),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: DropdownSearch<Customer>(
                                popupProps: const PopupProps.menu(
                                  showSearchBox: true,
                                ),
                                itemAsString: (Customer item) =>
                                    item.customerName,
                                items: controller.secondaryCustomerList,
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
                                      hintText: Strings.customerNamesec,
                                      floatingLabelBehavior: FloatingLabelBehavior.never,
                                      hintStyle: TextStyle(color: colorPrimary, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                ),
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
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: TextFormField(
                                onTap: () async {
                                  controller.date.text =
                                      await controller.selectMonths(context);
                                },
                                controller: controller.date,
                                readOnly: true,
                                decoration: InputDecoration(
                                  fillColor: Colors.grey.shade400,
                                  filled: true,
                                  border: InputBorder.none,
                                  hintText: Strings.demonstratedate,
                                  hintStyle: TextStyle(
                                    color: colorPrimary,
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 14,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(75),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(75),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                      )),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(75),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(75),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                      )),
                                ),
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Please Select Demonstrated Date";
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 190,
                                  height: 45,
                                  margin: EdgeInsets.only(left: 15, right: 15),
                                  padding: EdgeInsets.only(
                                    left: 15,
                                    right: 0,
                                  ),
                                  // margin: EdgeInsets.only(bottom:
                                  // 10),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(80)),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  child: DropdownSearch<ItemData>(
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
                                              "Items",
                                              style: TextStyle(fontSize: 14),
                                            )
                                          : Text(
                                              item.itemName,
                                              style: TextStyle(fontSize: 14),
                                            );
                                    },
                                    itemAsString: (item) =>
                                        "${item.itemName}(${item.itemCode})",
                                    items: controller.itemList,
                                    dropdownDecoratorProps:
                                        DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "Items",
                                        floatingLabelBehavior:
                                            FloatingLabelBehavior.never,
                                        hintStyle: const TextStyle(
                                            color: colorPrimary,
                                            fontSize: 16.0,
                                            fontFamily: "Poppins-Regular"),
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
                                    onChanged: (ItemData? value) {
                                      print(item);
                                      item = value!;
                                      controller.itemName = value.itemName;
                                      controller.itemCode = value.itemCode;
                                    },
                                    selectedItem: item,
                                  ),
                                ),
                                Expanded(
                                  child: controller.selectedImage == null
                                      ? InkWell(
                                          onTap: () {
                                            controller.showDialouge(context);
                                          },
                                          child: Container(
                                            margin: EdgeInsets.only(
                                                right: 15, top: 0),
                                            width: 80,
                                            height: 100,
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                border: Border.all(
                                                    color: Colors.grey.shade400,
                                                    width: 1)),
                                            child: Row(
                                              children: [
                                                Container(
                                                  margin:
                                                      EdgeInsets.only(left: 5),
                                                  child: Image(
                                                    image: AssetImage(
                                                        "lib/Assets/Images/addPhoto.png"),
                                                    width: 80,
                                                    height: 80,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 20,
                                                ),
                                                Text(
                                                  "Photo",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      fontSize: 13,
                                                      color: colorPrimary,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                )
                                              ],
                                            ),
                                          ),
                                        )
                                      : Stack(
                                          fit: StackFit.passthrough,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 15),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                child: Image.file(
                                                  controller.selectedImage!,
                                                  fit: BoxFit.fill,
                                                  width: 50,
                                                  height: 100,
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: -6,
                                              right: 5,
                                              child: IconButton(
                                                  onPressed: () {
                                                    controller.selectedImage =
                                                        null;
                                                    controller.update();
                                                  },
                                                  iconSize: 35,
                                                  style: IconButton.styleFrom(
                                                      visualDensity:
                                                          VisualDensity()),
                                                  icon: Icon(
                                                    Icons.delete_forever,
                                                    color: colorPrimary,
                                                    fill: 1,
                                                  )),
                                            )
                                          ],
                                        ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            InkWell(
                              onTap: () async {
                                if (formKey.currentState!.validate()) {
                                  await controller.addItems();
                                }
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 15),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Container(
                                      width: 160,
                                      height: 37,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          color: Color(0xff554625)),
                                      child: Center(
                                        child: Text(
                                          'ADD NEW ITEM',
                                          style: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                            fontSize: 15,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 180,
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 15),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 170,
                                    height: 40,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        border: Border.all(
                                            color: Color(0xff554625), width: 2),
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
                                    onTap: () async {
                                      if (controller.demoitems.isNotEmpty) {
                                        await controller.Addnewproductdemo();
                                      } else {
                                        formKey.currentState!.validate();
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
                              height: 30,
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ));
  }
}
