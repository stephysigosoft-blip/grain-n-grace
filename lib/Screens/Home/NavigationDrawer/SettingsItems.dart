import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/LoginController.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/Setttings/AboutUs.dart';
import 'package:grain_n_grace/Screens/Setttings/ContactUs.dart';
import 'package:grain_n_grace/Screens/Setttings/PrivacyPolicy.dart';
import 'package:grain_n_grace/Screens/Setttings/Termsandcondition.dart';

import '../../../Resource/Strings.dart';

class SettingsItem extends StatelessWidget {
  const SettingsItem({Key? key}) : super(key: key);

  void logoutDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (ctx) {
          return AlertDialog(
            title: const Text(
              "Logout",
              style: TextStyle(
                  fontFamily: "Poppins-bold", fontSize: 18, letterSpacing: .5),
            ),
            content: const Text("Are you sure you want to logout?",
                style: TextStyle(
                  fontFamily: "Poppins-Regular",
                  letterSpacing: .4,
                  fontSize: 15,
                )),
            actions: [
              TextButton(
                  onPressed: () {
                    Get.back();
                  },
                  child: const Text(
                    "No",
                    style: TextStyle(
                      fontSize: 16,
                      color: colorPrimary,
                      fontFamily: "Poppins-bold",
                    ),
                  )),
              TextButton(
                  onPressed: () {
                    Get.put(LoginController());
                    Get.find<LoginController>().logoutUser();
                  },
                  child: const Text(
                    "Yes",
                    style: TextStyle(
                      fontSize: 16,
                      color: colorPrimary,
                      fontFamily: "Poppins-bold",
                    ),
                  ))
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            Get.to(TermsandConditions());
          },
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    "Terms & Conditions",
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        InkWell(
          onTap: () {
            Get.to(PrivacyPolicy());
          },
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    "Privacy Policy",
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        InkWell(
          onTap: () {
            Get.to(AboutUs());
          },
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    "About Us",
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        InkWell(
          onTap: () {
            Get.to(ContactUs());
          },
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    "Contact Us",
                    style: TextStyle(
                        fontFamily: "Poppins-Regular",
                        color: Color(0xff554625),
                        fontSize: 12),
                  )),
            ],
          ),
        ),
         const SizedBox(
          height: 10,
        ),
         InkWell(
          onTap: () {
            Get.back();
            logoutDialog(context);
          },
          child: Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 55),
                  child: const Text(
                    Strings.logout,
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
