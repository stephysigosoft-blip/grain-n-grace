// ignore_for_file: prefer_const_constructors

import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/ProductDemo/CustomFeedbackList.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../Notifications/NotificationsListing.dart';

class ViewProductDemoFeedBack extends StatefulWidget {
  const ViewProductDemoFeedBack({Key? key}) : super(key: key);

  @override
  State<ViewProductDemoFeedBack> createState() =>
      _ViewProductDemoFeedBackState();
}

class _ViewProductDemoFeedBackState extends State<ViewProductDemoFeedBack> {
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
              Navigator.of(context).pop(true);
            },
            child: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
          ),
          title: const Text(
            Strings.viewProductDemofeedback,
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontFamily: 'Poppins-Regular',
                fontWeight: FontWeight.bold),
          ),
          actions: [
            InkWell(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const NotificationsListing(),
                ));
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          _selectMonth(context);
                        },
                        child: Container(
                          width: 100,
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
                                    padding: const EdgeInsets.only(left: 20),
                                    child: Text(
                                      Strings.fromdate,
                                      style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontFamily: 'Poppins-Regular',
                                          fontSize: 12),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: Text(
                                      month_Controller,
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
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          _selectMonth(context);
                        },
                        child: Container(
                          width: 180,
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
                                    padding: const EdgeInsets.only(left: 20),
                                    child: Text(
                                      Strings.todate,
                                      style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontFamily: 'Poppins-Regular',
                                          fontSize: 12),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20),
                                    child: Text(
                                      month_Controller,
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
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                width: double.infinity,
                height: 65,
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
                    textStyle: TextStyle(
                        color: colorPrimary.withOpacity(0.5),
                        fontSize: 12,
                        fontFamily: 'Poppins-Regular',
                        fontWeight: FontWeight.bold),
                  ),
                  items: [
                    "Territory A",
                    "Territory B",
                    "Territory C",
                    'Territory D'
                  ],
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      border: InputBorder.none,
                      label: Text(
                        Strings.distributor_name,
                        style: TextStyle(
                            color: colorPrimary.withOpacity(0.5),
                            fontSize: 12,
                            fontFamily: 'Poppins-Regular',
                            fontWeight: FontWeight.bold),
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
                  onChanged: print,
                  selectedItem: "Distributor A",
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: ListView.builder(
                    itemBuilder: (context, index) =>
                        FeedBackExpantionTileCustom(
                            // ignore: sort_child_properties_last
                            children: [
                          Container(
                            padding:
                                EdgeInsets.only(left: 10, right: 10, bottom: 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(Strings.date,
                                      style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 13,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: "Poppins-Regular")),
                                ),
                                Text(" : ",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: "Poppins-Regular")),
                                SizedBox(
                                  width: 5,
                                ),
                                Expanded(
                                    flex: 1,
                                    child: Container(
                                      margin: EdgeInsets.only(right: 35),
                                      padding:
                                          EdgeInsets.only(top: 5, bottom: 5),
                                      decoration: BoxDecoration(
                                          // border: Border.all(
                                          color: lightgreen,
                                          // ),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(20))),
                                      child: Text(
                                          Strings.approved.toUpperCase(),
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: "Poppins-Regular")),
                                    )),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Container(
                            padding:
                                EdgeInsets.only(left: 10, right: 10, bottom: 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(Strings.itemName,
                                      style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 13,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: "Poppins-Regular")),
                                ),
                                Text(" : ",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: "Poppins-Regular")),
                                SizedBox(
                                  width: 5,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text("Item",
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "Poppins-Regular")),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            padding:
                                EdgeInsets.only(left: 10, right: 10, bottom: 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(Strings.status,
                                      style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 13,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: "Poppins-Regular")),
                                ),
                                Text(" : ",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: "Poppins-Regular")),
                                SizedBox(
                                  width: 5,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text("status",
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "Poppins-Regular")),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            padding:
                                EdgeInsets.only(left: 10, right: 10, bottom: 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(Strings.feedback,
                                      style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 13,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: "Poppins-Regular")),
                                ),
                                Text(" : ",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 13,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: "Poppins-Regular")),
                                SizedBox(
                                  width: 5,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text("feedback",
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "Poppins-Regular")),
                                ),
                              ],
                            ),
                          ),
                        ],
                            title: Container(
                                child: Column(
                              // crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, bottom: 0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 4,
                                        child: Text(Strings.primarycustomers,
                                            style: TextStyle(
                                                color: Colors.grey.shade600,
                                                fontSize: 13,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: "Poppins-Regular")),
                                      ),
                                      Text(" : ",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 13,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: "Poppins-Regular")),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Text("Customer A",
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "Poppins-Regular")),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, bottom: 0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 4,
                                        child: Text(Strings.secondarycustomers,
                                            style: TextStyle(
                                                color: Colors.grey.shade600,
                                                fontSize: 13,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: "Poppins-Regular")),
                                      ),
                                      Text(" : ",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 13,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: "Poppins-Regular")),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Text("Customer B",
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "Poppins-Regular")),
                                      ),
                                    ],
                                  ),
                                ),

                                // MySeparator(
                                //   color: lineColor,
                                //   height: 1,
                                // ),
                              ],
                            ))),
                    itemCount: 18,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
