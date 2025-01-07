import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/ProformaInvoice/ProformaInvoice.dart';
import 'package:grain_n_grace/Screens/SecondaryCustomer/ViewSecondarySale.dart';
import 'package:grain_n_grace/Screens/Stock/NewStockReturn.dart';
import 'package:grain_n_grace/Screens/Stock/ViewStockReturn.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/NewThirdSalesOrder.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/ViewThirdSalesOrder.dart';

import '../../../Resource/Strings.dart';
import '../../DailyConsolidation/DailyConsolidation.dart';
import '../../PrimaryCustomer/NewPrimarySalesOrder.dart';
import '../../PrimaryCustomer/ViewPrimarySales.dart';
import '../../SecondaryCustomer/NewSecondarySalesOrder.dart';
import '../../Stock/LiveStock.dart';

class SalesOderItems extends StatelessWidget {
  const SalesOderItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (() {
            Get.back();
            Get.to(const NewPrimarySalesOrder());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.newPrimarySalesOrder,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const NewSecondarySalesOrder());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.newsecondarysalesorder,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const NewThirdSalesOrder());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.newthirdSalesOrder,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const ViewPrimarySales());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.viewprimarysalesorder,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(ViewSecondarySale());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.view_secondary_sale,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
           const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(ViewthirdSalesOrder());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.view_Third_sales,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const DailyConsolidation());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.dailyConsolidation,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const NewStockReturn());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.addnewstockreturn,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const ViewStockReturn());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.viewStockReturn,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        InkWell(
          onTap: (() {
            Get.to(const LiveStock());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.liveStock,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (() {
            Get.back();
            Get.to(const Proformainvoice());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.perfomainvoice,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}
