import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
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
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      readOnly: true,
                      onTap: () {
                        _selectDateRange(context);
                      },
                      decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 35),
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
                        labelText: "Year&Month ",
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
                      controller: Year_Month_controller,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Please choose year and month";
                        }
                        return null;
                      },
                    ),
                  ),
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
                              if (formKey.currentState!.validate()) {
                                //if (startdateformat != null) {
                                selectedOrderId = "HRG-00066";
                                if (month_Controller != month_Controller) {
                                  controller.update();
                                }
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
                  // Year_Month_controller.text.isEmpty && selectedOrderId.isEmpty
                  //     ? Container()
                  //     : Expanded(
                  //         child: SfPdfViewer.network(
                  //           '${ApiConfigs.BASE_URL}${ApiEndPoints.Salaryslip}?employee_id=$employeeId&month=$month&year=$year',
                  //           headers: {
                  //             "Authorization": token,
                  //           },
                  //         ),
                  //       )
                ],
              ),
            ),
            // floatingActionButton:
            //     Year_Month_controller.text.isEmpty && selectedOrderId.isEmpty
            //         ? Container()
            //         : FloatingActionButton.extended(
            //             onPressed: () {
            //             controller.downloadPdf(
            //                         '${ApiConfigs.BASE_URL}${ApiEndPoints.Salaryslip}?employee_id=$employeeId&month=$month&year=$year',
            //                         "${selectedOrderId}$month/$year.pdf",Pdfmethods.share);
            //             },
            //             label: Icon(Icons.share),
            //           ),
          );
        });
  }
}
