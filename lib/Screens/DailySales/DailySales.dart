import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/ReportController.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../../Utils/Utils.dart';
import '../Notifications/NotificationsListing.dart';
import '../Pdf Viewer/PdfViewer.dart';
import '../Widgets/GradientButton.dart';
import 'ItemDailySale.dart';

class DailySales extends StatefulWidget {
  const DailySales({Key? key}) : super(key: key);

  @override
  State<DailySales> createState() => _DailySalesState();
}

class _DailySalesState extends State<DailySales> {
  bool visible = true;
  bool loading = true;

  String month = '';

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
            title: const Text(
              Strings.dailySales,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Poppins-Regular',
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              InkWell(
                onTap: () {
                  Get.to(const NotificationsListing());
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
          body: GetBuilder<ReportController>(
            init: ReportController(),
            initState: (_) {},
            didChangeDependencies: (state) async {
              await Get.put(HelperContrller()).getDistributors().then(
                  (value) => state.controller?.customerName.addAll(value));
              await Get.put(HelperContrller()).getItemName().then(
                  (value) => state.controller?.itemNameList.addAll(value));
            },
            builder: (controller) {
              return SingleChildScrollView(
                  child: Container(
                margin: const EdgeInsets.all(15),
                color: bgGray,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                              width: double.infinity,
                              height: 45,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(100),
                                  border:
                                      Border.all(color: Colors.grey.shade400)),
                              child: SizedBox(
                                child: TextFormField(
                                  readOnly: true,
                                  onTap: () async {
                                    controller.fromDate =
                                        await controller.selectMonth(context);
                                    controller.fromDateController.text =
                                        DateFormat('dd MMM yyyy').format(
                                            DateTime.tryParse(
                                                controller.fromDate)!);
                                  },
                                  controller: controller.fromDateController,
                                  decoration: InputDecoration(
                                      border: InputBorder.none,
                                      contentPadding: const EdgeInsets.only(
                                          left: 15, top: 8, bottom: 8),
                                      label: Text(
                                        Strings.fromdate,
                                        style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontFamily: 'Poppins-Regular',
                                            fontSize: 14),
                                      ),
                                      suffixIcon: Icon(
                                        Icons.calendar_today_outlined,
                                        color: Colors.grey.shade700,
                                      )),
                                ),
                              )),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Container(
                              height: 45,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(100),
                                  border:
                                      Border.all(color: Colors.grey.shade400)),
                              child: SizedBox(
                                child: TextFormField(
                                  readOnly: true,
                                  onTap: () async {
                                    controller.toData =
                                        await controller.selectMonth(context);
                                    controller.toDateController.text =
                                        DateFormat('dd MMM yyyy').format(
                                            DateTime.tryParse(
                                                controller.toData)!);
                                  },
                                  controller: controller.toDateController,
                                  decoration: InputDecoration(
                                      border: InputBorder.none,
                                      contentPadding: const EdgeInsets.only(
                                          left: 15, top: 8, bottom: 8),
                                      label: Text(
                                        Strings.todate,
                                        style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontFamily: 'Poppins-Regular',
                                            fontSize: 14),
                                      ),
                                      suffixIcon: Icon(
                                        Icons.calendar_today_outlined,
                                        color: Colors.grey.shade700,
                                      )),
                                ),
                              )),
                        )
                      ],
                    ),
                    Container(
                      width: double.infinity,
                      height: 60,
                      margin: EdgeInsets.only(top: 2.h, bottom: 15),
                      padding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                      ),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)),
                      child: DropdownSearch<String>(
                        popupProps: const PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                          // textStyle: TextStyle(
                          //     color: colorPrimary.withOpacity(0.5),
                          //     fontSize: 12,
                          //     fontFamily: 'Poppins-Regular',
                          //     fontWeight: FontWeight.bold),
                        ),
                        items: controller.customerName,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            label: Text(
                              Strings.customerName,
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
                        onChanged: (value) {
                          controller.customer = value!;
                        },
                        selectedItem: controller.customer.isEmpty
                            ? null
                            : controller.customer,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 60,
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                      ),
                      // margin: EdgeInsets.only(bottom:
                      // 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)),
                      child: DropdownSearch<String>(
                        popupProps: const PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                          // textStyle: TextStyle(
                          //     color: colorPrimary.withOpacity(0.5),
                          //     fontSize: 12,
                          //     fontFamily: 'Poppins-Regular',
                          //     fontWeight: FontWeight.bold),
                        ),
                        items: controller.itemNameList,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            label: Text(
                              Strings.item_name,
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
                        onChanged: (value) {
                          controller.itemName = value!;
                        },
                        selectedItem: controller.itemName.isEmpty
                            ? null
                            : controller.itemName,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          alignment: Alignment.topRight,
                          margin: const EdgeInsets.only(right: 10),
                          child: InkWell(
                            onTap: () async {
                              var data = await controller.downloadPdf(
                                  controller.dailySalesList,
                                  title: <String>[
                                    'Item Code',
                                    'Item Name',
                                    'Quantity',
                                  ]);
                              if (data.isNotEmpty) {
                                Get.to(() => PdfPreviewPage(
                                      title: "Todays Visit",
                                      dataList: data,
                                    ));
                              } else {
                                showToast("Error creating pdf");
                              }
                            },
                            overlayColor:
                                MaterialStateProperty.all(Colors.grey),
                            child: Container(
                              width: 130,
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                    color: const Color(0xff554625), width: 2),
                              ),
                              child: const Center(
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
                          child: GradientButton(
                              height: 45,
                              width: 130,
                              onPressed: () {
                                controller.viewDailySalesOrder();
                              },
                              borderRadius: BorderRadius.circular(80),
                              child: Text(Strings.view.toUpperCase(),
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.w600))),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Obx(
                      () => controller.isLoading.value
                          ? SizedBox(
                              height: MediaQuery.of(context).size.height / 2,
                              child: const Center(
                                  child: CircularProgressIndicator()))
                          : controller.dailySalesList.isEmpty
                              ? Container(
                                  alignment: Alignment.center,
                                  margin: const EdgeInsets.all(15),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        alignment: Alignment.center,
                                        margin: const EdgeInsets.only(
                                            bottom: 50, left: 40, right: 40),
                                        child: Image.asset(
                                          "lib/Assets/Images/nodata.png",
                                        ),
                                      ),
                                      Container(
                                        alignment: Alignment.center,
                                        child: Column(
                                          children: const [
                                            Text(
                                              "No Data Found",
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 22,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Poppins-Regular',
                                              ),
                                            ),
                                            SizedBox(
                                              height: 20,
                                            ),
                                            Text(
                                              "There is no data to show",
                                              style: TextStyle(
                                                  fontFamily: 'Poppins-Regular',
                                                  fontSize: 16,
                                                  color: Colors.black,
                                                  fontWeight:
                                                      FontWeight.normal),
                                            ),
                                            SizedBox(
                                              height: 3,
                                            ),
                                            Text(
                                              "you right now.",
                                              style: TextStyle(
                                                  fontFamily: 'Poppins-Regular',
                                                  fontSize: 16,
                                                  color: Colors.black,
                                                  fontWeight:
                                                      FontWeight.normal),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ))
                              : ListView.builder(
                                  itemCount: controller.dailySalesList.length,
                                  shrinkWrap: true,
                                  physics: const BouncingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return ItemDailySale(
                                      data: controller.dailySalesList[index],
                                    );
                                  },
                                ),
                    )
                  ],
                ),
              ));
            },
          ));
    });
  }
}
