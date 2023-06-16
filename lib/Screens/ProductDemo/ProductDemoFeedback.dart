import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class ProductDemoFeedback extends StatefulWidget {
  const ProductDemoFeedback({Key? key}) : super(key: key);

  @override
  State<ProductDemoFeedback> createState() => _ProductDemoFeedbackState();
}

class _ProductDemoFeedbackState extends State<ProductDemoFeedback> {
  bool visible = true;
  String month_Controller = "01 Jan 2023";
  bool loading = true;

  String month = '';
  Future<void> _selectMonth(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(Duration(days: 1)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null)
      // ignore: curly_braces_in_flow_control_structures
      setState(() {
        month = DateFormat('yyyy-MM-dd').format(d);
        // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
        month_Controller = DateFormat('dd MMM yyyy').format(d);
        print(month);
      });
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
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
            Strings.productdemofeedback,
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
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
            SizedBox(
              height: 10,
            ),
            Container(
              width: double.infinity,
              height: 45,
              margin: EdgeInsets.only(top: 10, left: 15, right: 15),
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
                items: ["Grain N Grace", "Grain N Grace1", "Grain N Grace 3"],
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: Strings.customerGroup,
                    floatingLabelBehavior: FloatingLabelBehavior.never,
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
                selectedItem: Strings.primarycustomers,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              width: double.infinity,
              height: 45,
              margin: EdgeInsets.only(left: 15, right: 15),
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
                items: ["Grain N Grace", "Grain N Grace1", "Grain N Grace 3"],
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: Strings.customerGroup,
                    floatingLabelBehavior: FloatingLabelBehavior.never,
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
                selectedItem: Strings.secondarycustomers,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            InkWell(
              onTap: () {
                _selectMonth(context);
              },
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 15),
                width: MediaQuery.of(context).size.width,
                height: 45,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: Colors.grey.shade400)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 20, top: 10),
                          child: Text(
                            month_Controller.isEmpty
                                ? "Date"
                                : month_Controller,
                            style: TextStyle(
                                fontFamily: 'Poppins-Regular',
                                fontSize: 13,
                                color: Colors.grey.shade800,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                        onPressed: () {
                          _selectMonth(context);
                        },
                        icon: Icon(
                          Icons.calendar_today_outlined,
                          color: Colors.grey.shade700,
                        ))
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              width: double.infinity,
              height: 45,
              margin: EdgeInsets.only(left: 15, right: 15),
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
                items: ["Grain N Grace", "Grain N Grace1", "Grain N Grace 3"],
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: Strings.customerGroup,
                    floatingLabelBehavior: FloatingLabelBehavior.never,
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
                selectedItem: Strings.itemName,
              ),
            ),
            RadioGroup(),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 15),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: Colors.grey.shade400,
                  )),
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: TextField(
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: Strings.feedback,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  width: 170,
                  height: 37,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Color(0xff554625)),
                  child: Center(
                    child: Text(
                      "ADD MORE",
                      style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 180,
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 170,
                    height: 40,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Color(0xff554625), width: 2),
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
                  Container(
                    width: 170,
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
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class RadioGroup extends StatefulWidget {
  @override
  RadioGroupWidget createState() => RadioGroupWidget();
}

class RadioGroupWidget extends State {
  // Default Radio Button Selected Item When App Starts.
  String radioButtonItem = 'ONE';

  // Group Value for Radio Button.
  int id = 1;

  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Radio(
                splashRadius: 1,
                value: 1,
                groupValue: id,
                onChanged: (val) {
                  setState(() {
                    radioButtonItem = 'Approved';
                    id = 1;
                  });
                },
              ),
              Text(
                ' Approved',
                style: new TextStyle(fontSize: 12.0),
              ),
              Radio(
                value: 2,
                groupValue: id,
                onChanged: (val) {
                  setState(() {
                    radioButtonItem = 'TWO';
                    id = 2;
                  });
                },
              ),
              Text(
                'Not Approved',
                style: new TextStyle(
                  fontSize: 12.0,
                ),
              ),
              Radio(
                value: 3,
                groupValue: id,
                onChanged: (val) {
                  setState(() {
                    radioButtonItem = 'THREE';
                    id = 3;
                  });
                },
              ),
              Text(
                'No Response',
                style: new TextStyle(
                  fontSize: 12.0,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
