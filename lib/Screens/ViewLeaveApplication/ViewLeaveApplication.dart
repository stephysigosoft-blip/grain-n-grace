import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/LeaveController.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import 'CustomDetails.dart';

class ViewLeaveApplication extends StatefulWidget {
  const ViewLeaveApplication({Key? key}) : super(key: key);

  @override
  State<ViewLeaveApplication> createState() => _ViewLeaveApplicationState();
}

class _ViewLeaveApplicationState extends State<ViewLeaveApplication> {
  LeaveController leaveController = Get.put(LeaveController());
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
                    Get.back();
                  },
                  child: const Icon(
                    Icons.arrow_back_ios,
                    color: Colors.white,
                  ),
                ),
                title: const Text(
                  "View Leave Application",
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
              body: Obx(
                () => leaveController.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: colorPrimary,
                        ),
                      )
                    : Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              SizedBox(
                                height: 10,
                              ),
                              Container(
                                width: double.infinity,
                                height: 65,
                                margin: EdgeInsets.only(
                                    top: 1.h, left: 15, right: 15),
                                padding: EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                // margin: EdgeInsets.only(bottom:
                                // 10),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(80)),
                                    border: Border.all(
                                        color: Colors.grey.shade300)),
                                child: DropdownSearch<String>(
                                  popupProps: PopupProps.menu(
                                    showSelectedItems: true,
                                    showSearchBox: true,
                                    // textStyle: TextStyle(
                                    //     color: colorPrimary.withOpacity(0.5),
                                    //     fontSize: 12,
                                    //     fontFamily: 'Poppins-Regular',
                                    //     fontWeight: FontWeight.bold),
                                  ),
                                  items: [
                                    "Type A ",
                                    "Type B ",
                                    "Type C",
                                    'Type D'
                                  ],
                                  dropdownDecoratorProps:
                                      DropDownDecoratorProps(
                                    dropdownSearchDecoration: InputDecoration(
                                      border: InputBorder.none,
                                      label: Text(
                                        "Leave type",
                                        style: TextStyle(
                                            color:
                                                colorPrimary.withOpacity(0.5),
                                            fontSize: 12,
                                            fontFamily: 'Poppins-Regular',
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                  dropdownButtonProps: DropdownButtonProps(
                                    icon: Image.asset(
                                      'lib/Assets/Images/downarrow.png',
                                      height: 14,
                                      width: 14,
                                      color: Colors.grey.shade900,
                                    ),
                                  ),
                                  onChanged: print,
                                  selectedItem: "Type A",
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 15),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    InkWell(
                                        onTap: () async {
                                          await leaveController
                                              .getLeaveApplication();
                                        },
                                        overlayColor: MaterialStateProperty.all(
                                            Colors.grey),
                                        child: Container(
                                          width: 115,
                                          height: 35,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            color: Color(0xff554625),
                                          ),
                                          child: Center(
                                              child: Text(
                                            "VIEW",
                                            style: TextStyle(
                                                fontFamily: "Poppins-Regular",
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold),
                                          )),
                                        ))
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              leaveController.leaveapplicationlist.isEmpty
                                  ? NoDataWidget()
                                  : ListView.builder(
                                      itemCount: leaveController
                                          .leaveapplicationlist.length,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, i) {
                                        return CustomDetails(
                                          fromdate: leaveController
                                              .leaveapplicationlist[i].fromDate,
                                          leavetype: leaveController
                                              .leaveapplicationlist[i]
                                              .leaveType,
                                          reason: leaveController
                                              .leaveapplicationlist[i]
                                              .description
                                              .toString(),
                                          todate: leaveController
                                              .leaveapplicationlist[i].toDate,
                                          totalleave: leaveController
                                              .leaveapplicationlist[i]
                                              .totalLeaveDays
                                              .toString(),
                                          status: leaveController
                                              .leaveapplicationlist[i].status,
                                        );
                                      }),
                            ],
                          ),
                        ),
                      ),
              ),
            ));
  }
}
