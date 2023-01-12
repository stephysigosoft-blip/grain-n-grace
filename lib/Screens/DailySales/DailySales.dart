import 'package:dotted_line/dotted_line.dart';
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
import 'ItemDailySale.dart';

class DailySales extends StatefulWidget {
  const DailySales({Key? key}) : super(key: key);

  @override
  State<DailySales> createState() => _DailySalesState();
}

class _DailySalesState extends State<DailySales> {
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
  void initState() {
    super.initState();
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
              Strings.dailySales,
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
          body: SingleChildScrollView(
              child: Container(
            margin: EdgeInsets.all(15),
            color: bgGray,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          _selectMonth(context);
                        },
                        child: Container(
                          width: double.infinity,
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
                                    padding: const EdgeInsets.only(left: 15),
                                    child: Text(
                                      Strings.fromdate,
                                      style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontFamily: 'Poppins-Regular',
                                          fontSize: 12),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 15),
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
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          _selectMonth(context);
                        },
                        child: Container(
                          width: double.infinity,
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
                                    padding: const EdgeInsets.only(left: 15),
                                    child: Text(
                                      Strings.todate,
                                      style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontFamily: 'Poppins-Regular',
                                          fontSize: 12),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 15),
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
                Container(
                  width: double.infinity,
                  height: 60,
                  margin: EdgeInsets.only(top: 2.h, bottom: 15),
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
                      "Customer A",
                      "Customer B",
                      "Customer C",
                      'Customer D'
                    ],
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
                        label: Text(
                          Strings.customerName,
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
                    selectedItem: "Customer A",
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 60,
                  margin: EdgeInsets.only(bottom: 15),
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
                    items: ["Item A", "Item B", "Item C", 'Item D'],
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        border: InputBorder.none,
                        label: Text(
                          Strings.item_name,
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
                    selectedItem: "Item A",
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
                SizedBox(
                  height: 10,
                ),
                ListView.builder(
                  itemCount: 4,
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return ItemDailySale();
                  },
                ),
              ],
            ),
          )));
    });
  }
}
