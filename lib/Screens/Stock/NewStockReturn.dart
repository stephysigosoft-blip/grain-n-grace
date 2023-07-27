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

class NewStockReturn extends StatefulWidget {
  const NewStockReturn({Key? key}) : super(key: key);

  @override
  State<NewStockReturn> createState() => _NewStockReturnState();
}

class _NewStockReturnState extends State<NewStockReturn> {
  String? selectedCountryCode;
  var date_Controller = TextEditingController();

  String date = '';

  Future<void> _selectMonth(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(Duration(days: 1)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null)
      setState(() {
        date = DateFormat('yyyy-MM-dd').format(d);
        // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
        date_Controller.text = DateFormat('dd MMM yyyy').format(d);
        print(date);
      });
  }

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
              Strings.newStockReturn,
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
          body: GetBuilder<SalesOrderController>(
            init: SalesOrderController(),
            initState: (_) {},
            didChangeDependencies: (state) {},
            builder: (_) {
              return SingleChildScrollView(
                  child: Container(
                color: bgGray,
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomTextField(
                          label: Strings.salesPersonName,
                          fillColor: textfieldGrey,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter sales person name";
                            }
                            return null;
                          }),
                      Container(
                        width: double.infinity,
                        height: 45,
                        margin: EdgeInsets.only(top: 15, left: 15, right: 15),
                        padding: EdgeInsets.only(
                          left: 15,
                          right: 15,
                        ),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(80)),
                            border: Border.all(color: Colors.grey.shade300)),
                        child: DropdownSearch<String>(
                          popupProps: PopupProps.menu(
                            showSelectedItems: true,
                            showSearchBox: true,
                          ),
                          items: [
                            "Grain N Grace",
                            "Grain N Grace1",
                            "Grain N Grace 3"
                          ],
                          dropdownDecoratorProps: DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: Strings.customer_name,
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
                          validator: (value){
                            
                            return null;
                          

                          },
                          onChanged: print,
                          selectedItem: Strings.customer_name,
                        ),
                      ),
                      const CustomTextField(
                        label: Strings.customerId,
                      ),
                      InkWell(
                        onTap: () {
                          _selectMonth(context);
                        },
                        child: Container(
                            margin:
                                EdgeInsets.only(top: 15, left: 15, right: 15),
                            height: 45,
                            child: TextFormField(
                              style: TextStyle(color: Colors.black),
                              controller: date_Controller,
                              autocorrect: true,
                              textAlign: TextAlign.justify,
                              readOnly: true,
                              decoration: InputDecoration(
                                hintText: Strings.date,
                                hintStyle: TextStyle(
                                    fontSize: 14,
                                    color: colorPrimary,
                                    fontFamily: 'Poppins-Regular'),
                                suffixIcon: InkWell(
                                  onTap: () {
                                    _selectMonth(context);
                                  },
                                  child: Icon(
                                    Icons.calendar_today_outlined,
                                    color: colorPrimary,
                                  ),
                                ),
                                filled: true,
                                fillColor: Colors.white70,
                                contentPadding: EdgeInsets.all(10.0),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                              ),
                            )),
                      ),
                      Container(
                        width: double.infinity,
                        height: 45,
                        margin: EdgeInsets.only(top: 15, left: 15, right: 15),
                        padding: EdgeInsets.only(
                          left: 15,
                          right: 15,
                        ),
                        // margin: EdgeInsets.only(bottom:
                        // 10),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(80)),
                            border: Border.all(color: Colors.grey.shade300)),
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
                          items: [
                            "Grain N Grace",
                            "Grain N Grace1",
                            "Grain N Grace 3"
                          ],
                          dropdownDecoratorProps: DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: Strings.salesinvoice,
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
                          onChanged: print,
                          selectedItem: Strings.salesinvoice,
                        ),
                      ),
                      const CustomTextField(
                        label: Strings.item_name,
                      ),
                      const CustomTextField(
                        label: Strings.itemQuantity,
                      ),
                      const CustomTextField(
                        label: Strings.sku,
                      ),
                      const CustomTextField(
                        label: Strings.batchNo,
                      ),
                      InkWell(
                        onTap: () {
                          _selectMonth(context);
                        },
                        child: Container(
                            margin:
                                EdgeInsets.only(top: 15, left: 15, right: 15),
                            height: 45,
                            child: TextFormField(
                              style: TextStyle(color: Colors.black),
                              controller: date_Controller,
                              autocorrect: true,
                              textAlign: TextAlign.justify,
                              readOnly: true,
                              decoration: InputDecoration(
                                hintText: Strings.manufacturingDate,
                                hintStyle: TextStyle(
                                    fontSize: 14,
                                    color: colorPrimary,
                                    fontFamily: 'Poppins-Regular'),
                                suffixIcon: InkWell(
                                  onTap: () {
                                    _selectMonth(context);
                                  },
                                  child: Icon(
                                    Icons.calendar_today_outlined,
                                    color: colorPrimary,
                                  ),
                                ),
                                filled: true,
                                fillColor: Colors.white70,
                                contentPadding: EdgeInsets.all(10.0),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20.0)),
                                  borderSide: BorderSide(
                                      color: Colors.grey.shade300, width: 1),
                                ),
                              ),
                            )),
                      ),

                      const CustomTextField(
                        label: Strings.qualityIssue,
                      ),

                      const SizedBox(
                        height: 50,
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
                                    child: const Text(Strings.cancel,
                                        style: TextStyle(
                                            fontSize: 14,
                                            color: colorPrimary,
                                            fontFamily: 'Poppins-Regular',
                                            fontWeight: FontWeight.normal)),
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
                                              BorderRadius.circular(50.0),
                                          // side: BorderSide(color: colorPrimary),
                                        ))),
                                    onPressed: () => {Navigator.pop(context)}),
                              ),
                            ),
                            const SizedBox(
                              width: 15,
                            ),
                            Expanded(
                                child: GradientButton(
                                    onPressed: () {
                                      // Navigator.push(
                                      //     context, MaterialPageRoute(builder: (context) => TrackDelivery()));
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
                ),
              ));
            },
          ));
    });
  }
}
