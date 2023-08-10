import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/ExpenseReimbursementController.dart';
import '../../Controllers/HelperController.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';
import '../Widgets/GradientButton.dart';

class NewExpenseReimbursment extends StatelessWidget {
   NewExpenseReimbursment({Key? key}) : super(key: key);
  Customer? customer;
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
                  initState: (_) {

                  },
                  didChangeDependencies: (state) async {
                    await Get.put(HelperContrller()).getRoutes().then(
                            (value) => state.controller?.routeList.addAll(value));

                    await Get.put(HelperContrller()).customerIdAndName().then(
                            (value) => state.controller?.distributorList.addAll(value));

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
                                      controller: controller.designationController,
                                      decoration: InputDecoration(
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
                                    child: TextField(
                                      readOnly: true,
                                      controller: controller.dateController,
                                      decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: Strings.date,
                                          hintStyle: TextStyle(
                                            fontFamily: "Poppins-Regular",
                                            fontSize: 14,
                                          )),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 45,
                                  margin: EdgeInsets.only(
                                      top: 10, left: 15, right: 15),
                                  padding: EdgeInsets.only(
                                    left: 15,
                                    right: 15,
                                  ),
                                  // margin: EdgeInsets.only(bottom:
                                  // 10),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(80)),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  child: DropdownSearch<String>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: true,
                                      showSearchBox: true,
                                      // textStyle: TextStyle(
                                      //     color: colorPrimary.withOpacity(0.7),
                                      //     fontSize: 12,
                                      //     fontFamily: 'Poppins-Regular',
                                      //     fontWeight: FontWeight.bold),
                                    ),
                                    items: controller.routeList,
                                    dropdownDecoratorProps:
                                        DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: Strings.route,
                                        floatingLabelBehavior:
                                            FloatingLabelBehavior.never,
                                        hintStyle: const TextStyle(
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
                                    onChanged: (String? value) {
                                      controller.route = value!;
                                      print(controller.route);
                                    },
                                    selectedItem: controller.route==""?null:controller.route,
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  height: 65,
                                  child: DropdownSearch<Customer>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: false,
                                      showSearchBox: true,
                                    ),
                                    itemAsString: (Customer customer) =>
                                    customer.customerName,
                                    items: controller.distributorList,
                                    dropdownDecoratorProps: DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
                                        fillColor: Colors.white,
                                        filled: true,
                                        border: OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(80)),
                                            borderSide:
                                            BorderSide(color: Colors.grey.shade300)),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(80)),
                                            borderSide:
                                            BorderSide(color: Colors.grey.shade300)),
                                        errorBorder: OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(80)),
                                            borderSide:
                                            BorderSide(color: Colors.grey.shade300)),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(80)),
                                            borderSide:
                                            BorderSide(color: Colors.grey.shade300)),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(
                                                Radius.circular(80)),
                                            borderSide:
                                            BorderSide(color: Colors.grey.shade300)),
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
                                      controller.distributor_code = value!.customerId;
                                      customer = value;
                                      controller.customers = value;
                                      controller.distributor_name = value.customerName;
                                      print(controller.distributor_name);
                                    },
                                    selectedItem: controller.customers,
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 45,
                                  margin: EdgeInsets.only(
                                      top: 0, left: 15, right: 15),
                                  padding: EdgeInsets.only(
                                    left: 15,
                                    right: 15,
                                  ),
                                  // margin: EdgeInsets.only(bottom:
                                  // 10),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                      border: Border.all(
                                          color: Colors.grey.shade300)),
                                  child: DropdownSearch<String>(
                                    popupProps: PopupProps.menu(
                                      showSelectedItems: true,
                                      showSearchBox: true,
                                      // textStyle: TextStyle(
                                      //     color: colorPrimary.withOpacity(0.7),
                                      //     fontSize: 12,
                                      //     fontFamily: 'Poppins-Regular',
                                      //     fontWeight: FontWeight.bold),
                                    ),
                                    items: controller.modesList,
                                    dropdownDecoratorProps:
                                    DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: Strings.mode,
                                        floatingLabelBehavior:
                                        FloatingLabelBehavior.never,
                                        hintStyle: const TextStyle(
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
                                    onChanged: (String? value) {
                                      controller.mode = value!;
                                      print(controller.mode);
                                    },
                                    selectedItem: controller.mode==""?null:controller.mode,
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                  controller: controller.fromPlacenameController,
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
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                  controller: controller.fareController,
                                  label: Strings.fare,
                                  isRequired: false,
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                  controller: controller.dAController,
                                  label: Strings.da,
                                  isRequired: false,
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                  controller: controller.hotelBillController,
                                  label: Strings.hotelbill,
                                  isRequired: false,
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                  controller: controller.internetController,
                                  label: Strings.internet,
                                  isRequired: false,
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                CustomTextField(
                                  controller: controller.courierController,
                                  label: Strings.couriersothers,
                                  isRequired: false,
                                ),
                                SizedBox(
                                  height: 10,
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
                                          controller.attachment == null
                                              ? Image.asset(
                                            "lib/Assets/Images/addPhoto.png",
                                            height: 100,
                                            width: 100,
                                            fit: BoxFit.fill,
                                          )
                                              : Image.file(
                                            controller.attachment!,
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
                                                    Strings.attachbillifany,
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
                                SizedBox(
                                  height: 35,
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

                                                  controller
                                                      .CreateExpense();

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
  void showDialouge(BuildContext context) {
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
