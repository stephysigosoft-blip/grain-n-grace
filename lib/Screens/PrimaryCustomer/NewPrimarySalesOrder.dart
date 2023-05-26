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
                  child: Container(
                color: bgGray,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 45,
                      margin:
                          const EdgeInsets.only(top: 15, left: 15, right: 15),
                      padding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                      ),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)),
                      child: TextFormField(
                        controller: controller.dateController,
                        readOnly: true,
                        onTap: () {
                          controller.selectDatePicker(context);
                        },
                        decoration: const InputDecoration(
                            border: InputBorder.none, hintText: "Date"),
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

                    CustomTextField(
                      controller: controller.itemNameController,
                      label: Strings.item_name,
                    ),
                    CustomTextField(
                      controller: controller.quantityController,
                      label: Strings.quantity,
                    ),
                    CustomTextField(
                      controller: controller.rateController,
                      label: Strings.rate,
                    ),
                    CustomTextField(
                      controller: controller.basicAmountController,
                      label: Strings.basic_amount,
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 15, top: 15),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: GradientButton(
                            onPressed: () {
                              controller.addItems();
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
                    ),

                    CustomTextField(
                      controller: controller.finalAmountController,
                      label: Strings.final_amount,
                    ),
                    CustomTextField(
                      controller: controller.schemeController,
                      label: Strings.scheme,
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

                                    controller.createSaleOrderAPI();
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
