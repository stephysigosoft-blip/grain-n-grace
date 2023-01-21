import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/Expense/CustomExpenseList.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/GradientButton.dart';

class Expense extends StatefulWidget {
  const Expense({Key? key}) : super(key: key);

  @override
  State<Expense> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<Expense> {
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
            Strings.expense,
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
                CustomExpenseList(),
                SizedBox(
                  height: 10,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  width: MediaQuery.of(context).size.width,
                  height: 370,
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
                                  height: 340,
                                  child: Column(
                                    children: [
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
                                          const Text("   "),
                                          Text(
                                            "Employee A",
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
                                                  text: Strings.hq,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                                  :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "Oauris Non Tortor",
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
                                                  text: Strings.designation,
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
                                            Strings.designation,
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
                                                  text: "From",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                              :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "01 July 2022",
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
                                                  text: "To",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                                   :",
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
                                                  text: "Town",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                              :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "Town",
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
                                                  text:
                                                      Strings.distributor_name,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "        :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "Distributor Name",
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
                                                  text: "Mode",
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
                                            "2",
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
                                                  text: "KM",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                                  :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            "km",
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
                                                  text: "Fares",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                              :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            Strings.fare,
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
                                                  text: Strings.da,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                                   :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("    "),
                                          Text(
                                            Strings.da,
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
                                                  text: Strings.hotalbill,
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
                                            "₹1000",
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
                                                  text: "Total",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                                :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("   "),
                                          Text(
                                            "₹1000",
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
                      CustomExpenseList(),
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
