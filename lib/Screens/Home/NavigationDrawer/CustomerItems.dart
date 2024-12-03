import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/Feedback/FeedbackScreen.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/NewPrimaryCustomer.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/PrimaryCustomersListing.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/ViewThirdCustomer.dart';

import '../../../Resource/Strings.dart';
import '../../ProformaInvoice/ProformaInvoice.dart';
import '../../SalarySlip/SalarySlip.dart';
import '../../SecondaryCustomer/NewSecondaryCustomer.dart';
import '../../SecondaryCustomer/SecondaryCustomersListing.dart';
import '../../ThirdCustomer/ThirdCustomer.dart';

class CustomerItems extends StatelessWidget {
  const CustomerItems({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: (() {
            Get.back();
            Get.to(const NewPrimaryCustomer());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.newPrimaryCustomer,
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
            Get.to(const NewSecondaryCustomer());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.newSecondaryCustomers,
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
            Get.to(const NewThirdCustomer());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.newThirdCustomer,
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
            Get.to(const PrimaryCustomersListing());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.viewPrimaryCustomers,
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
            Get.to(const SecondaryCustomersListing());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.viewSecondaryCustomers,
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(height: 15,),
        InkWell(
          onTap: (() {
            Get.back();
            Get.to(const ViewThirdCustomer());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.viewThirdCustomer,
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
            Get.to(const FeedbackScreen());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.feedback,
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
 const SizedBox(
          height: 15,
        ),
         InkWell(
          onTap: (() {
            Get.back();
            Get.to(Salaryslip());
          }),
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    "Salary slip",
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
