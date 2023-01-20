import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Screens/NewCompetitorAnalysis/CompetitorTileList.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

class ViewCompetitorAnalysis extends StatelessWidget {
  const ViewCompetitorAnalysis({Key? key}) : super(key: key);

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
            Strings.viewCompetitorAnalysis,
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
                          "Competitor Name",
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
                    selectedItem: "Competitor A",
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                CompetitorTile(),
                SizedBox(
                  height: 10,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  width: MediaQuery.of(context).size.width,
                  height: 335,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200)),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 5,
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
                                  height: 280,
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: Strings.companyName,
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "           :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("   "),
                                          Text(
                                            "company A",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: 'Competitor Type',
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "           :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("   "),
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
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: 'competitor name',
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
                                            "competitor name",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: 'Target Market',
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "                :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("   "),
                                          Text(
                                            "market",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: 'Marketing Strategies',
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "    :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("   "),
                                          Text(
                                            "strategies",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: "product And",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text:
                                                        "                   :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                TextSpan(text: '\nServices')
                                              ])),
                                          const Text("   "),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 15),
                                            child: Text(
                                              "products",
                                              style: TextStyle(
                                                  fontFamily: "Poppins-Regular",
                                                  color: Colors.grey.shade800,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 11),
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: 'Pricing And Costs',
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "          :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold))
                                              ])),
                                          const Text("   "),
                                          Text(
                                            "price",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: "competitor product-",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "    :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                TextSpan(
                                                    text: '\nwise off-take'),
                                                TextSpan(text: '\nquantity')
                                              ])),
                                          const Text("   "),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 30),
                                            child: Text(
                                              "quantity",
                                              style: TextStyle(
                                                  fontFamily: "Poppins-Regular",
                                                  color: Colors.grey.shade800,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 11),
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          RichText(
                                              text: TextSpan(
                                                  text: "Social Media ",
                                                  style: TextStyle(
                                                      fontFamily:
                                                          "Poppins-Regular",
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 11),
                                                  children: [
                                                TextSpan(
                                                    text: "                  :",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade900,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                TextSpan(text: '\nPresence')
                                              ])),
                                          const Text("   "),
                                          Container(
                                            margin: EdgeInsets.only(bottom: 15),
                                            child: Text(
                                              "presence",
                                              style: TextStyle(
                                                  fontFamily: "Poppins-Regular",
                                                  color: Colors.grey.shade800,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 11),
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: (() {}),
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 245),
                                    width: 30,
                                    height: 40,
                                    child: Column(
                                      children: const [
                                        ImageIcon(AssetImage(
                                            "lib/Assets/Images/downcircle.png"))
                                      ],
                                    ),
                                  ),
                                ),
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
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                width: 45,
                                height: 25,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                      100,
                                    ),
                                    border:
                                        Border.all(color: Colors.grey.shade400),
                                    color: const Color(0xffEDE7D1)),
                                child: Center(
                                  child: Text(
                                    Strings.edit,
                                    style: TextStyle(
                                        fontFamily: "Poppins-Regular",
                                        fontSize: 12,
                                        color: Colors.grey.shade800),
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: 18,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => Column(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      CompetitorTile()
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
