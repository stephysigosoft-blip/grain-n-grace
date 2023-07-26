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
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                hintText: Strings.primaryCustomerName,
                                label: Text(
                                  Strings.primaryCustomerName,
                                  style: TextStyle(
                                      color: colorPrimary,
                                      fontSize: 12,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.bold),
                                ),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.never,
                                hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                          ),
                          autoValidateMode: AutovalidateMode.onUserInteraction,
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
                          },
                          selectedItem: controller.customer,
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
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                hintText: Strings.secondaryCustomerName,
                                label: Text(
                                  Strings.secondaryCustomerName,
                                  style: TextStyle(
                                      color: colorPrimary,
                                      fontSize: 12,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.bold),
                                ),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.never,
                                hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                          ),
                          autoValidateMode: AutovalidateMode.onUserInteraction,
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
                          },
                          selectedItem: controller.secondaryCustomer,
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
                                    borderSide: BorderSide(
                                        color: Colors.grey.shade300)),
                                hintText: Strings.itemName,
                                label: Text(
                                  Strings.itemName,
                                  style: TextStyle(
                                      color: colorPrimary,
                                      fontSize: 12,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.bold),
                                ),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.never,
                                hintStyle: TextStyle(color: Colors.black, fontSize: 14.0, fontFamily: "Poppins-Regular"),
                                contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                          ),
                          autoValidateMode: AutovalidateMode.onUserInteraction,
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
                          },
                          selectedItem: controller.itemName,
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: persons.length == 0
                            ? Container(
                                color: Colors.white,
                                alignment: Alignment.center,
                                margin: const EdgeInsets.only(
                                    left: 15, right: 15, top: 100),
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
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'Poppins-Regular',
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
                                                        FontWeight.normal),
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
                                                        FontWeight.normal),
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
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      // List<Images> prescriptions =
                                      //     previousPrescriptionsList[index].images;
                                      // if (persons[index].id == "") {
                                      //   visible = false;
                                      // } else {
                                      //   visible = true;
                                      // }
                                      final DateFormat formatter =
                                          DateFormat('dd MMM yyy');
                                      // final String bookingDateFormated =
                                      // formatter.format(previousPrescriptionsList[index].createdAt);
                                      return ExpansionTileCustom(
                                          headerBackgroundColor: Colors.white,
                                          iconColor: Colors.black,
                                          children: [
                                            Container(
                                              alignment: Alignment.topLeft,
                                              color: Colors.white,
                                              padding: EdgeInsets.only(
                                                  bottom: 10, top: 10),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: 10,
                                                        right: 10,
                                                        bottom: 0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text(
                                                              Strings.quantity,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .grey
                                                                      .shade600,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                        Text(" : ",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontFamily:
                                                                    "Poppins-Regular")),
                                                        SizedBox(
                                                          width: 5,
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text("10",
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 15,
                                                  ),
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: 10,
                                                        right: 10,
                                                        bottom: 0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text(
                                                              Strings.rate,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .grey
                                                                      .shade600,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                        Text(" : ",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontFamily:
                                                                    "Poppins-Regular")),
                                                        SizedBox(
                                                          width: 5,
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text("₹100",
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 15,
                                                  ),
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: 10,
                                                        right: 10,
                                                        bottom: 0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text(
                                                              Strings
                                                                  .basic_amount,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .grey
                                                                      .shade600,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                        Text(" : ",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontFamily:
                                                                    "Poppins-Regular")),
                                                        SizedBox(
                                                          width: 5,
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text("₹100",
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 15,
                                                  ),
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: 10,
                                                        right: 10,
                                                        bottom: 0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text(
                                                              Strings.tax,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .grey
                                                                      .shade600,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                        Text(" : ",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontFamily:
                                                                    "Poppins-Regular")),
                                                        SizedBox(
                                                          width: 5,
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text("₹100",
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 15,
                                                  ),
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: 10,
                                                        right: 10,
                                                        bottom: 0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text(
                                                              Strings
                                                                  .final_amount,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .grey
                                                                      .shade600,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                        Text(" : ",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontFamily:
                                                                    "Poppins-Regular")),
                                                        SizedBox(
                                                          width: 5,
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text("₹100",
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 15,
                                                  ),
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: 10,
                                                        right: 10,
                                                        bottom: 0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text(
                                                              Strings
                                                                  .scheme_discount,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .grey
                                                                      .shade600,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                        Text(" : ",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontFamily:
                                                                    "Poppins-Regular")),
                                                        SizedBox(
                                                          width: 5,
                                                        ),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text("₹100",
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontFamily:
                                                                      "Poppins-Regular")),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: [
                                                        SizedBox(
                                                          height: 10,
                                                        ),
                                                        MySeparator(
                                                          color: lineColor,
                                                          height: 1,
                                                        ),
                                                        Container(
                                                          height: 30,
                                                          width: 70,
                                                          margin:
                                                              EdgeInsets.only(
                                                                  top: 10,
                                                                  bottom: 0),
                                                          // width: double.infinity,
                                                          alignment: Alignment
                                                              .centerRight,
                                                          decoration: BoxDecoration(
                                                              color:
                                                                  colorPrimary,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          30),
                                                              border: Border.all(
                                                                  color:
                                                                      colorPrimary)),
                                                          child: TextButton(
                                                              child: Text(
                                                                  Strings.edit,
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          11,
                                                                      color:
                                                                          colorPrimary,
                                                                      fontFamily:
                                                                          'Poppins-Regular',
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal)),
                                                              style:
                                                                  ButtonStyle(
                                                                      backgroundColor:
                                                                          MaterialStateProperty.all<Color>(
                                                                              lightprimaryColor),
                                                                      // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                                                      foregroundColor:
                                                                          MaterialStateProperty.all<Color>(
                                                                              colorPrimary),
                                                                      fixedSize:
                                                                          MaterialStateProperty.all(const Size(
                                                                              70,
                                                                              30)),
                                                                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                                                          RoundedRectangleBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(30.0),
                                                                        // side: BorderSide(color: colorPrimary),
                                                                      ))),
                                                              onPressed: () => {
                                                                    // Navigator.pop(context)
                                                                  }),
                                                        ),
                                                      ]),
                                                ],
                                              ),
                                            )
                                          ],
                                          title: Container(
                                              child: Column(
                                            // crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                height: 15,
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                    bottom: 0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      flex: 4,
                                                      child: Text(
                                                          Strings.item_code,
                                                          style: TextStyle(
                                                              color: Colors.grey
                                                                  .shade600,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                    Text(" : ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                    SizedBox(
                                                      width: 5,
                                                    ),
                                                    Expanded(
                                                      flex: 3,
                                                      child: Text("3210",
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                    bottom: 0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      flex: 4,
                                                      child: Text(
                                                          Strings.item_name,
                                                          style: TextStyle(
                                                              color: Colors.grey
                                                                  .shade600,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                    Text(" : ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                    SizedBox(
                                                      width: 5,
                                                    ),
                                                    Expanded(
                                                      flex: 3,
                                                      child: Text("Item A",
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontFamily:
                                                                  "Poppins-Regular")),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              // MySeparator(
                                              //   color: lineColor,
                                              //   height: 1,
                                              // ),
                                            ],
                                          )));
                                    },
                                    itemCount: persons.length,
                                  ),
                                ],
                              ),
                      ),
                    )
                  ],
                ),
              );
            },
          ));
    });
  }
}
