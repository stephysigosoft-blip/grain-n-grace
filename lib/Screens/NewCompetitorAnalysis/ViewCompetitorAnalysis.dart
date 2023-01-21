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

import '../PrimaryCustomer/Person.dart';
import '../Widgets/MySeperator.dart';

import '../Notifications/NotificationsListing.dart';

class ViewCompetitorAnalysis extends StatefulWidget {
  const ViewCompetitorAnalysis({Key? key}) : super(key: key);

  @override
  State<ViewCompetitorAnalysis> createState() => _ViewCompetitorAnalysisState();
}

class _ViewCompetitorAnalysisState extends State<ViewCompetitorAnalysis> {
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
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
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
                                              fontFamily: 'Poppins-Regular',
                                              fontSize: 16,
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        const SizedBox(
                                          height: 3,
                                        ),
                                        Text(
                                          "you right now.",
                                          style: TextStyle(
                                              fontFamily: 'Poppins-Regular',
                                              fontSize: 16,
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal),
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
                              itemBuilder: (BuildContext context, int index) {
                                // List<Images> prescriptions =
                                //     previousPrescriptionsList[index].images;
                                // if (persons[index].id == "") {
                                //   visible = false;
                                // } else {
                                //   visible = true;
                                // }

                                // final String bookingDateFormated =
                                // formatter.format(previousPrescriptionsList[index].createdAt);
                                return ViewCompetitorExpansionTileCustom(
                                    headerBackgroundColor: Colors.white,
                                    iconColor: Colors.black,
                                    // ignore: sort_child_properties_last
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text(
                                                        "competitor name",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("competitor A",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.bold,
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text(
                                                        "competitive advantage",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("advantage",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.bold,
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text(
                                                        Strings.target +
                                                            " Market",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("market",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.bold,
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text(
                                                        "Marketing Strategies",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("strategies",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.bold,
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text(
                                                        "Product And Services",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("products",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.bold,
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text(
                                                        "Pricing And Costs",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("price",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.bold,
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text(
                                                        "competitor product-wise off-take quantity",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("quantity",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(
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
                                                    flex: 1,
                                                    child: Text(
                                                        "Social Media Presence",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .grey.shade600,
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
                                                              FontWeight.normal,
                                                          fontFamily:
                                                              "Poppins-Regular")),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Text("presence",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontFamily:
                                                                "Poppins-Regular")),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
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
                                                    margin: EdgeInsets.only(
                                                        top: 10, bottom: 0),
                                                    // width: double.infinity,
                                                    alignment:
                                                        Alignment.centerRight,
                                                    decoration: BoxDecoration(
                                                        color: colorPrimary,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(30),
                                                        border: Border.all(
                                                            color:
                                                                colorPrimary)),
                                                    child: TextButton(
                                                        child: Text(Strings.edit,
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                fontSize: 11,
                                                                color:
                                                                    colorPrimary,
                                                                fontFamily:
                                                                    'Poppins-Regular',
                                                                fontWeight: FontWeight
                                                                    .normal)),
                                                        style: ButtonStyle(
                                                            backgroundColor:
                                                                MaterialStateProperty.all<Color>(
                                                                    lightprimaryColor),
                                                            // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                                            foregroundColor:
                                                                MaterialStateProperty.all<Color>(
                                                                    colorPrimary),
                                                            fixedSize: MaterialStateProperty.all(
                                                                const Size(
                                                                    70, 30)),
                                                            shape: MaterialStateProperty.all<
                                                                    RoundedRectangleBorder>(
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          30.0),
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
                                              left: 10, right: 10, bottom: 0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 4,
                                                child: Text(Strings.companyName,
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade600,
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontFamily:
                                                            "Poppins-Regular")),
                                              ),
                                              Text(" : ",
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontFamily:
                                                          "Poppins-Regular")),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text("company A",
                                                    textAlign: TextAlign.start,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                              left: 10, right: 10, bottom: 0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 4,
                                                child: Text("Competitor Type",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade600,
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontFamily:
                                                            "Poppins-Regular")),
                                              ),
                                              Text(" : ",
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontFamily:
                                                          "Poppins-Regular")),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text("Type B",
                                                    textAlign: TextAlign.start,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.bold,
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
        ),
      ),
    );
  }
}
