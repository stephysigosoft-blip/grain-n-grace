import 'dart:convert';
import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/ExpenseReimbursementController.dart';
import '../../Controllers/HelperController.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Third Customer/widgets.dart';
import '../Widgets/CustomTextField.dart';
import '../Widgets/GradientButton.dart';

class NewExpenseReimbursment extends StatefulWidget {
  NewExpenseReimbursment({Key? key}) : super(key: key);

  @override
  State<NewExpenseReimbursment> createState() => _NewExpenseReimbursmentState();
}

class _NewExpenseReimbursmentState extends State<NewExpenseReimbursment> {
  Customer? customer;
  DateTime? selectedDate;
  String? selectedDropDownValue = "Add Bill";
  Key dropDownKey = UniqueKey();
  RxString selectedItem = "Add Bill".obs;
  RxnString selectedValue = RxnString(null); // using RxnString for GetX reactivity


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
                Strings.newexpensereimbursement,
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
            body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: GetBuilder<ExpenseReimbursementController>(
                  init: ExpenseReimbursementController(),
                  initState: (state) {
                    Get.put(ExpenseReimbursementController())
                        .getNameAndDesignation();
                  },
                  didChangeDependencies: (state) async {
                    await Get.put(ExpenseReimbursementController())
                        .getClaimTypes();
                    await Get.put(HelperContrller()).getRoutes().then(
                        (value) => state.controller?.routeList.addAll(value));
                    await Get.put(HelperContrller()).customerIdAndName("").then(
                        (value) =>
                            state.controller?.distributorList.addAll(value));
                    await Get.put(HelperContrller()).getModes().then(
                        (value) => state.controller?.modesList.addAll(value));
                  },
                  builder: (controller) {
                    return controller.isLoading.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: colorPrimary,
                            ),
                          )
                        : SingleChildScrollView(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Color(0xffD9D9D9),
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      readOnly: true,
                                      controller: controller.nameController,
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          enabledBorder: InputBorder.none,
                                          hintText: Strings.name,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Color(0xffD9D9D9),
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextField(
                                      readOnly: true,
                                      controller:
                                          controller.designationController,
                                      decoration: InputDecoration(
                                          enabledBorder: InputBorder.none,
                                          border: InputBorder.none,
                                          hintText: Strings.designation,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 15),
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: Color(0xffD9D9D9),
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      )),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: TextFormField(
                                      readOnly: true,
                                      onTap: () async {
                                        selectedDate = await showDatePicker(
                                            context: context,
                                            initialDate:
                                                selectedDate ?? DateTime.now(),
                                            firstDate: DateTime(1900),
                                            lastDate: DateTime(2100));
                                        if (selectedDate != null) {
                                          controller.dateController.text =
                                              DateFormat('yyyy-MM-dd')
                                                  .format(selectedDate!);
                                        }
                                      },
                                      controller: controller.dateController,
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          enabledBorder: InputBorder.none,
                                          hintText: Strings.date,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 15, left: 15, right: 15),
                                  child: SizedBox(
                                      height: 60,
                                      child: DropdownSearch<String>(
                                        popupProps: const PopupProps.menu(
                                          showSelectedItems: true,
                                          showSearchBox: true,
                                        ),
                                        items: controller.routeList,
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
                                                  hintText: Strings.route,
                                                  label: RichText(
                                                      text: TextSpan(text: Strings.route, style: TextStyle(color: Colors.black), children: [
                                                    // TextSpan(
                                                    //   text: ' *',
                                                    //   style: TextStyle(color: Colors.red),
                                                    // )
                                                  ])),
                                                  // floatingLabelBehavior: FloatingLabelBehavior.never,
                                                  hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                        ),
                                        autoValidateMode:
                                            AutovalidateMode.onUserInteraction,
                                        dropdownButtonProps:
                                            DropdownButtonProps(
                                          icon: Image.asset(
                                            'lib/Assets/Images/upanddownarrow.png',
                                            height: 14,
                                            width: 14,
                                            color: Colors.grey.shade900,
                                          ),
                                        ),
                                        validator: (value) {
                                          if (value == null) {
                                            return 'Route must not be empty';
                                          }
                                        },
                                        onChanged: (value) {
                                          controller.route = value!;
                                        },
                                        selectedItem: controller.route.isEmpty
                                            ? null
                                            : controller.route,
                                      )),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 15, left: 15, right: 15),
                                  child: SizedBox(
                                    height: 60,
                                    child: DropdownSearch<Customer>(
                                      popupProps: PopupProps.menu(
                                        showSelectedItems: false,
                                        showSearchBox: true,
                                      ),
                                      itemAsString: (Customer customer) =>
                                          customer.customerName,
                                      items: controller.distributorList,
                                      dropdownDecoratorProps:
                                          DropDownDecoratorProps(
                                        dropdownSearchDecoration:
                                            InputDecoration(
                                          fillColor: Colors.white,
                                          filled: true,
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 15, vertical: 15),
                                          hintStyle: TextStyle(
                                              color: Colors.black,
                                              fontSize: 14.0,
                                              fontFamily: "Poppins-Regular"),
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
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
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          label: RichText(
                                              text: TextSpan(
                                                  text:
                                                      Strings.distributor_name,
                                                  style: TextStyle(
                                                      color: Colors.black),
                                                  children: [
                                                // TextSpan(
                                                //   text: ' *',
                                                //   style: TextStyle(color: Colors.red),
                                                // )
                                              ])),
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
                                      validator: (value) {
                                        if (value == null) {
                                          return 'Distributor name must not be empty';
                                        }
                                      },
                                      onChanged: (Customer? value) {
                                        controller.distributor_code =
                                            value!.customerId;
                                        customer = value;
                                        controller.customers = value;
                                        controller.distributor_name =
                                            value.customerName;
                                        print(controller.distributor_name);
                                      },
                                      selectedItem: controller.customers.isNull
                                          ? null
                                          : controller.customers,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 15, left: 15, right: 15),
                                  child: Container(
                                    height: 60,
                                    child: DropdownSearch<Modes>(
                                      popupProps: PopupProps.menu(
                                        showSelectedItems: false,
                                        showSearchBox: true,
                                      ),
                                      itemAsString: (Modes modes) => modes.name,
                                      items: controller.modesList,
                                      dropdownDecoratorProps:
                                          DropDownDecoratorProps(
                                        dropdownSearchDecoration:
                                            InputDecoration(
                                          fillColor: Colors.white,
                                          filled: true,
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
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
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 15, vertical: 15),
                                          hintStyle: TextStyle(
                                              color: Colors.black,
                                              fontSize: 14.0,
                                              fontFamily: "Poppins-Regular"),
                                          label: RichText(
                                              text: TextSpan(
                                                  text: Strings.mode,
                                                  style: TextStyle(
                                                      color: Colors.black),
                                                  children: [
                                                // TextSpan(
                                                //   text: ' *',
                                                //   style: TextStyle(color: Colors.red),
                                                // )
                                              ])),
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
                                      validator: (value) {
                                        if (value == null ||
                                            value.name.isEmpty) {
                                          return 'Mode must not be empty';
                                        }
                                      },
                                      onChanged: (Modes? value) {
                                        controller.mode = value!.name;
                                        controller.modes = value;
                                        controller.fareController.text =
                                            value.fare.toString();
                                        print(controller.distributor_name);
                                      },
                                      selectedItem: controller.modes,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                  controller:
                                      controller.fromPlacenameController,
                                  label: Strings.fromPlaceName,
                                  isRequired: false,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'From place must not be empty';
                                    }
                                  },
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                    controller:
                                        controller.toPlacenameController,
                                    label: Strings.toPlaceName,
                                    isRequired: false,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'To place must not be empty';
                                      }
                                    }),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                    controller: controller.kilometerController,
                                    label: Strings.kilometer,
                                    isRequired: false,
                                    textInputType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Kilometer must not be empty';
                                      }
                                    }),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                  controller: controller.fareController,
                                  label: Strings.fare,
                                  isRequired: false,
                                  fillColor: Colors.grey.shade400,
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: controller.dropdownItems.length,
                                  itemBuilder: (context, index) {
                                    var image =
                                        (controller.attachmentslist.length >
                                                index)
                                            ? controller.attachmentslist[index]
                                            : null;
                                    double Value = 0.00;
                                    return Column(
                                      children: [
                                        CustomTextField(
                                            textInputType: TextInputType.number,
                                            label:
                                                controller.dropdownItems[index],
                                            isRequired: false,
                                            onChanged: (value) {
                                              if (value != null &&
                                                  value.isNotEmpty) {
                                                Value = double.parse(value!);
                                                if (index >= 0 &&
                                                    index <
                                                        controller
                                                            .attachmentslist
                                                            .length) {
                                                  String? imagePath = controller
                                                      .attachmentslist[index]
                                                      ?.path;
                                                  File imageFile =
                                                      File(imagePath!);
                                                  List<int> imageBytes =
                                                      imageFile
                                                          .readAsBytesSync();
                                                 controller.base64Image =
                                                      base64Encode(imageBytes);
                                                }
                                                controller.addOrUpdateExpense(
                                                    expenseType: controller
                                                        .dropdownItems[index]
                                                        .toString(),
                                                    amount: Value ?? 0.00,
                                                    expenseDate: controller
                                                        .dateController.text,
                                                    fileType: "jpg",
                                                    description: "Expense",
                                                    from: controller
                                                        .fromPlacenameController
                                                        .text,
                                                    kilometer: controller
                                                        .kilometerController
                                                        .text,
                                                    isVehicle: "1",
                                                    to: controller
                                                        .toPlacenameController
                                                        .text,
                                                    expenseMode: "Cash",
                                                    customFare: 0.00,
                                                    farePerKilometer: 0.00,
                                                    image:controller.base64Image);
                                                print(
                                                    controller.expensesToSend);
                                              }
                                            }),
                                        InkWell(
                                          onTap: () {
                                            showDialouge(context, index);
                                            controller.addOrUpdateExpense(
                                                expenseType: controller
                                                    .dropdownItems[index]
                                                    .toString(),
                                                amount: Value ?? 0.00,
                                                expenseDate: controller
                                                    .dateController.text,
                                                fileType: "jpg",
                                                description: "Expense",
                                                from: controller
                                                    .fromPlacenameController
                                                    .text,
                                                kilometer: controller
                                                    .kilometerController
                                                    .text,
                                                isVehicle: "1",
                                                to: controller
                                                    .toPlacenameController
                                                    .text,
                                                expenseMode: "Cash",
                                                customFare: 0.00,
                                                farePerKilometer: 0.00,
                                                image:controller.base64Image);
                                            print(
                                                controller.expensesToSend);
                                            print("Base 64 length ${controller.base64Image.length}");
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 15, vertical: 10),
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(10)),
                                              border: Border.all(
                                                  color: colorPrimaryDark
                                                      .withOpacity(0.2)),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                image != null
                                                    ? Image.file(
                                                        controller
                                                                .attachmentslist[
                                                            index]!,
                                                        height: 100,
                                                        width: 100,
                                                        fit: BoxFit.fill,
                                                      )
                                                    : Image.asset(
                                                        "lib/Assets/Images/addPhoto.png",
                                                        height: 100,
                                                        width: 100,
                                                        fit: BoxFit.fill,
                                                      ),
                                                SizedBox(width: 10),
                                                Expanded(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Text(
                                                        (controller.attachmentslist
                                                                    .length >
                                                                index)
                                                            ? controller
                                                                .attachmentslist[
                                                                    index]
                                                                .toString()
                                                            : Strings
                                                                .attachbillifany,
                                                        style: TextStyle(
                                                          color:
                                                              colorPrimaryDark,
                                                          fontSize: 15,
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontWeight:
                                                              FontWeight.normal,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                Obx(() => DropDownWidgetWithStringValue(
                                  key: dropDownKey,
                                  hintText: Strings.addBill,
                                  labelText: Strings.addBill,
                                  icon: Image.asset(
                                    'lib/Assets/Images/upanddownarrow.png',
                                    height: 14,
                                    width: 14,
                                    color: Colors.grey.shade900,
                                  ),
                                  selectedItem: selectedValue.value,
                                  itemAsString: (value) => value,
                                  items: controller.expenseTypeList,
                                  onChanged: (value) {
                                    if (value != null) {
                                      controller.dropdownItems.add(value);
                                      controller.expenseTypeList.remove(value);
                                      selectedValue.value = null;
                                      value=null;
                                      dropDownKey = UniqueKey();
                                      controller.update();
                                    }
                                  },
                                )),
                                Container(
                                  width: double.infinity,
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 10),
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                    border: Border.all(
                                        color:
                                            colorPrimaryDark.withOpacity(0.2)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "lib/Assets/Images/addPhoto.png",
                                        height: 100,
                                        width: 100,
                                        fit: BoxFit.fill,
                                      ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              Strings.attachbillifany,
                                              style: TextStyle(
                                                color: colorPrimaryDark,
                                                fontSize: 15,
                                                fontFamily: 'Poppins-Regular',
                                                fontWeight: FontWeight.normal,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SizedBox(
                                  height: 35,
                                ),
                                Container(
                                  margin: const EdgeInsets.all(15),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          height: 40,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                              color: colorPrimary,
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              border: Border.all(
                                                  color: colorPrimary)),
                                          child: TextButton(
                                              child: const Text(Strings.cancel,
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      color: colorPrimary,
                                                      fontFamily:
                                                          'Poppins-Regular',
                                                      fontWeight:
                                                          FontWeight.normal)),
                                              style: ButtonStyle(
                                                  backgroundColor:
                                                      MaterialStateProperty.all<Color>(
                                                          Colors.white),
                                                  // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                                  foregroundColor:
                                                      MaterialStateProperty.all<
                                                          Color>(colorPrimary),
                                                  fixedSize:
                                                      MaterialStateProperty.all(
                                                          const Size(200, 40)),
                                                  shape: MaterialStateProperty
                                                      .all<RoundedRectangleBorder>(
                                                          RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            50.0),
                                                    // side: BorderSide(color: colorPrimary),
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
                                              onPressed: () {
                                                controller.CreateExpense();
                                              },
                                              height: 40,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              child: const Text(Strings.submit,
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 14,
                                                      fontFamily:
                                                          'Poppins-Regular',
                                                      fontWeight:
                                                          FontWeight.normal))))
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 30,
                                )
                              ],
                            ),
                          );
                  }),
            )));
  }

  //show popup dialog
  void showDialouge(BuildContext context, int index) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return GetBuilder<ExpenseReimbursementController>(
              builder: (controller) => AlertDialog(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    title: Text('Please choose media to select',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Poppins-Regular',
                            fontWeight: FontWeight.bold)),
                    content: Container(
                      height: MediaQuery.of(context).size.height / 6,
                      child: Column(
                        children: [
                          ElevatedButton(
                            //if user click this button, user can upload image from gallery
                            onPressed: () {
                              Navigator.pop(context);
                              controller.getImage(ImageSource.gallery, index);
                            },
                            child: Row(
                              children: [
                                Icon(Icons.image),
                                Text('  From Gallery',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: 'Poppins-Regular',
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            //if user click this button. user can upload image from camera
                            onPressed: () {
                              Navigator.pop(context);
                              controller.getImage(ImageSource.camera, index);
                              print(index);
                            },
                            child: Row(
                              children: [
                                Icon(Icons.camera),
                                Text('  From Camera',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: 'Poppins-Regular',
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ));
        });
  }
}
