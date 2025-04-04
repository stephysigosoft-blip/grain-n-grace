import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/ReportController.dart';
import 'package:grain_n_grace/Model/DailySalesModel.dart';
import 'package:intl/intl.dart';

import '../../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../../Utils/Utils.dart';
import '../Notifications/NotificationsListing.dart';
import '../Pdf Viewer/PdfViewer.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/NoDataWidget.dart';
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
  Customer? customer;
  ScrollController scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.removeListener(scrollControllerAction);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
            scrollController.position.pixels &&
        Get.find<ReportController>().dailySalesList.isNotEmpty) {
      Get.find<ReportController>().itemCount =
          Get.find<ReportController>().itemCount + 10;
      Get.find<ReportController>().startCount =
          Get.find<ReportController>().startCount + 10;
      loadMoreItems();
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<ReportController>().loadMore(true);
      List<DailySalesData> data =
          await Get.find<ReportController>().viewDailySalesAPICall();
      if (data.isNotEmpty) {
        Get.find<ReportController>().dailySalesList.addAll(data);
        Get.find<ReportController>().update();
      }
      print(
          'array length:${Get.find<ReportController>().dailySalesList.length}');
      Get.find<ReportController>().loadMore(false);
      Get.find<ReportController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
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
            await Get.put(HelperContrller()).customerIdAndName("").then(
                (value) => state.controller?.customerNameAndId.addAll(value));
            await Get.put(HelperContrller())
                .getItemName()
                .then((value) => state.controller?.itemNameList.addAll(value));
            state.controller?.fromDate =
                DateFormat('yyyy-MM-dd').format(DateTime.now());
            state.controller?.fromDateController.text =
                DateFormat('dd MMM yyyy').format(DateTime.now());
            state.controller?.toData =
                DateFormat('yyyy-MM-dd').format(DateTime.now());
            state.controller?.toDateController.text =
                DateFormat('dd MMM yyyy').format(DateTime.now());
            state.controller?.update();
          },
          builder: (controller) {
            return controller.customerNameAndId.isEmpty ||
                    controller.itemNameList.isEmpty
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : Container(
                    color: bgGray,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 10),
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  height: 65,
                                  child: TextFormField(
                                    readOnly: true,
                                    onTap: () async {
                                      controller.fromDate =
                                          await controller.selectMonth(context);
                                      if (controller.fromDate.isNotEmpty) {
                                        controller.fromDateController.text =
                                            DateFormat('dd MMM yyyy').format(
                                                DateTime.tryParse(
                                                    controller.fromDate)!);
                                      }
                                    },
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Enter from data";
                                      }
                                      return null;
                                    },
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    controller: controller.fromDateController,
                                    decoration: InputDecoration(
                                        fillColor: Colors.white,
                                        filled: true,
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
                                        errorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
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
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: SizedBox(
                                  height: 65,
                                  child: TextFormField(
                                    readOnly: true,
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onTap: () async {
                                      controller.toData =
                                          await controller.selectMonth(context);
                                      if (controller.toData.isNotEmpty) {
                                        controller.toDateController.text =
                                            DateFormat('dd MMM yyyy').format(
                                                DateTime.tryParse(
                                                    controller.toData)!);
                                      }
                                    },
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Enter to data";
                                      }
                                      return null;
                                    },
                                    controller: controller.toDateController,
                                    decoration: InputDecoration(
                                        fillColor: Colors.white,
                                        filled: true,
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
                                        focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
                                        errorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            borderSide: BorderSide(
                                                color: Colors.grey.shade400)),
                                        contentPadding: const EdgeInsets.only(
                                            left: 15, top: 10, bottom: 10),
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
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 15),
                          SizedBox(
                            height: 80,
                            child: DropdownSearch<Customer>(
                              popupProps: const PopupProps.menu(
                                showSelectedItems: false,
                                showSearchBox: true,
                              ),
                              itemAsString: (item) => item.customerName,
                              items: controller.customerNameAndId,
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                dropdownSearchDecoration: InputDecoration(
                                  fillColor: Colors.white,
                                  filled: true,
                                  border: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  errorBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  enabledBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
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
                              autoValidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: (value) {
                                if (value == null) {
                                  return "Please select a customer";
                                }
                                return null;
                              },
                              dropdownButtonProps: DropdownButtonProps(
                                icon: Image.asset(
                                  'lib/Assets/Images/upanddownarrow.png',
                                  height: 14,
                                  width: 14,
                                  color: Colors.grey.shade900,
                                ),
                              ),
                              onChanged: (value) {
                                controller.customer = value!.customerId;
                              },
                              selectedItem: customer,
                            ),
                          ),
                          SizedBox(height: 15),
                          SizedBox(
                            height: 80,
                            child: DropdownSearch<String>(
                              popupProps: const PopupProps.menu(
                                showSelectedItems: true,
                                showSearchBox: true,
                              ),
                              items: controller.itemNameList,
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                dropdownSearchDecoration: InputDecoration(
                                  fillColor: Colors.white,
                                  filled: true,
                                  border: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  errorBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  enabledBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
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
                              autoValidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: (value) {
                                if (value == null) {
                                  return "Please select a item Name";
                                }
                                return null;
                              },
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
                                            title: "Daily Sales",
                                            dataList: data,
                                          ));
                                    } else {
                                      showToast(Strings.pdferror);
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
                                          color: const Color(0xff554625),
                                          width: 2),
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
                                      if (formKey.currentState!.validate()) {
                                        controller.itemCount = 10;
                                        controller.startCount = 0;
                                        controller.dailySalesList.clear();
                                        controller.viewDailySalesOrder();
                                      }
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
                                ? Expanded(
                                    child: const Center(
                                        child: CircularProgressIndicator()))
                                : Expanded(
                                    child: SingleChildScrollView(
                                      controller: scrollController,
                                      child: controller.dailySalesList.isEmpty
                                          ? NoDataWidget()
                                          : Column(
                                              children: [
                                                ListView.builder(
                                                  itemCount: controller
                                                      .dailySalesList.length,
                                                  shrinkWrap: true,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  itemBuilder:
                                                      (context, index) {
                                                    return ItemDailySale(
                                                      data: controller
                                                              .dailySalesList[
                                                          index],
                                                    );
                                                  },
                                                ),
                                                controller.loadMore.value
                                                    ? const Center(
                                                        child:
                                                            CircularProgressIndicator(),
                                                      )
                                                    : const SizedBox()
                                              ],
                                            ),
                                    ),
                                  ),
                          )
                        ],
                      ),
                    ),
                  );
          },
        ));
  }
}
