import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/Pdf%20Viewer/PdfViewer.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Controllers/AttendanceController.dart';
import '../../Resource/colors.dart';

import '../Notifications/NotificationsListing.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import 'ItemMonthlySale.dart';

class MonthlyAttendance extends StatefulWidget {
  const MonthlyAttendance({Key? key}) : super(key: key);

  @override
  State<MonthlyAttendance> createState() => _MonthlyAttendanceState();
}

class _MonthlyAttendanceState extends State<MonthlyAttendance> {
  AttendanceController attendanceController = Get.put(AttendanceController());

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
                Get.back();
              },
              child: const Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
              ),
            ),
            title: Text(
              Strings.monthlyAttendance,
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
          body: Obx(() => attendanceController.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(
                    color: colorPrimary,
                  ),
                )
              : SingleChildScrollView(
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            alignment: Alignment.topRight,
                            margin: EdgeInsets.only(right: 10),
                            child: InkWell(
                              onTap: () async {
                                  var data = await attendanceController.downloadPdf(
                                    attendanceController.dailySalesList,
                                    title: <String>[
                                      'Item Code',
                                      'Item Name',
                                      'Quantity',
                                    ]);
                                if (data.isNotEmpty) {
                                  Get.to(() => PdfPreviewPage(
                                        title: "Daily Sales",
                                        dataList: data,
                                      ));
                                } else {
                                  showToast("Error creating pdf");
                                }
                              },
                              overlayColor:
                                  MaterialStateProperty.all(Colors.grey),
                              child: Container(
                                width: 175,
                                height: 45,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                      color: Color(0xff554625), width: 2),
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
                                onPressed: () async {
                                  await attendanceController.getattendence(month);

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
                        itemCount: attendanceController.attendlist.length,
                        shrinkWrap: true,
                        physics: BouncingScrollPhysics(),
                        itemBuilder: (context, i) {
                          return ItemMonthlySale(
                              status: attendanceController.attendlist[i].status,
                              date: DateFormat('dd MMM yyyy').format(
                                attendanceController
                                    .attendlist[i].attendanceDate,
                              ));
                        },
                      ),
                    ],
                  ),
                ))));
    });
  }
}
