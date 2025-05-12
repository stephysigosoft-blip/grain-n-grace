import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/ReportController.dart';
import 'package:grain_n_grace/Model/AttendanceModel.dart';
import 'package:grain_n_grace/Screens/Pdf%20Viewer/PdfViewer.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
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
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    Get.put(HelperContrller()).fetchEmployee().then(
            (value) => reportController.employeeList.addAll(value));

    scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      // limit = 10;
      Get.find<AttendanceController>().itemCount =
          Get.find<AttendanceController>().itemCount + 10;
      Get.find<AttendanceController>().startCount =
          Get.find<AttendanceController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<AttendanceController>().loadMore(true);
      List<Datum> data = await Get.find<AttendanceController>().getattendence(
          startdateformat == null ? month_Controller : startdateformat);
      List<Datum> routeList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          routeList.add(e);
        }
        Get.find<AttendanceController>().attendlist.addAll(routeList);
        Get.find<AttendanceController>().update();
      }
      print(
          'array length:${Get.find<AttendanceController>().attendlist.length}');
      Get.find<AttendanceController>().loadMore(false);
      Get.find<AttendanceController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

  AttendanceController attendanceController = Get.put(AttendanceController());
  ReportController reportController = Get.put(ReportController());

  bool visible = true;
  DateTime? month_Controller = DateTime.now();
  String formattedEndDate = "";
  String formattedStartDate = "";
  String enddateformat = "";
  bool loading = true;
  DateTime? startdateformat;

  Future<void> _selectDateRange(BuildContext context) async {
    await showMonthPicker(
      context: context,
      initialDate: DateTime.now(),
    ).then((date) {
      if (date != null) {
        setState(() {
          startdateformat = date;
        });
      }
    });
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
          body: Obx(() {
            return Container(
                margin: EdgeInsets.all(15),
                color: bgGray,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownSearch<Employee>(
                        popupProps: PopupProps.menu(
                          showSelectedItems: false,
                          showSearchBox: true,
                          searchDelay: Duration(microseconds: 500),
                        ),
                        items: reportController.employeeList,
                        itemAsString: (Employee employee) {
                          return employee.customerName;
                        },
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(80)),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(80)),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(80)),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(80)),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(80)),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                            ),
                            hintText: Strings.employee,
                            label: RichText(
                              text: TextSpan(
                                style: const TextStyle(color: Colors.black),
                                text: Strings.employee,
                                children: [],
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical:
                                    15), // Adjusted padding to match InkWell height
                          ),
                        ),
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        dropdownButtonProps: DropdownButtonProps(
                          icon: Image.asset(
                            'lib/Assets/Images/upanddownarrow.png',
                            height: 14,
                            width: 14,
                            color: Colors.grey.shade900,
                          ),
                        ),
                        validator: (value) {
                          if (value == null) {
                            return "Enter ${Strings.employee}";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      InkWell(
                        onTap: () {
                          _selectDateRange(context);
                        },
                        child: Container(
                          width: double.infinity,
                          height:
                              53, // Same height as DropdownSearch's adjusted height
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(color: Colors.grey.shade400),
                          ),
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
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 15),
                                    child: Text(
                                      startdateformat == null
                                          ? DateFormat("MMMM yyyy")
                                              .format(month_Controller!)
                                          : DateFormat("MMMM yyyy")
                                              .format(startdateformat!),
                                      style: TextStyle(
                                        fontFamily: 'Poppins-Regular',
                                        fontSize: 13,
                                        color: Colors.grey.shade800,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              IconButton(
                                onPressed: () {
                                  _selectDateRange(context);
                                },
                                icon: Icon(
                                  Icons.calendar_today_outlined,
                                  color: Colors.grey.shade700,
                                ),
                              ),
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
                                var data = await reportController.downloadPdf(
                                    attendanceController.attendlist,
                                    title: <String>[
                                      'Date',
                                      'Attendance',
                                    ]);
                                if (data.isNotEmpty) {
                                  Get.to(() => PdfPreviewPage(
                                        title: "Monthly Attendance",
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
                                  attendanceController.itemCount = 10;
                                  attendanceController.startCount = 0;
                                  attendanceController.attendlist.clear();
                                  await attendanceController
                                      .viewSMonthlyAttendance(
                                          startdateformat == null
                                              ? month_Controller
                                              : startdateformat);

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
                      Expanded(
                        child: attendanceController.isLoading.value
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: colorPrimary,
                                ),
                              )
                            : SingleChildScrollView(
                                controller: scrollController,
                                child: attendanceController.attendlist.length ==
                                        0
                                    ? NoDataWidget()
                                    : Column(
                                        children: [
                                          ListView.builder(
                                              shrinkWrap: true,
                                              physics:
                                                  NeverScrollableScrollPhysics(),
                                              itemCount: attendanceController
                                                  .attendlist.length,
                                              itemBuilder: (context, i) {
                                                return ItemMonthlySale(
                                                    status: attendanceController
                                                        .attendlist[i].status,
                                                    date: DateFormat(
                                                            'dd MMM yyyy')
                                                        .format(
                                                      attendanceController
                                                          .attendlist[i]
                                                          .attendanceDate,
                                                    ));
                                              }),
                                          attendanceController.loadMore.value
                                              ? const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                )
                                              : SizedBox()
                                        ],
                                      ),
                              ),
                      )
                    ]));
          }));
    });
  }
}
