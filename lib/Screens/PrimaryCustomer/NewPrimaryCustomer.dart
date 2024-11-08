// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, sort_child_properties_last

import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Model/TerritoryModel.dart';
import 'package:grain_n_grace/Screens/Widgets/GradientButton.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/PrimaryCustomerController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class NewPrimaryCustomer extends StatefulWidget {
  const NewPrimaryCustomer({Key? key}) : super(key: key);

  @override
  State<NewPrimaryCustomer> createState() => _NewPrimaryCustomerState();
}

class _NewPrimaryCustomerState extends State<NewPrimaryCustomer> {
  String? selectedCountryCode;
  final formKey = GlobalKey<FormState>();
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
              Strings.newPrimaryCustomer,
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
          body: GetBuilder<PrimaryCustomerController>(
              init: PrimaryCustomerController(null),
              initState: (_) {},
              builder: (controller) {
                return controller.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: colorPrimary,
                        ),
                      )
                    : SingleChildScrollView(
                        child: Container(
                            color: bgGray,
                            child: Form(
                              key: formKey,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomTextField(
                                      controller: controller.nameController,
                                      label: Strings.fullName,
                                      isRequired: true,
                                    ),
                                    CustomTextField(
                                      controller:
                                          controller.companyNameController,
                                      label: Strings.company,
                                      fillColor: textfieldGrey,
                                      readOnly: true,
                                    ),
                                    Padding(
                                     padding: const EdgeInsets.only(
                                          left: 15, right: 15, top: 10),
                                      child:  DropdownSearch<String>(
                                            popupProps: const PopupProps.menu(
                                              showSelectedItems: true,
                                              showSearchBox: true,
                                            ),
                                            items: controller.customerGroupData,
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
                                                      hintText: Strings.customerGroup,
                                                      label: RichText(
                                                          text: TextSpan(text: Strings.customerGroup, style: TextStyle(color: Colors.black), children: [
                                                        TextSpan(
                                                          text: ' *',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.red),
                                                        )
                                                      ])),
                                                      // floatingLabelBehavior: FloatingLabelBehavior.never,
                                                      hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                            ),
                                            autoValidateMode: AutovalidateMode
                                                .onUserInteraction,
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
                                              controller.customer_group =
                                                  value!;
                                            },
                                            selectedItem: controller
                                                    .customer_group.isEmpty
                                                ? null
                                                : controller.customer_group,
                                          ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15, right: 15, top: 10),
                                      child: DropdownSearch<String>(
                                            popupProps: const PopupProps.menu(
                                              showSelectedItems: true,
                                              showSearchBox: true,
                                            ),
                                            items: controller.territoryData,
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
                                                      hintText: Strings.territory,
                                                      label: RichText(
                                                          text: TextSpan(text: Strings.territory, style: TextStyle(color: Colors.black), children: [
                                                        TextSpan(
                                                          text: ' *',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.red),
                                                        )
                                                      ])),
                                                      // floatingLabelBehavior: FloatingLabelBehavior.never,
                                                      hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                            ),
                                            autoValidateMode: AutovalidateMode
                                                .onUserInteraction,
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
                                              controller.territory = value!;
                                            },
                                            selectedItem:
                                                controller.territory.isEmpty
                                                    ? null
                                                    : controller.territory,
                                          ),
                                    ),
                                    CustomTextField(
                                      controller: controller.taxIdController,
                                      label: Strings.taxID,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15, right: 15, top: 10),
                                      child:  DropdownSearch<String>(
                                            popupProps: const PopupProps.menu(
                                              showSelectedItems: true,
                                              showSearchBox: true,
                                            ),
                                            items: controller.gstCategoryData,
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
                                                      hintText: Strings.GSTcategory,
                                                      label: RichText(
                                                          text: TextSpan(text: Strings.GSTcategory, style: TextStyle(color: Colors.black), children: [
                                                        TextSpan(
                                                          text: ' *',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.red),
                                                        )
                                                      ])),
                                                      // floatingLabelBehavior: FloatingLabelBehavior.never,
                                                      hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                            ),
                                            autoValidateMode: AutovalidateMode
                                                .onUserInteraction,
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
                                              controller.gstCategoryController =
                                                  value!;
                                            },
                                            selectedItem: controller
                                                    .gstCategoryController
                                                    .isEmpty
                                                ? null
                                                : controller
                                                    .gstCategoryController,
                                          ),
                                    ),
                                    // CustomTextField(
                                    //   controller:
                                    //       controller.gstCategoryController,
                                    //   label: Strings.GSTcategory,
                                    //   isRequired: true,
                                    // ),
                                    // SizedBox(height: 10),
                                    // CustomTextField(
                                    //   controller: controller.gstin,
                                    //   label: Strings.partygstin,
                                    //   isRequired: false,
                                    //   length: 15,
                                    // ),
                                    CustomTextField(
                                      controller: controller.addressController1,
                                      label: Strings.addressline1,
                                      isRequired: true,
                                    ),
                                    CustomTextField(
                                      controller: controller.addressController2,
                                      label: Strings.addressline2,
                                      isRequired: true,
                                    ),
                                    CustomTextField(
                                      controller: controller.city,
                                      label: Strings.city,
                                      isRequired: true,
                                    ),
                                    Padding(
 padding: const EdgeInsets.only(
                                          left: 15, right: 15, top: 10),
                                      child:  DropdownSearch<String>(
                                            popupProps: const PopupProps.menu(
                                              showSelectedItems: true,
                                              showSearchBox: true,
                                            ),
                                            items: controller.stateData,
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
                                                      hintText: Strings.stateorprovince,
                                                      label: RichText(
                                                          text: TextSpan(text: Strings.stateorprovince, style: TextStyle(color: Colors.black), children: [
                                                        TextSpan(
                                                          text: ' *',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.red),
                                                        )
                                                      ])),
                                                      // floatingLabelBehavior: FloatingLabelBehavior.never,
                                                      hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                                      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                                            ),
                                            autoValidateMode: AutovalidateMode
                                                .onUserInteraction,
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
                                              controller.state = value!;
                                            },
                                            selectedItem:
                                                controller.state.isEmpty
                                                    ? null
                                                    : controller.state,
                                          ),
                                    ),
                                    Container(
                                      margin:
                                          const EdgeInsets.only(
                                          left: 15, right: 15, top: 10),
                                      height: 50,
                                      padding: EdgeInsets.all(10),
                                      alignment: Alignment.centerLeft,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: Border.all(
                                            color: colorPrimaryDark
                                                .withOpacity(0.2),
                                          ),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(20.0))),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                            isExpanded: false,
                                            icon: Image.asset(
                                                'lib/Assets/Images/upanddownarrow.png',
                                                height: 13.0,
                                                // width: 13.0,
                                                color: Colors.grey.shade600
                                                // color: Colors.white
                                                ),
                                            iconSize: 24,
                                            value: selectedCountryCode,
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 14.0,
                                                fontFamily: "Poppins-Regular"),
                                            hint: Text(
                                              '+91 ',
                                              style: TextStyle(
                                                  color: Colors.black),
                                            ),
                                            items: ['+91 '].map((String value) {
                                              return DropdownMenuItem<String>(
                                                value: value,
                                                child: Text(value),
                                              );
                                            }).toList(),
                                            onChanged: (String? newValue) {
                                              setState(() {
                                                selectedCountryCode = newValue!;
                                              });
                                            },
                                          )),
                                          Container(
                                              height: double.infinity,
                                              child: VerticalDivider(
                                                  color: Colors.grey.shade600)),
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 0),
                                              child: TextField(
                                                controller:
                                                    controller.mobileController,
                                                style: TextStyle(
                                                    color: Colors.black),
                                                cursorColor: Colors.black,
                                                // maxLength: 10,
                                                inputFormatters: <TextInputFormatter>[
                                                  LengthLimitingTextInputFormatter(
                                                      10),
                                                  FilteringTextInputFormatter
                                                      .digitsOnly
                                                ],
                                                decoration: InputDecoration(
                                                  contentPadding:
                                                      const EdgeInsets.only(
                                                          bottom: 17),
                                                  // hintText: Strings.mobile,
                                                  fillColor: Colors.transparent,
                                                  floatingLabelBehavior:
                                                      FloatingLabelBehavior
                                                          .never,
                                                  label: getRequiredLabel(
                                                      Strings.mobile),
                                                  // alignLabelWithHint: true,
                                                  filled: true,
                                                  labelStyle: TextStyle(
                                                      fontSize: 0,
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontFamily:
                                                          'Poppins-Regular'),
                                                  enabledBorder:
                                                      InputBorder.none,
                                                  border: InputBorder.none,
                                                  // counterText: "",
                                                  // enabledBorder: OutlineInputBorder(
                                                  //   borderRadius:
                                                  //   BorderRadius.all(Radius.circular(20.0)),
                                                  //   borderSide: BorderSide(
                                                  //       width: 1.0, color: Colors.grey.shade300),
                                                  // ),
                                                  // border: OutlineInputBorder.n,
                                                  // focusedBorder: OutlineInputBorder(
                                                  //     borderRadius: BorderRadius.circular(20.0),
                                                  //     borderSide: BorderSide(
                                                  //         width: 1.0,
                                                  //         color: Colors.grey.shade300)),

                                                  //fillColor: Colors.green
                                                ),
                                                keyboardType:
                                                    TextInputType.number,
                                                textInputAction:
                                                    TextInputAction.next,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    CustomTextField(
                                      controller: controller.emailIdController,
                                      label: Strings.emailID,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15, right: 15, top: 10),
                                      child: DropdownSearch<String>(
                                        popupProps: const PopupProps.menu(
                                          showSelectedItems: true,
                                          showSearchBox: true,
                                        ),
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
                                                          Radius.circular(30)),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade300)),
                                                  errorBorder: OutlineInputBorder(
                                                      borderRadius: const BorderRadius.all(
                                                          Radius.circular(30)),
                                                      borderSide: BorderSide(
                                                          color: Colors.grey.shade300)),
                                                  focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                  enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                  label: RichText(text: TextSpan(text: Strings.deliveryAddress, style: TextStyle(color: Colors.black), children: [])),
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
                                        onChanged: (value) {
                                          controller.route = value!;
                                        },
                                        selectedItem: controller.route.isEmpty
                                            ? null
                                            : controller.route,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15, right: 15, top: 10),
                                      child: DropdownSearch<String>(
                                        popupProps: const PopupProps.menu(
                                          showSelectedItems: true,
                                          showSearchBox: true,
                                        ),
                                        items: controller.routeData,
                                        dropdownDecoratorProps:
                                            DropDownDecoratorProps(
                                          dropdownSearchDecoration:
                                              InputDecoration(
                                                  fillColor: Colors.white,
                                                  filled: true,
                                                  border: OutlineInputBorder(
                                                      borderRadius: const BorderRadius.all(
                                                          Radius.circular(30)),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade300)),
                                                  focusedBorder: OutlineInputBorder(
                                                      borderRadius: const BorderRadius.all(
                                                          Radius.circular(30)),
                                                      borderSide: BorderSide(
                                                          color: Colors
                                                              .grey.shade300)),
                                                  errorBorder: OutlineInputBorder(
                                                      borderRadius: const BorderRadius.all(
                                                          Radius.circular(30)),
                                                      borderSide: BorderSide(
                                                          color: Colors.grey.shade300)),
                                                  focusedErrorBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                  enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                                  hintText: Strings.route,
                                                  label: RichText(
                                                      text: TextSpan(text: Strings.route, style: TextStyle(color: Colors.black), children: [
                                                    TextSpan(
                                                      text: ' *',
                                                      style: TextStyle(
                                                          color: Colors.red),
                                                    )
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
                                        onChanged: (value) {
                                          controller.route = value!;
                                        },
                                        selectedItem: controller.route.isEmpty
                                            ? null
                                            : controller.route,
                                      ),
                                    ),

                                    InkWell(
                                        onTap: () {
                                          showDialouge(context);
                                        },
                                        child: Container(
                                          width: double.infinity,
                                          margin: EdgeInsets.only(
                                              top: 2.h, left: 15, right: 15),
                                          padding: const EdgeInsets.only(
                                              left: 10,
                                              right: 10,
                                              top: 10,
                                              bottom: 10),
                                          // margin: EdgeInsets.only(bottom: 10),
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              // ignore: prefer_const_constructors
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(10)),
                                              border: Border.all(
                                                  color: colorPrimaryDark
                                                      .withOpacity(0.2))),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              controller.profilepic == null
                                                  ? Image.asset(
                                                      "lib/Assets/Images/addPhoto.png",
                                                      height: 100,
                                                      width: 100,
                                                      fit: BoxFit.fill,
                                                    )
                                                  : Image.file(
                                                      controller.profilepic!,
                                                      height: 100,
                                                      width: 100,
                                                      // width: 100,
                                                    ),
                                              SizedBox(
                                                width: 10,
                                              ),
                                              Expanded(
                                                  child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    Strings.uploadPhoto,
                                                    style: TextStyle(
                                                        color: colorPrimaryDark,
                                                        fontSize: 15,
                                                        fontFamily:
                                                            'Poppins-Regular',
                                                        fontWeight:
                                                            FontWeight.normal),
                                                  ),
                                                ],
                                              ))
                                            ],
                                          ),
                                        )),

                                    const SizedBox(
                                      height: 50,
                                    ),
                                    Container(
                                      margin: const EdgeInsets.all(15),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                                  child: const Text(
                                                      Strings.cancel,
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          color: colorPrimary,
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontWeight: FontWeight
                                                              .normal)),
                                                  style: ButtonStyle(
                                                      backgroundColor:
                                                          MaterialStateProperty.all<Color>(
                                                              Colors.white),
                                                      // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                                      foregroundColor:
                                                          MaterialStateProperty.all<Color>(
                                                              colorPrimary),
                                                      fixedSize: MaterialStateProperty.all(
                                                          const Size(200, 40)),
                                                      shape: MaterialStateProperty.all<
                                                              RoundedRectangleBorder>(
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(50.0),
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
                                                    if (formKey.currentState!
                                                        .validate()) {
                                                      controller
                                                          .createOrEditPrimaryCustomerSubmit();
                                                    }
                                                  },
                                                  height: 40,
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  child: const Text(
                                                      Strings.submit,
                                                      style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 14,
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                          fontWeight: FontWeight
                                                              .normal))))
                                        ],
                                      ),
                                    ),
                                    // SizedBox(
                                    //   height: 30,munavvirfailas@gmail.com
                                    // ),
                                  ],
                                ),
                              ),
                            )));
              }));
    });
  }

  //show popup dialog
  void showDialouge(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return GetBuilder<PrimaryCustomerController>(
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
                              controller.getImage(ImageSource.gallery);
                            },
                            child: Row(
                              children: [
                                Icon(Icons.image),
                                Text('  From Gallery',
                                    style: TextStyle(
                                        color: Colors.white,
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
                              controller.getImage(ImageSource.camera);
                            },
                            child: Row(
                              children: [
                                Icon(Icons.camera),
                                Text('  From Camera',
                                    style: TextStyle(
                                        color: Colors.white,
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
