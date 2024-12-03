import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';

enum Pdfmethods { download, share }

class Salaryslip extends StatefulWidget {
  const Salaryslip({super.key});

  @override
  State<Salaryslip> createState() => _SalaryslipState();
}

class _SalaryslipState extends State<Salaryslip> {
  int totalPages = 0;
  int currentPage = 0;
  final formKey = new GlobalKey<FormState>();
  String selectedOrderId = '';
  TextEditingController Year_Month_controller = TextEditingController();
  DateTime? month_Controller = DateTime.now();
  Future<void> _selectDateRange(BuildContext context) async {
    await showMonthPicker(
      context: context,
      initialDate: DateTime.now(),
    ).then((date) {
      if (date != null) {
        setState(() {
          Year_Month_controller.text = DateFormat("MMMM yyyy").format(date);
          month = DateFormat.MMMM().format(date);
          year = date.year.toString();
          print(month);
          print(year);
        });
      }
    });
  }

  String employeeId = "HRG-00066";
  String month = "";
  String year = "";
@override
void initState() {
  req_perm();
    super.initState();
  }

req_perm()async{
    await Permission.storage.request();

}

  var token;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SalesOrderController>(
        init: SalesOrderController(),
        initState: (_) {},
        didChangeDependencies: (state) async {
          state.controller?.getSalesOrderList();
          token = await getSavedObject("token");
          print(token);
          Directory directory = Directory('/storage/emulated/0/Download');
          state.controller!.filePath =
              '${directory.path}/${Year_Month_controller.text}';
          File file = File(state.controller!.filePath);
          if (file.existsSync()) {
            showToast("File already exist");
            state.controller!.filePath = file.path;
            print(state.controller!.filePath);
            print(
                "pp${"/storage/emulated/0/Download${Year_Month_controller.text}"}");
            state.controller!.update();
            return;
          }
        },
        builder: (controller) {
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
              title: const Text(
                "Salary slip",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontFamily: 'Poppins-Regular',
                    fontWeight: FontWeight.bold),
              ),
              actions: [
                InkWell(
                  onTap: () {
                    _selectDateRange(context);
                    Get.to(NotificationsListing());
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
            body: Form(
              key: formKey,
              child: SafeArea(
                child: Column(
                  children: [
                    CalendarTextFormField(
                      labelText: Strings.year,
                      onTap: () {
                         controller.pickYear(context);
                      },
                        controller:controller.yearController),
                    CalendarTextFormField(
                      labelText:Strings.month,
                        onTap: () {
                        controller.pickMonth(context);
                        },
                        controller:controller.monthController),
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                  side: BorderSide(
                                      color: colorPrimary, width: 1.3)),
                              onPressed: () {
                                // print(controller.filePath !=
                                //     "/storage/emulated/0/Download/${Year_Month_controller.text}");
                                // if (formKey.currentState!.validate()) {
                                //   controller.downloadPdf(
                                //       '${ApiConfigs.BASE_URL}${ApiEndPoints.Salaryslip}?employee_id=$employeeId&month=$month&year=$year',
                                //       "${selectedOrderId}$month/$year.pdf",Pdfmethods.download);
                                // }
                              },
                              child: Text(
                                "DOWNLOAD",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: colorPrimary,
                                        fontWeight: FontWeight.bold),
                              )),
                          SizedBox(width: 10),
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: colorPrimary),
                              onPressed: () {
                                if(controller.monthController.text.isNotEmpty&&controller.yearController.text.isNotEmpty){
                                  controller.fetchingSalarySlip();
                                }else{
                                  showToast("Both Month And Year  Must have Values");
                                }
                              },
                              child: Text(
                                "View".toUpperCase(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                              ))
                        ],
                      ),
                    ),
                    Obx(() {
                      return Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(8.0),
                          child: controller.isReady2.value
                              ? PDFView(
                            filePath: controller.filePath2.value,
                            autoSpacing: false,
                            enableSwipe: true,
                            pageSnap: true,
                            swipeHorizontal: true,
                            onRender: (pages) {
                              // Optionally, you can handle total pages if needed
                              totalPages = pages ?? 0;
                            },
                            onError: (error) {
                              print("PDF Render Error: $error");
                            },
                            onPageError: (page, error) {
                              print("Page $page Error: $error");
                            },
                            onPageChanged: (page, total) {
                              print('Page $page of $total');
                            },
                          )
                              : Center(child: CircularProgressIndicator()), // Loading state
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          );
        });
  }
}

class CalendarTextFormField extends StatelessWidget {
  const CalendarTextFormField({
    super.key,
    required this.controller,
    this.onTap,
    this.labelText,
  });

  final TextEditingController controller;
  final VoidCallback? onTap;
  final String? labelText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        readOnly: true,
        onTap: onTap, // The onTap callback is now a parameter
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 35),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          labelText: labelText, // Label text is now a parameter
          labelStyle: TextStyle(
            color: Colors.grey.shade600,
            fontFamily: 'Poppins-Regular',
            fontSize: 12,
          ),
          suffixIcon: Icon(
            Icons.calendar_today_outlined,
            color: Colors.grey.shade700,
          ),
        ),
        style: TextStyle(
          fontFamily: 'Poppins-Regular',
          fontSize: 13,
          color: Colors.grey.shade800,
          fontWeight: FontWeight.bold,
        ),
        controller: controller, // Controller is now a parameter
      ),
    );
  }
}

