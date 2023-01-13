// ignore_for_file: prefer_const_constructors

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import 'CustomerExpansionTileCustom.dart';


class CustomerLists extends StatefulWidget {
  const CustomerLists({Key? key}) : super(key: key);

  @override
  State<CustomerLists> createState() => _CustomerListsState();
}

class _CustomerListsState extends State<CustomerLists> {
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
                Navigator.of(context).pop(true);
              },
              child: const Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
              ),
            ),
            title: Text(
              Strings.customerlist,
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
                    builder: (context) => NotificationsListing(),
                  ));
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
          body: Container(
            color: bgGray,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 10,
                ),

                Container(
                  width: double.infinity,
                  height: 60,
                  margin: EdgeInsets.only(
                      top: 1.h, left: 15, right: 15, bottom: 15),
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
                      "Distributor A",
                      "Distributor B",
                      "Distributor C",
                      'Distributor D'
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
                          width: 175,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            border:
                            Border.all(color: Color(0xff554625), width: 2),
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
                          height: 45,
                          width: 130,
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
                            final DateFormat formatter =
                            DateFormat('dd MMM yyy');
                            // final String bookingDateFormated =
                            // formatter.format(previousPrescriptionsList[index].createdAt);
                            return CustomerExpansionTileCustom(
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
                                            CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 1,
                                                child: Text(
                                                    Strings.territory,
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
                                                flex: 1,
                                                child: Text(
                                                    "Territory A",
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
                                                    Strings.primaryAddress,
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
                                                flex: 1,
                                                child: Text("Address",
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
                                                    Strings.primaryphonenumber,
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
                                                flex: 1,
                                                child: Text("1234567890",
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
                                          height:15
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
                                                    Strings.customerName,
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
                                                flex: 1,
                                                child: Text("Name",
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
                                                    Strings.shopAddress,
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
                                                flex: 1,
                                                child: Text("Address",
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
                                        SizedBox(height: 15,),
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
                                                    Strings.phonenumber,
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
                                                flex: 1,
                                                child: Text("1234567890",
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
                                          height:15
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
                                                    Strings.location,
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
                                                flex: 1,
                                                child: Text("Location",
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
                                        SizedBox(height: 15,),
                                        MySeparator(
                                          color: lineColor,
                                          height: 1,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                                title: Container(
                                    child: Column(
                                      // crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Container(
                                          padding: EdgeInsets.only(
                                              left: 10, right: 10, bottom: 0),
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceBetween,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 4,
                                                child: Text(Strings.distributor_name,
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
                                                child: Text("Distributor A",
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
                                          height: 10,
                                        ),
                                        Container(
                                          padding: EdgeInsets.only(
                                              left: 10, right: 10, bottom: 0),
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
                                                    Strings.customer_group,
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
                                                child: Text("Group A",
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
          ));
    });
  }
}
