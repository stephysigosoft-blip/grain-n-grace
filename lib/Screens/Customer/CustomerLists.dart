// ignore_for_file: prefer_const_constructors

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import 'package:grain_n_grace/Controllers/HelperController.dart';
import 'package:grain_n_grace/Controllers/ReportController.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';

import '../../../Resource/Strings.dart';
import '../../Model/CustomerListModel.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import 'CustomerExpansionTileCustom.dart';
import 'CustomerListItem.dart';

class CustomerLists extends StatefulWidget {
  const CustomerLists({Key? key}) : super(key: key);

  @override
  State<CustomerLists> createState() => _CustomerListsState();
}

class _CustomerListsState extends State<CustomerLists> {
  List<Person> persons = [];
  bool visible = true;

  @override
  void initState() {
    super.initState();
  }

  Customer? customer;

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
            title: Text(
              Strings.customerlist,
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
          body: GetBuilder<ReportController>(
            init: ReportController(),
            initState: (_) {},
            didChangeDependencies: (state) async {
              await Get.put(HelperContrller()).customerIdAndName("").then(
                  (value) => state.controller?.customerNameAndId.addAll(value));
            },
            builder: (controller) {
              return Container(
                color: bgGray,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      width: double.infinity,
                      height: 60,
                      margin: EdgeInsets.only(
                          top: 1.h, left: 15, right: 15, bottom: 15),
                      padding: EdgeInsets.only(
                        left: 15,
                        right: 15,
                      ),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)),
                      child: DropdownSearch<Customer>(
                          popupProps: PopupProps.menu(
                            showSelectedItems: true,
                            showSearchBox: true,
                          ),
                          compareFn: (item, selectedItem) {
                            return item == selectedItem;
                          },
                          itemAsString: (Customer customer) =>
                              customer.customerName,
                          items: controller.customerNameAndId,
                          dropdownDecoratorProps: DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              label: Text(
                                Strings.distributor_name,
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
                          onChanged: (Customer? value) {
                            controller.customer = value?.customerId ?? "";
                          },
                          selectedItem: customer),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          alignment: Alignment.topRight,
                          margin: EdgeInsets.only(right: 10),
                          child: InkWell(
                            onTap: () {},
                            overlayColor:
                                MaterialStateProperty.all(Colors.grey),
                            child: Container(
                              width: 175,
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                    color: Color(0xff554625), width: 2),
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
                              height: 45,
                              width: 130,
                              onPressed: () {
                                controller.customerList.clear();
                                controller.viewCustomerList();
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
                    Expanded(
                      child: SingleChildScrollView(
                        child: controller.customerList.isEmpty
                            ? NoDataWidget()
                            : Column(
                                children: [
                                  ListView.builder(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: controller.customerList.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return CustomerListItem(
                                        data: controller.customerList[index],
                                      );
                                    },
                                  ),
                                ],
                              ),
                      ),
                    )
                  ],
                ),
              );
            },
          ));
    });
  }
}
