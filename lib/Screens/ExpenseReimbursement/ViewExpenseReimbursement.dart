// ignore_for_file: prefer_const_constructors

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
import 'ItemExpense.dart';

class ViewExpenseReimbursement extends StatefulWidget {
  const ViewExpenseReimbursement({Key? key}) : super(key: key);

  @override
  State<ViewExpenseReimbursement> createState() =>
      _ViewExpenseReimbursementState();
}

class _ViewExpenseReimbursementState extends State<ViewExpenseReimbursement> {
  bool visible = true;
  String month_Controller = "Jan 2023";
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
      setState(() {
        month = DateFormat('yyyy-MM').format(d);
        // _dateOfRegistration = new DateFormat.yMMMMd("en_US").format(d);
        month_Controller = DateFormat('MMM yyyy').format(d);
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
              Strings.view_expense,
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
                InkWell(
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
                                Strings.month,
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
                SizedBox(
                  height: 10,
                ),
                Align(
                  alignment: Alignment.topRight,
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
                SizedBox(
                  height: 10,
                ),
                ListView.builder(
                  itemCount: 4,
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return ItemExpense();
                  },
                ),
              ],
            ),
          )));
    });
  }
}
