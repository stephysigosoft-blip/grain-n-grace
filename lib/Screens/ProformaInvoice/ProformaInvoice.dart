import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Screens/SalarySlip/SalarySlip.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:sizer/sizer.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class Proformainvoice extends StatefulWidget {
  const Proformainvoice({super.key});

  @override
  State<Proformainvoice> createState() => _ProformainvoiceState();
}

class _ProformainvoiceState extends State<Proformainvoice> {
  String selectedOrderId = '';
  int totalPages = 0;
  int currentPage = 0;
  String errorMessage = '';
  var token;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SalesOrderController>(
      init: SalesOrderController(),
      initState: (_) {},
      didChangeDependencies: (state) async {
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
              Strings.perfomainvoice,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Poppins-Regular',
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              InkWell(
                onTap: () {
                  controller.getSalesOrderList();
                  // Get.to(NotificationsListing());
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
          body:SafeArea(
            child: Column(
              children: [
                CustomTextField(
                  controller: controller.idController,
                  label: Strings.orderId,
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: colorPrimary, width: 1.3),
                        ),
                        onPressed: () {
                        controller.downloadPDF(
                            "https://gfiuat.frappe.cloud//api/method/grain_n_grace.grain_n_grace.api.document.generate_so_pdf",
                             "SOS23240019",
                            "41d023e4401bc4c",
                            "f4cfa20cfbed140"
                        );
                        },
                        child: Text(
                          "DOWNLOAD",
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(color: colorPrimary, fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(width: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: colorPrimary),
                        onPressed: () {
                          if (controller.idController.text.isNotEmpty) {
                            controller.fetchingProformaInvoice(
                                controller.idController.text,
                            );
                          } else {
                            showToast("ID Must Not Be Empty");
                          }
                        },
                        child: Text(
                          "VIEW".toUpperCase(),
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(() {
                  return Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: controller.isReady.value
                          ? PDFView(
                        filePath: controller.filePath1.value,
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
          floatingActionButton: selectedOrderId.isEmpty
              ? Container()
              : FloatingActionButton.extended(
                  onPressed: () {
                    
                  },
                  label: Icon(Icons.share),
                ),
        );
      },
    );
  }
}
