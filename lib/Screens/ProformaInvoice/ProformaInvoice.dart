import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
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

class Proformainvoice extends StatefulWidget {
  const Proformainvoice({super.key});

  @override
  State<Proformainvoice> createState() => _ProformainvoiceState();
}

class _ProformainvoiceState extends State<Proformainvoice> {
  String selectedOrderId = '';
  var token;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SalesOrderController>(
      init: SalesOrderController(),
      initState: (_) {},
      didChangeDependencies: (state) async {
        state.controller?.getSalesOrderList();
        token = await getSavedObject("token");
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
          body: Column(
            children: [
              Container(
                width: double.infinity,
                height: 65,
                margin: EdgeInsets.only(top: 2.h, left: 15, right: 15),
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
                  items: controller.salesOrderList,
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      label: Text(
                        "Order Id",
                        style: TextStyle(
                            color: colorPrimary.withOpacity(0.5),
                            fontSize: 18,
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
                  onChanged: (value) {
                    setState(() {
                      selectedOrderId = "SOS23240019";
                      // selectedOrderId = value!;
                    });
                  },
                  selectedItem: selectedOrderId,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                        style: OutlinedButton.styleFrom(
                            side: BorderSide(color: colorPrimary, width: 1.3)),
                        onPressed: () {
                          // controller.downloadPdf(
                          //   ""
                          //     '${ApiConfigs.BASE_URL}${ApiEndPoints.perfomaInvoice}?docname=$selectedOrderId',
                          //     "${selectedOrderId}.pdf",
                          //     Pdfmethods.download);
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
                          setState(() {
                            selectedOrderId = "SOS23240019";
                          });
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
              // selectedOrderId.isEmpty
              //     ? Container()
              //     : Expanded(
              //         child: SfPdfViewer.network(
              //           '${ApiConfigs.BASE_URL}${ApiEndPoints.perfomaInvoice}?docname=$selectedOrderId',
              //           headers: {
              //             "Authorization": token,
              //           },
              //         ),
              //       )
            ],
          ),
          floatingActionButton: selectedOrderId.isEmpty
              ? Container()
              : FloatingActionButton.extended(
                  onPressed: () {
                    // controller.downloadPdf(
                    //     '${ApiConfigs.BASE_URL}${ApiEndPoints.perfomaInvoice}?docname=$selectedOrderId',
                    //     "${selectedOrderId}.pdf",
                    //     Pdfmethods.share);
                  },
                  label: Icon(Icons.share),
                ),
        );
      },
    );
  }
}
