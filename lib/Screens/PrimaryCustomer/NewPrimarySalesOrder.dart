import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/Widgets/GradientButton.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/SalesOrderController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class NewPrimarySalesOrder extends StatefulWidget {
  const NewPrimarySalesOrder({Key? key}) : super(key: key);

  @override
  State<NewPrimarySalesOrder> createState() => _NewPrimarySalesOrderState();
}

class _NewPrimarySalesOrderState extends State<NewPrimarySalesOrder> {
  final formKey = GlobalKey<FormState>();
  final itemForm = GlobalKey<FormState>();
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
              Strings.newPrimarySalesOrder,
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
            init: SalesOrderController(),
            initState: (_) {},
            builder: (controller) {
              return SingleChildScrollView(
                  child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 15, right: 15, top: 15),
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
                                EdgeInsets.symmetric(horizontal: 10),
                            border: InputBorder.none,
                            fillColor: Colors.white,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(30.0)),
                              borderSide: BorderSide(
                                  color: colorPrimaryDark.withOpacity(0.2),
                                  width: 1),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(30.0)),
                              borderSide: BorderSide(
                                  color: colorPrimaryDark.withOpacity(0.2),
                                  width: 1),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(30.0)),
                              borderSide: BorderSide(
                                  color: colorPrimaryDark.withOpacity(0.2),
                                  width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(30.0)),
                              borderSide: BorderSide(
                                  color: colorPrimaryDark.withOpacity(0.2),
                                  width: 1),
                            ),
                            hintText: "Date"),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 45,
                      margin:
                          const EdgeInsets.only(top: 15, left: 15, right: 15),
                      padding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                      ),
                      // margin: EdgeInsets.only(bottom:
                      // 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)),
                      child: DropdownSearch<String>(
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Enter distributor name";
                          }
                          return null;
                        },
                        popupProps: PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                          textStyle: TextStyle(
                              color: colorPrimary.withOpacity(0.7),
                              fontSize: 12,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold),
                        ),
                        items: const [
                          "Grain N Grace",
                          "Grain N Grace1",
                          "Grain N Grace 3"
                        ],
                        dropdownDecoratorProps: const DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: Strings.distributor_name,
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            hintStyle: TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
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
                        onChanged: (value) {
                          controller.distributorController.text = value!;
                        },
                        selectedItem: Strings.distributor_name,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 45,
                      margin:
                          const EdgeInsets.only(top: 15, left: 15, right: 15),
                      padding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                      ),
                      // margin: EdgeInsets.only(bottom:
                      // 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)),
                      child: DropdownSearch<String>(
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Enter distributor item code";
                          }
                          return null;
                        },
                        popupProps: PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                          textStyle: TextStyle(
                              color: colorPrimary.withOpacity(0.7),
                              fontSize: 12,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold),
                        ),
                        items: const [
                          "Grain N Grace",
                          "Grain N Grace1",
                          "Grain N Grace 3"
                        ],
                        onSaved: controller.dropDownOnSave,
                        dropdownDecoratorProps: const DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: Strings.item_code,
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            hintStyle: TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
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
                        onChanged: (value) {
                          controller.itemCodeController.text = value!;
                        },
                        selectedItem: Strings.itemCode,
                      ),
                    ),

                    Form(
                      key: itemForm,
                      child: Column(
                        children: [
                          CustomTextField(
                            controller: controller.itemNameController,
                            label: Strings.item_name,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Enter the item name";
                              }
                              return null;
                            },
                          ),
                          CustomTextField(
                            controller: controller.quantityController,
                            label: Strings.quantity,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Enter the qunatity";
                              }
                              return null;
                            },
                          ),
                          CustomTextField(
                            controller: controller.rateController,
                            label: Strings.rate,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Enter the rate";
                              }
                              return null;
                            },
                          ),
                          CustomTextField(
                            controller: controller.basicAmountController,
                            label: Strings.basic_amount,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Enter the amount";
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 15, top: 15),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: GradientButton(
                            onPressed: () {
                              if (itemForm.currentState!.validate()) {
                                controller.addItems();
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
                                    fontWeight: FontWeight.normal))),
                      ),
                    ),

                    CustomTextField(
                      controller: controller.taxController,
                      label: Strings.tax,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter the tax";
                        }
                        return null;
                      },
                    ),
                    CustomTextField(
                      controller: controller.finalAmountController,
                      label: Strings.final_amount,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter the final amount";
                        }
                        return null;
                      },
                    ),
                    CustomTextField(
                      controller: controller.schemeController,
                      label: Strings.scheme,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter the scheme";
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
                                  border: Border.all(color: colorPrimary)),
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
                                  onPressed: () => {Navigator.pop(context)},
                                  child: const Text(Strings.cancel,
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: colorPrimary,
                                          fontFamily: 'Poppins-Regular',
                                          fontWeight: FontWeight.normal))),
                            ),
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          Expanded(
                              child: GradientButton(
                                  onPressed: () {
                                    if (formKey.currentState!.validate()) {
                                      controller.createSaleOrderAPI();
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
              ));
            },
          ));
    });
  }
}
