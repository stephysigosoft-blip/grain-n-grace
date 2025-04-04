import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import 'package:grain_n_grace/Controllers/HelperController.dart';

import '../../Controllers/chefController.dart';
import '../../Model/ViewProductDemoModel.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/NoDataWidget.dart';
import 'ViewProductDemoItem.dart';

class ViewProductDemo extends StatefulWidget {
  const ViewProductDemo({Key? key}) : super(key: key);

  @override
  State<ViewProductDemo> createState() => _ViewProductDemoState();
}

class _ViewProductDemoState extends State<ViewProductDemo> {
  bool visible = true;
  bool loading = true;

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  ScrollController scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.removeListener(scrollControllerAction);
    scrollController.dispose();
    fromDateController.dispose();
    toDateController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    scrollController.addListener(scrollControllerAction);
    super.initState();
  }

  scrollControllerAction() async {
    if (scrollController.position.maxScrollExtent ==
        scrollController.position.pixels) {
      // limit = 10;
      Get.find<ChefController>().itemCount =
          Get.find<ChefController>().itemCount + 10;
      Get.find<ChefController>().startCount =
          Get.find<ChefController>().startCount + 10;
      loadMoreItems();
      print('end');
    }
  }

  Future<void> loadMoreItems() async {
    try {
      Get.find<ChefController>().loadMore(true);
      List<ProductDemo> data =
          await Get.find<ChefController>().viewProudctDemoAPICall();
      if (data.isNotEmpty) {
        Get.find<ChefController>().productDemoList.addAll(data);
        Get.find<ChefController>().update();
      }
      print(
          'array length:${Get.find<ChefController>().productDemoList.length}');
      Get.find<ChefController>().loadMore(false);
      Get.find<ChefController>().update();
    } catch (error) {
      print(error.toString());
    }
  }

  Customer? customer;
  ItemData? itemData;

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
            Strings.viewproductdemo,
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
        body: GetBuilder<ChefController>(
            init: ChefController(),
            initState: (_) {},
            didChangeDependencies: (state) async {
              await Get.put(HelperContrller()).customerIdAndName("").then(
                  (value) => state.controller?.customerList.addAll(value));
              await Get.put(HelperContrller())
                  .itemNameAndCode()
                  .then((value) => state.controller?.itemList.addAll(value));

              state.controller?.update();
            },
            builder: (controller) {
              return controller.customerList.isEmpty ||
                      controller.itemList.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 20,
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            children: [
                              Expanded(
                                  child: TextFormField(
                                readOnly: true,
                                controller: fromDateController,
                                onTap: () async {
                                  DateTime? dateTime =
                                      await controller.selectMonth(context);
                                  if (dateTime != null) {
                                    fromDateController.text =
                                        DateFormat('dd MMM yyyy')
                                            .format(dateTime);
                                    controller.fromDate =
                                        DateFormat('yyyy-MM-dd')
                                            .format(dateTime);
                                    if (controller.distributorName.isNotEmpty &&
                                        controller.itemName.isNotEmpty &&
                                        controller.toDate.isNotEmpty) {
                                      controller.itemCount = 10;
                                      controller.productDemoList.clear();
                                      controller.startCount = 0;
                                      controller.viewProudctDemo();
                                    }
                                  }
                                },
                                decoration: InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 15, vertical: 10),
                                    fillColor: Colors.white,
                                    filled: true,
                                    labelText: Strings.fromdate,
                                    labelStyle: TextStyle(color: Colors.black),
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                    focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                    suffixIcon: Icon(
                                      Icons.calendar_today_outlined,
                                      color: Colors.grey.shade700,
                                    )),
                              )),
                              SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                  child: TextFormField(
                                readOnly: true,
                                controller: toDateController,
                                onTap: () async {
                                  DateTime? dateTime =
                                      await controller.selectMonth(context);
                                  if (dateTime != null) {
                                    toDateController.text =
                                        DateFormat('dd MMM yyyy')
                                            .format(dateTime);
                                    controller.toDate = DateFormat('yyyy-MM-dd')
                                        .format(dateTime);
                                    if (controller.distributorName.isNotEmpty &&
                                        controller.fromDate.isNotEmpty &&
                                        controller.itemName.isNotEmpty) {
                                      controller.itemCount = 10;
                                      controller.productDemoList.clear();
                                      controller.startCount = 0;
                                      controller.viewProudctDemo();
                                    }
                                  }
                                },
                                decoration: InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 15, vertical: 10),
                                    fillColor: Colors.white,
                                    filled: true,
                                    labelText: Strings.todate,
                                    labelStyle: TextStyle(color: Colors.black),
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                    focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                    suffixIcon: Icon(
                                      Icons.calendar_today_outlined,
                                      color: Colors.grey.shade700,
                                    )),
                              ))
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: DropdownSearch<Customer>(
                            popupProps: PopupProps.menu(
                              showSelectedItems: false,
                              showSearchBox: true,
                              searchDelay: Duration(microseconds: 500),
                            ),
                            itemAsString: (Customer customer) =>
                                customer.customerName,
                            items: controller.customerList,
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
                                      borderSide: BorderSide(color: Colors.grey.shade300)),
                                  enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                  hintText: Strings.distributor_name,
                                  label: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.distributor_name, children: [])),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                            ),
                            autoValidateMode:
                                AutovalidateMode.onUserInteraction,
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
                                return "Enter distributor name";
                              }
                              return null;
                            },
                            onChanged: (Customer? value) {
                              controller.distributorName = value!.customerId;
                              if (controller.itemName.isNotEmpty &&
                                  controller.fromDate.isNotEmpty &&
                                  controller.toDate.isNotEmpty) {
                                controller.itemCount = 10;
                                controller.productDemoList.clear();
                                controller.startCount = 0;
                                controller.viewProudctDemo();
                              }
                              customer = value;
                              print(controller.distributorName);
                            },
                            selectedItem: customer,
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: DropdownSearch<ItemData>(
                            popupProps: const PopupProps.menu(
                              showSelectedItems: false,
                              searchDelay: Duration(microseconds: 500),
                              showSearchBox: true,
                            ),
                            itemAsString: (item) =>
                                "${item.itemName} (${item.itemCode})",
                            items: controller.itemList,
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
                                      borderSide: BorderSide(color: Colors.grey.shade300)),
                                  enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                  hintText: Strings.item_code,
                                  label: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.item_code, children: [])),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                            ),
                            validator: (value) {
                              if (value == null) {
                                return "Enter the item code";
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
                            onChanged: (value) async {
                              itemData = value;
                              controller.itemName = value!.itemCode;
                              if (controller.distributorName.isNotEmpty &&
                                  controller.fromDate.isNotEmpty &&
                                  controller.toDate.isNotEmpty) {
                                controller.itemCount = 10;
                                controller.productDemoList.clear();
                                controller.startCount = 0;
                                controller.viewProudctDemo();
                              }
                              setState(() {});
                            },
                            selectedItem: itemData,
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Obx(() => controller.isLoading.value
                            ? const Expanded(
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            : Expanded(
                                child: SingleChildScrollView(
                                  controller: scrollController,
                                  child: controller.productDemoList.isEmpty
                                      ? NoDataWidget()
                                      : Column(
                                          children: [
                                            ListView.builder(
                                                itemCount: controller
                                                    .productDemoList.length,
                                                shrinkWrap: true,
                                                physics:
                                                    NeverScrollableScrollPhysics(),
                                                itemBuilder: (context, index) =>
                                                    ViewProductDemoItem(
                                                      data: controller
                                                              .productDemoList[
                                                          index],
                                                    )),
                                            controller.loadMore.value
                                                ? const Center(
                                                    child:
                                                        CircularProgressIndicator(),
                                                  )
                                                : SizedBox()
                                          ],
                                        ),
                                ),
                              ))
                      ],
                    );
            }),
      ),
    );
  }
}
