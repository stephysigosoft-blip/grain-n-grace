import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/LeaveController.dart';
import 'package:grain_n_grace/Model/LeaveApplicationModel.dart';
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
  final formKey = GlobalKey<FormState>();
  ScrollController scrollController = ScrollController();

  late final HelperContrller helperController;

  @override
  void initState() {
    super.initState();
    scrollController.addListener(scrollControllerAction);
    helperController = Get.put(HelperContrller());
    helperController.fetchEmployee().then((value) {
      if (value.isNotEmpty) {
        leaveController.employeeList.addAll(value);
      }
    });
  }



  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      // limit = 10;
      Get.find<LeaveController>().itemCount =
          Get.find<LeaveController>().itemCount + 10;
      Get.find<LeaveController>().startCount =
          Get.find<LeaveController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<LeaveController>().loadMore(true);
      List<Datum> data =
          await Get.find<LeaveController>().getLeaveApplication();
      List<Datum> routeList = [];
      if (data.isNotEmpty) {
        for (var e in data) {
          routeList.add(e);
        }
        Get.find<LeaveController>().leaveapplicationlist.addAll(routeList);
        Get.find<LeaveController>().update();
      }
      print(
          'array length:${Get.find<LeaveController>().leaveapplicationlist.length}');
      Get.find<LeaveController>().loadMore(false);
      Get.find<LeaveController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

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
                    : Form(
                        key: formKey,
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                    Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: DropdownSearch<Employee>(
                                      popupProps: PopupProps.menu(
                                        showSearchBox: true,
                                        // textStyle: TextStyle(
                                        //     color: colorPrimary.withOpacity(0.5),
                                        //     fontSize: 12,
                                        //     fontFamily: 'Poppins-Regular',
                                        //     fontWeight: FontWeight.bold),
                                      ),
                                      items: leaveController.employeeList,
                                    itemAsString: (Employee employee) {
                                      return employee.customerName;
                                    },
                                      dropdownDecoratorProps:
                                          DropDownDecoratorProps(
                                        dropdownSearchDecoration:
                                            InputDecoration(
                                          fillColor: Colors.white,
                                          filled: true,
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          label: Text(
                                            'Employee',
                                            style: TextStyle(
                                                color: colorPrimary
                                                    .withOpacity(0.5),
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
                                      autoValidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (value) {
                                        if (value == null) {
                                          return "Please select a leave type";
                                        }
                                        return null;
                                      },
                                      onChanged: (Value) {
                                        if(Value!=null){
                                          leaveController.employeeName =
                                              Value;
                                          leaveController.employee = Value.customerName;
                                        }
                                      },
                                      selectedItem:
                                          leaveController.employeeName==null
                                              ? null
                                              : leaveController.employeeName
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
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
                                      items: leaveController.leavetypelist,
                                      dropdownDecoratorProps:
                                          DropDownDecoratorProps(
                                        dropdownSearchDecoration:
                                            InputDecoration(
                                          fillColor: Colors.white,
                                          filled: true,
                                          border: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(80)),
                                                  borderSide: BorderSide(
                                                      color: Colors
                                                          .grey.shade300)),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(80)),
                                              borderSide: BorderSide(
                                                  color: Colors.grey.shade300)),
                                          label: Text(
                                            'Leave type',
                                            style: TextStyle(
                                                color: colorPrimary
                                                    .withOpacity(0.5),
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
                                      autoValidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      validator: (value) {
                                        if (value == null) {
                                          return "Please select a leave type";
                                        }
                                        return null;
                                      },
                                      onChanged: (Value) {
                                        leaveController.leavetype = Value!;
                                      },
                                      selectedItem:
                                          leaveController.leavetype.isEmpty
                                              ? null
                                              : leaveController.leavetype),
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
                                            if (formKey.currentState!
                                                .validate()) {
                                              leaveController
                                                  .leaveapplicationlist
                                                  .clear();
                                              await leaveController
                                                  .viewleaveapplication();
                                            }
                                          },
                                          overlayColor:
                                              MaterialStateProperty.all(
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
                                SingleChildScrollView(
                                  controller: scrollController,
                                  child: leaveController
                                          .leaveapplicationlist.isEmpty
                                      ? NoDataWidget()
                                      : ListView.builder(
                                          itemCount: leaveController
                                              .leaveapplicationlist.length,
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          itemBuilder: (context, i) {
                                            return CustomDetails(
                                              data: leaveController
                                                  .leaveapplicationlist[i],
                                            );
                                          }),
                                ),
                                leaveController.loadMore.value
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : SizedBox()
                              ],
                            ),
                          ),
                        ),
                      ),
              ),
            ));
  }
}
