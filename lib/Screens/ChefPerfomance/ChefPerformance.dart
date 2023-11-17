import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/ReportController.dart';
import 'package:grain_n_grace/Screens/ChefPerfomance/ChefTile.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Pdf Viewer/PdfViewer.dart';
import '../Widgets/GradientButton.dart';

class ChefPerformance extends StatefulWidget {
  @override
  State<ChefPerformance> createState() => _ChefPerformanceState();
}

class _ChefPerformanceState extends State<ChefPerformance> {
  bool visible = true;

  String month_Controller = "01 Jan 2023";

  bool loading = true;

  String month = '';

  Future<DateTime?> selectMonth(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    if (d != null) return d;
    return null;
  }

  final formKey = GlobalKey<FormState>();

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
            Strings.chefperfomence,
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
        body: GetBuilder<ReportController>(
          init: ReportController(),
          didChangeDependencies: (state) async {
            await Get.put(HelperContrller())
                .getChefName()
                .then((value) => state.controller?.chefNameList.addAll(value));
          },
          builder: (controller) {
            return Form(
              key: formKey,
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
                            child: TextFormField(
                          readOnly: true,
                          onTap: () async {
                            var data = await selectMonth(context);
                            controller.fromDateController.text =
                                DateFormat('dd MMM yyyy').format(data!);
                            controller.fromDate =
                                DateFormat('yyyy-MM-dd').format(data);
                          },
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Please enter from Date";
                            }
                            return null;
                          },
                          controller: controller.fromDateController,
                          decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              label: Text("From Date"),
                              fillColor: Colors.white,
                              filled: true,
                              suffixIcon: Icon(
                                Icons.calendar_today_outlined,
                                color: Colors.grey.shade700,
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(80),
                              )),
                        )),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                            child: TextFormField(
                          readOnly: true,
                          onTap: () async {
                            var data = await selectMonth(context);
                            controller.toDateController.text =
                                DateFormat('dd MMM yyyy').format(data!);
                            controller.toData =
                                DateFormat('yyyy-MM-dd').format(data);
                          },
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Please enter to Date";
                            }
                            return null;
                          },
                          controller: controller.toDateController,
                          decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              label: Text("To Date"),
                              fillColor: Colors.white,
                              filled: true,
                              suffixIcon: Icon(
                                Icons.calendar_today_outlined,
                                color: Colors.grey.shade700,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(80),
                              )),
                        ))
                      ],
                    ),
                  ),
                  SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    height: 65,
                    margin: EdgeInsets.only(left: 15, right: 15),
                    padding: EdgeInsets.only(
                      left: 15,
                      right: 15,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(80)),
                        border: Border.all(color: Colors.grey.shade300)),
                    child: DropdownSearch<String>(
                      popupProps: PopupProps.menu(
                        showSelectedItems: true,
                        showSearchBox: true,
                      ),
                      items: controller.chefNameList,
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        dropdownSearchDecoration: InputDecoration(
                          border: InputBorder.none,
                          label: Text(
                            Strings.chefname,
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
                      validator: (value) {
                        print(value);
                        controller.chefName = value!;
                        return null;
                      },
                      onChanged: print,
                      selectedItem: controller.chefName.isEmpty
                          ? null
                          : controller.chefName,
                    ),
                  ),
                  SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    height: 65,
                    margin: EdgeInsets.only(left: 15, right: 15),
                    padding: EdgeInsets.only(
                      left: 15,
                      right: 15,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(80)),
                        border: Border.all(color: Colors.grey.shade300)),
                    child: DropdownSearch<String>(
                      popupProps: PopupProps.menu(
                        showSelectedItems: true,
                        showSearchBox: true,
                      ),
                      items: [
                        "Approved",
                        "Not Approved",
                        "No Response",
                      ],
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        dropdownSearchDecoration: InputDecoration(
                          border: InputBorder.none,
                          label: Text(
                            Strings.feedback,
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
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        controller.feedback = value!;
                      },
                      selectedItem: controller.feedback.isEmpty
                          ? null
                          : controller.feedback,
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        alignment: Alignment.topRight,
                        margin: EdgeInsets.only(right: 10),
                        child: InkWell(
                          onTap: () async {
                            var data = await controller
                                .downloadPdf(controller.chefsList, title: [
                              "Percentage of Achievement",
                              Strings.feedback,
                              "Total Demo Done",
                              "Total Demo Scheduled"
                            ]);
                            if (data.isNotEmpty) {
                              Get.to(() => PdfPreviewPage(
                                    title: "Chef Perfomance",
                                    dataList: data,
                                  ));
                            } else {
                              showToast(Strings.pdferror);
                            }
                          },
                          overlayColor: MaterialStateProperty.all(Colors.grey),
                          child: Container(
                            width: 155,
                            height: 35,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(
                                  color: Color(0xff554625), width: 1),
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
                              if (formKey.currentState!.validate()) {
                                controller.chefsList.clear();
                                controller.itemCount = 10;
                                controller.startCount = 0;
                                controller.viewChefPerfomance();
                              }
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
                    height: 20,
                  ),
                  Obx(() => controller.isLoading.value
                      ? const Expanded(
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        )
                      : Expanded(
                          child: SingleChildScrollView(
                            child: controller.chefsList.isEmpty
                                ? NoDataWidget()
                                : ListView.separated(
                                    padding: EdgeInsets.symmetric(vertical: 10),
                                    separatorBuilder: (_, i) {
                                      return SizedBox(height: 20);
                                    },
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: controller.chefsList.length,
                                    itemBuilder: (_, i) {
                                      return ChefTile(
                                          data: controller.chefsList[i]);
                                    }),
                          ),
                        ))
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
