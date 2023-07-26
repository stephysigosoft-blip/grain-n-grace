import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Controllers/HelperController.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import 'SecondarySalesOrderItem.dart';

class ViewSecondarySale extends StatefulWidget {
  const ViewSecondarySale({Key? key}) : super(key: key);

  @override
  State<ViewSecondarySale> createState() => _ViewSecondarySaleState();
}

class _ViewSecondarySaleState extends State<ViewSecondarySale> {
  List<Person> persons = [];
  bool visible = true;

  @override
  void initState() {
    super.initState();

    persons.add(Person(
        id: "1",
        name: "Hari Prasad Chaudhary",
        phone: "9812122233",
        address: "Kathmandu, Nepal"));
    persons.add(Person(
        id: "2",
        name: "Krishna Karki",
        phone: "9812122244",
        address: "Pokhara, Nepal"));
  }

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
            title: Text(
              Strings.view_secondary_sale,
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
          body: GetBuilder<SalesOrderController>(
            init: SalesOrderController(),
            initState: (_) {},
            didChangeDependencies: (state) async {
              await Get.put(HelperContrller()).getDistributors().then(
                  (value) => state.controller?.customerNameList.addAll(value));
              await Get.put(HelperContrller()).getItemName().then(
                  (value) => state.controller?.itemNameList.addAll(value));
              await Get.put(HelperContrller()).getSecondaryCustomer().then(
                  (value) => state.controller?.secondaryCustomerNameList
                      .addAll(value));
            },
            builder: (controller) {
              return Container(
                color: bgGray,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: SizedBox(
                          height: 65,
                          child: DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSelectedItems: true,
                              showSearchBox: true,
                            ),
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
                                      borderSide:
                                          BorderSide(color: Colors.grey.shade300)),
                                  hintText: Strings.primaryCustomerName,
                                  label: Text(
                                    Strings.primaryCustomerName,
                                    style: TextStyle(
                                        color: colorPrimary,
                                        fontSize: 14.0,
                                        fontFamily: 'Poppins-Regular',
                                        fontWeight: FontWeight.bold),
                                  ),
                                  floatingLabelBehavior: FloatingLabelBehavior.never,
                                  hintStyle: TextStyle(color: colorPrimary, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                            ),
                            autoValidateMode:
                                AutovalidateMode.onUserInteraction,
                            items: controller.customerNameList,
                            dropdownButtonProps: DropdownButtonProps(
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            onChanged: (value) {
                              controller.customer = value!;
                               if (controller.itemName.isNotEmpty &&
                                  controller.secondaryCustomer.isNotEmpty) {
                                controller.secondarySalesOrderList.clear();
                                controller.itemCount = 10;
                                controller.startCount = 0;
                                controller.viewSecondarySalesOrder();
                              }
                            },
                            selectedItem: controller.customer.isEmpty
                                ? null
                                : controller.customer,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: SizedBox(
                          height: 65,
                          child: DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSelectedItems: true,
                              showSearchBox: true,
                            ),
                            items: controller.secondaryCustomerNameList,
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
                                      borderSide:
                                          BorderSide(color: Colors.grey.shade300)),
                                  hintText: Strings.secondaryCustomerName,
                                  label: Text(
                                    Strings.secondaryCustomerName,
                                    style: TextStyle(
                                        color: colorPrimary,
                                        fontSize: 14.0,
                                        fontFamily: 'Poppins-Regular',
                                        fontWeight: FontWeight.bold),
                                  ),
                                  floatingLabelBehavior: FloatingLabelBehavior.never,
                                  hintStyle: TextStyle(color: colorPrimary, fontSize: 14.0, fontFamily: "Poppins-Regular"),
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
                            onChanged: (value) {
                              controller.secondaryCustomer = value!;
                              if (controller.customer.isNotEmpty &&
                                  controller.itemName.isNotEmpty) {
                                controller.secondarySalesOrderList.clear();
                                controller.itemCount = 10;
                                controller.startCount = 0;
                                controller.viewSecondarySalesOrder();
                              }
                            },
                            selectedItem: controller.secondaryCustomer.isEmpty
                                ? null
                                : controller.secondaryCustomer,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: SizedBox(
                          height: 65,
                          child: DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSelectedItems: true,
                              showSearchBox: true,
                            ),
                            items: controller.itemNameList,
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
                                      borderSide:
                                          BorderSide(color: Colors.grey.shade300)),
                                  hintText: Strings.itemName,
                                  label: Text(
                                    Strings.itemName,
                                    style: TextStyle(
                                        color: colorPrimary,
                                        fontSize: 14.0,
                                        fontFamily: 'Poppins-Regular',
                                        fontWeight: FontWeight.bold),
                                  ),
                                  floatingLabelBehavior: FloatingLabelBehavior.never,
                                  hintStyle: TextStyle(color: colorPrimary.withOpacity(.5), fontSize: 14.0, fontWeight: FontWeight.bold, fontFamily: "Poppins-Regular"),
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
                            onChanged: (value) {
                              controller.itemName = value!;
                              if (controller.customer.isNotEmpty &&
                                  controller.secondaryCustomer.isNotEmpty) {
                                controller.secondarySalesOrderList.clear();
                                controller.itemCount = 10;
                                controller.startCount = 0;
                                controller.viewSecondarySalesOrder();
                              }
                            },
                            selectedItem: controller.itemName.isEmpty
                                ? null
                                : controller.itemName,
                          ),
                        ),
                      ),
                      Obx(() => controller.isLoading.value
                          ? const Expanded(
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            )
                          : Expanded(
                              child: SingleChildScrollView(
                                child: controller
                                        .secondarySalesOrderList.isEmpty
                                    ? Container(
                                        alignment: Alignment.center,
                                        margin: const EdgeInsets.only(
                                            left: 15, right: 15, top: 50),
                                        child: SafeArea(
                                            child: Stack(
                                          children: <Widget>[
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  alignment: Alignment.center,
                                                  margin: const EdgeInsets.only(
                                                      bottom: 50,
                                                      // top: 100,
                                                      left: 40,
                                                      right: 40),
                                                  child: Image.asset(
                                                    "lib/Assets/Images/nodata.png",
                                                  ),
                                                ),
                                                Container(
                                                  alignment: Alignment.center,
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        "No Data Found",
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 22,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontFamily:
                                                              'Poppins-Regular',
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        height: 20,
                                                      ),
                                                      Text(
                                                        "There is no data to show",
                                                        style: TextStyle(
                                                            fontFamily:
                                                                'Poppins-Regular',
                                                            fontSize: 16,
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal),
                                                      ),
                                                      const SizedBox(
                                                        height: 3,
                                                      ),
                                                      Text(
                                                        "you right now.",
                                                        style: TextStyle(
                                                            fontFamily:
                                                                'Poppins-Regular',
                                                            fontSize: 16,
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        )))
                                    : Column(
                                        children: [
                                          ListView.builder(
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (BuildContext context,
                                                int index) {
                                              return SecondarySalesOrderItem(
                                                data: controller
                                                        .secondarySalesOrderList[
                                                    index],
                                              );
                                            },
                                            itemCount: controller
                                                .secondarySalesOrderList.length,
                                          ),
                                        ],
                                      ),
                              ),
                            ))
                    ],
                  ),
                ),
              );
            },
          ));
    });
  }
}
