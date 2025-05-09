import 'dart:convert';
import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Controllers/ExpenseController.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Screens/ExpenseReimbursement/widgets.dart';
import 'package:grain_n_grace/Screens/Notifications/NotificationsListing.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/ExpenseReimbursementController.dart';
import '../../Controllers/HelperController.dart';
import '../../Resource/colors.dart';
import '../Widgets/CustomTextField.dart';
import '../Widgets/GradientButton.dart';

class EditExpenseReimbursment extends StatefulWidget {
  var expenseId;

  EditExpenseReimbursment({Key? key,this.expenseId}) : super(key: key,);

  @override
  State<EditExpenseReimbursment> createState() =>
      _EditExpenseReimbursmentState();
}

class _EditExpenseReimbursmentState extends State<EditExpenseReimbursment> {
  Customer? customer;

  DateTime? selectedDate;

  List<int> numberList = [1, 2, 34, 5];

  @override
  Widget build(BuildContext context) {
    return Sizer(
        builder: (context, orientation, deviceType) =>
            Scaffold(
                appBar: AppBarWidget(
                  title: "Edit Expense Reimbursement",
                  onTap1: () {
                    Get.to(NotificationsListing());
                  },
                ),
                body: Container(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  height: MediaQuery
                      .of(context)
                      .size
                      .height,
                  child: GetBuilder<ExpenseReimbursementController>(
                      init: ExpenseReimbursementController(),
                      initState: (_) {},
                      didChangeDependencies: (state) async {
                        state.controller?.isLoading2=true;
                       await  Get.put(ExpenseReimbursementController()).getClaimTypes();
                        await Get.put(HelperContrller()).getRoutes().then(
                                (value) =>
                                state.controller?.routeList.addAll(value));
                        await Get.put(HelperContrller())
                            .customerIdAndName("")
                            .then(
                                (value) =>
                                state.controller?.distributorList.addAll(
                                    value));
                        await Get.put(HelperContrller()).getModes().then(
                                (value) =>
                                state.controller?.modesList.addAll(value));
                       await  state.controller?.fetchExpenseEditData(widget.expenseId.toString());
                      },
                      builder: (controller) {
                        return controller.isLoading2==true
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
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width,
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
                                    controller:controller.nameController,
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
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width,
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
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width,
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
                                            DateFormat('dd MMM yyyy')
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
                                    height: 50,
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
                                            hintText: Strings.route,
                                            label: RichText(
                                                text: TextSpan(
                                                    text: Strings.route,
                                                    style: TextStyle(
                                                        color: Colors.black),
                                                    children: [
                                                      // TextSpan( `x
                                                      //   text: ' *',
                                                      //   style: TextStyle(color: Colors.red),
                                                      // )
                                                    ])),
                                            // floatingLabelBehavior: FloatingLabelBehavior.never,
                                            hintStyle: TextStyle(
                                                color: Colors.black,
                                                fontSize: 14.0,
                                                fontFamily: "Poppins-Regular"),
                                            contentPadding: EdgeInsets
                                                .symmetric(
                                                horizontal: 15, vertical: 15)),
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
                                  height: 50,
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
                                      dropdownSearchDecoration: InputDecoration(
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
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                            const BorderRadius.all(
                                                Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                            const BorderRadius.all(
                                                Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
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
                                      controller.distributor_code =
                                          value!.customerId;
                                      customer = value;
                                      controller.customers = value;
                                      controller.distributor_name =
                                          value.customerName;
                                      print(controller.distributor_name);
                                    },
                                    selectedItem:controller.customers,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 15, left: 15, right: 15),
                                child: SizedBox(
                                  height: 50,
                                  child: DropdownSearch<Modes>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: false,
                                      showSearchBox: true,
                                    ),
                                    itemAsString: (Modes modes) => modes.name,
                                    items: controller.modesList,
                                    dropdownDecoratorProps:
                                    DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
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
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                            const BorderRadius.all(
                                                Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                            const BorderRadius.all(
                                                Radius.circular(80)),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade300)),
                                        hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                          contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                                        label: Text(
                                          Strings.mode,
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
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              CustomTextField(
                                controller: controller.toPlacenameController,
                                label: Strings.toPlaceName,
                                isRequired: false,
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              CustomTextField(
                                controller: controller.kilometerController,
                                label: Strings.kilometer,
                                isRequired: false,
                                textInputType: TextInputType.number,
                              ),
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
                                      initialValue: controller.textFieldValues.isNotEmpty
                                          ? controller.textFieldValues[index]
                                          : '',
                                      onChanged: (value) {
                                        if (value != null &&
                                            value.isNotEmpty) {
                                         controller.textFieldValues[index] = value;
                                          Value = double.parse(value);
                                          if (index >= 0 &&
                                              index <
                                                  controller
                                                      .attachmentslist
                                                      .length) {
                                            String? imagePath = controller
                                                .attachmentslist[index]
                                                ?.path;
                                            File imageFile =
                                            File(imagePath ?? "");
                                            List<int> imageBytes =
                                            imageFile
                                                .readAsBytesSync();
                                           controller.base64Image =
                                                base64Encode(imageBytes);
                                          }
                                         controller.editExpenseToSend(
                                             expenseType: controller
                                                 .dropdownItems[index]
                                                 .toString(),
                                             defaultAccount: "Food Allowance - GNG",
                                             amount: Value ?? 0.00,
                                             image: controller.base64Image
                                                 .toString() ??"");
                                          print(
                                              controller.expensesToSend);
                                        }
                                      }),
                                  InkWell(
                                    onTap: () {
                                      showDialouge(context, index);
                                      controller.editExpenseToSend(
                                          expenseType: controller
                                              .dropdownItems[index]
                                              .toString(),
                                          defaultAccount: "Food Allowance - GNG",
                                          amount: Value ?? 0.00,
                                          image:controller.base64Image
                                              .toString() ??"");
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
                              DropDownWidgetWithStringValue(
                                hintText: Strings.addBill,
                                labelText: Strings.addBill,
                                icon:Image.asset(
                                  'lib/Assets/Images/upanddownarrow.png',
                                  height: 14,
                                  width: 14,
                                  color: Colors.grey.shade900,
                                ),
                                itemAsString: (value) {
                                  return value;
                                },
                                items: controller.expenseTypeList,
                                onChanged: (value) {
                                  setState(() {
                                    controller.valueController.clear();
                                    controller.dropdownItems.add(value!);
                                    controller.expenseTypeList.remove(value);
                                    controller.textFieldValues.add('');
                                  });
                                },
                                selectedItem:null,
                              ),
                              Container(
                                width: double.infinity,
                                margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(Radius.circular(10)),
                                  border: Border.all(color: colorPrimaryDark.withOpacity(0.2)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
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
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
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
                                                MaterialStateProperty.all<
                                                    Color>(
                                                    Colors.white),
                                                // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                                foregroundColor:
                                                MaterialStateProperty.all<
                                                    Color>(colorPrimary),
                                                fixedSize:
                                                MaterialStateProperty.all(
                                                    const Size(200, 40)),
                                                shape: MaterialStateProperty
                                                    .all<
                                                    RoundedRectangleBorder>(
                                                    RoundedRectangleBorder(
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                          50.0),
                                                      // side: BorderSide(color: colorPrimary),
                                                    ))),
                                            onPressed: () =>
                                        Get.back())
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    Expanded(
                                        child: GradientButton(
                                            onPressed: () {
                                              controller.sendExpenseEditToBackend(controller.expensesToSend);
                                              controller.expenses.clear();
                                              controller.attachmentslist.clear();
                                              setState(() {

                                              });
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
}




