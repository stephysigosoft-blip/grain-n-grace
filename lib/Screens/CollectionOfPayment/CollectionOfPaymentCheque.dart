// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/route_manager.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/PaymentController.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';

class CollectionOfPaymentCheque extends StatefulWidget {
  const CollectionOfPaymentCheque({Key? key}) : super(key: key);

  @override
  State<CollectionOfPaymentCheque> createState() =>
      _CollectionOfPaymentChequeState();
}

class _CollectionOfPaymentChequeState extends State<CollectionOfPaymentCheque> {
  String month = '';
  PaymentController paymentController = Get.put(PaymentController());
  final picker = ImagePicker();

  Future<void> _selectMonth(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null)
      setState(() {
        paymentController.serverDate = DateFormat('yyyy-MM-dd').format(d);
        paymentController.month_controller.text =
            DateFormat('dd MMM yyyy').format(d);
        print(month);
      });
  }

  void showDialouge(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return GetBuilder<PaymentController>(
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

  Future getImage(
    ImageSource img,
  ) async {
    final pickedFile = await picker.pickImage(source: img);
    XFile? xfilePick = pickedFile;
    setState(
      () {
        if (xfilePick != null) {
          paymentController.galleryFile = File(pickedFile!.path);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(// is this context <<<
              const SnackBar(content: Text('Nothing is selected')));
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentController>(
        initState: (_) {
          paymentController.paymentAmtController.clear();
          paymentController.emailAddressController.clear();
          paymentController.remarksController.clear();
          paymentController.clientNameController.clear();
          paymentController.month_controller.clear();
          paymentController.assignCustomerName();
        },
        builder: (paymentController) {
          return Container(
            color: bgGray,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    width: MediaQuery.of(context).size.width,
                    height: 45,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Colors.grey.shade300)),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 5),
                      child: TextField(
                        showCursor: false,
                        controller: paymentController.month_controller,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: Strings.date + " *",
                            hintStyle: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontFamily: "Poppins-Regular",
                                fontSize: 14),
                            suffixIcon: InkWell(
                              onTap: () {
                                _selectMonth(context);
                              },
                              child: ImageIcon(
                                AssetImage("lib/Assets/Images/calendar1.png"),
                                color: Colors.grey.shade900,
                              ),
                            )),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                      margin: EdgeInsets.symmetric(horizontal: 15),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Colors.grey.shade300),
                        color: Colors.white,
                      ),
                      width: MediaQuery.of(context).size.width,
                      height: 45,
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton(
                          // Initial Value
                          value: paymentController.customerNames.isEmpty
                              ? paymentController.customerName[0]
                              : paymentController.customerNames,
                          style: TextStyle(
                              overflow: TextOverflow.ellipsis,
                              fontFamily: "Poppins-Regular",
                              fontSize: 12,
                              color: Colors.grey.shade800),
                          // Down Arrow Icon
                          icon: Container(
                              margin: EdgeInsets.only(left: 10),
                              child: const Icon(
                                Icons.keyboard_arrow_down,
                                size: 20,
                              )),
                          items: paymentController.customerName
                              .map<DropdownMenuItem<String>>((String value3) {
                            return DropdownMenuItem<String>(
                              value: value3,
                              child: Text(value3),
                            );
                          }).toList(),

                          // Array list of items
                          onChanged: (String? value3) {
                            // This is called when the user selects an item.
                            setState(() {
                              paymentController.customerNames = value3!;
                              for (Customer customer
                                  in paymentController.customerIDName) {
                                if (paymentController.customerNames ==
                                    customer.customerName) {
                                  paymentController.id = customer.customerId;
                                }
                              }
                            });
                          },
                          isExpanded: true,
                          // After selecting the desired option,it will
                          // change button value to selected value
                        ),
                      )),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    width: MediaQuery.of(context).size.width,
                    height: 45,
                    child: TextField(
                      controller: paymentController.paymentAmtController,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 20, right: 10),
                        fillColor: Colors.white,
                        filled: true,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide:
                                BorderSide(color: Colors.grey.shade300)),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide:
                                BorderSide(color: Colors.grey.shade300)),
                        border: InputBorder.none,
                        label: RichText(
                            text: TextSpan(
                                text: Strings.paymentAmount,
                                style: TextStyle(
                                    color: Colors.grey.shade700,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 14),
                                children: [
                              TextSpan(
                                  text: "*",
                                  style: TextStyle(color: Colors.grey.shade700))
                            ])),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    width: MediaQuery.of(context).size.width,
                    height: 45,
                    child: TextField(
                      controller: paymentController.emailAddressController,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 20, right: 10),
                        fillColor: Colors.white,
                        filled: true,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide:
                                BorderSide(color: Colors.grey.shade300)),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide:
                                BorderSide(color: Colors.grey.shade300)),
                        border: InputBorder.none,
                        label: RichText(
                            text: TextSpan(
                                text: Strings.reciversemail,
                                style: TextStyle(
                                    color: Colors.grey.shade700,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 14),
                                children: [
                              TextSpan(
                                  text: "*", style: TextStyle(color: Colors.grey.shade700))
                            ])),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    width: MediaQuery.of(context).size.width,
                    height: 45,
                    child: TextField(
                      controller: paymentController.remarksController,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(left: 20, right: 10),
                        fillColor: Colors.white,
                        filled: true,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide:
                                BorderSide(color: Colors.grey.shade300)),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100),
                            borderSide:
                                BorderSide(color: Colors.grey.shade300)),
                        border: InputBorder.none,
                        label: RichText(
                            text: TextSpan(
                                text: Strings.remarks,
                                style: TextStyle(
                                    color: Colors.grey.shade700,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 14),
                                children: [
                              TextSpan(
                                  text: "*", style: TextStyle(color: Colors.grey.shade700))
                            ])),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    width: MediaQuery.of(context).size.width,
                    height: 100,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border:
                            Border.all(color: Colors.grey.shade400, width: 1)),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: (() {
                            showDialouge(context);
                          }),
                          child: paymentController.cheque == null
                              ? Container(
                                  margin: EdgeInsets.only(left: 5),
                                  child: Image(
                                    image: AssetImage(
                                        "lib/Assets/Images/addPhoto.png"),
                                    width: 80,
                                    height: 80,
                                  ),
                                )
                              : Container(
                                  margin: EdgeInsets.only(left: 5),
                                  child: Image.file(
                                    paymentController.cheque!,
                                    width: 80,
                                    height: 80,
                                  ),
                                ),
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Text(
                          Strings.takeSnapshotCheque + " *",
                          style: TextStyle(
                              fontFamily: "Poppins-Regular",
                              fontSize: 13,
                              color: Colors.grey.shade800,
                              fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 40,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 20,
                        ),
                        InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: Container(
                            width: 150,
                            height: 40,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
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
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        InkWell(
                          onTap: () {
                            paymentController.submitCheque();
                          },
                          child: Container(
                            width: 150,
                            height: 40,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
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
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }
}
