import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/Leave/CustomLeaveLists.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/GradientButton.dart';

class Leave extends StatefulWidget {
  const Leave({Key? key}) : super(key: key);

  @override
  State<Leave> createState() => _LeaveState();
}

class _LeaveState extends State<Leave> {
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
            Strings.leaves,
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
        backgroundColor: bgGray,
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 15,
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
                                border:
                                    Border.all(color: Colors.grey.shade400)),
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
                                border:
                                    Border.all(color: Colors.grey.shade400)),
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
                  height: 60,
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  padding: EdgeInsets.only(
                    left: 25,
                    right: 10,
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
                          "Leave Type",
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
                        'lib/Assets/Images/Vector.png',
                        height: 14,
                        width: 14,
                        color: Colors.grey.shade900,
                      ),
                    ),
                    onChanged: print,
                    selectedItem: "Casual Leave",
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      alignment: Alignment.topRight,
                      margin: EdgeInsets.only(right: 10),
                      child: InkWell(
                        onTap: () {},
                        overlayColor: MaterialStateProperty.all(Colors.grey),
                        child: Container(
                          width: 155,
                          height: 35,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            border:
                                Border.all(color: Color(0xff554625), width: 1),
                          ),
                          child: Center(
                            child: Text(
                              Strings.download,
                              style: TextStyle(
                                  fontFamily: "Poppins-Regular",
                                  color: Color(0xff554625),
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      alignment: Alignment.topRight,
                      margin: EdgeInsets.only(right: 15),
                      child: GradientButton(
                          height: 35,
                          width: 120,
                          onPressed: () {
                            /* Navigator.push(
                        context, MaterialPageRoute(builder: (context) => Home()));*/
                          },
                          borderRadius: BorderRadius.circular(80),
                          child: Text(Strings.view.toUpperCase(),
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontFamily: 'Poppins-Regular',
                                  fontWeight: FontWeight.w600))),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                CustomleaveLists(),
                SizedBox(
                  height: 10,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  width: MediaQuery.of(context).size.width,
                  height: 235,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200)),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 310,
                                  height: 210,
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: Strings.series,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                             :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("   "),
                                          Text(
                                            "23156",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: Strings.employeeid,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "                 :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "313",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: Strings.employeename,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "         :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "employee a",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: Strings.leavetype,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                    :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "Type A",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: Strings.fromdate,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                    :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "01 july 2022",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: Strings.todate,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                         :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "06 july 2022",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: Strings.status,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                             :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "status",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: "Total Leave Days",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "         :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "2",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: (() {}),
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 170),
                                    width: 30,
                                    height: 40,
                                    child: Column(
                                      children: const [
                                        ImageIcon(AssetImage(
                                            "lib/Assets/Images/downcircle.png"))
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          DottedLine(
                            direction: Axis.horizontal,
                            lineLength: double.infinity,
                            lineThickness: 1.1,
                            dashLength: 4.0,
                            dashColor: const Color(0xffAD8D14).withOpacity(.5),
                            dashRadius: 0.0,
                            dashGapLength: 4.0,
                            dashGapRadius: 0.0,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 18,
                  itemBuilder: (context, index) => Column(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      CustomleaveLists(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
