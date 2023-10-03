import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Resource/colors.dart';



class ContactUs extends StatelessWidget {
  ContactUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.arrow_back_ios_new),
          ),
        ),
        leadingWidth: 40,
        backgroundColor: colorPrimary,
        title: const Text(
          "Contact Us",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: "Quicksand-Regular",
              fontSize: 18),
        ),
        centerTitle: false,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  Strings.forfeedback,
                  style: TextStyle(
                      color: colorPrimary,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Quicksand-Regular",
                      fontSize: 20),
                ),
                const SizedBox(height: 15),
                InkWell(
                  onTap: () async {
                    
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Strings.callatus,
                        style: TextStyle(
                            color: Colors.grey.shade800,
                            fontWeight: FontWeight.w800,
                            fontFamily: "Quicksand-Bold",
                            fontSize: 17),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "+919778800151",
                        style: TextStyle(
                            color: Colors.grey.shade800,
                            fontFamily: "Quicksand-Regular",
                            fontSize: 15),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: () async {},
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Strings.emailusat,
                          style: TextStyle(
                              color: Colors.grey.shade800,
                              fontWeight: FontWeight.w800,
                              fontFamily: "Quicksand-Bold",
                              fontSize: 17),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "info@grainngrace.co",
                          style: TextStyle(
                              color: Colors.grey.shade800,
                              fontFamily: "Quicksand-Regular",
                              fontSize: 14),
                        ),
                      ]),
                ),
              ],
            ),
          ),
          const Divider(
            color: Colors.grey,
            thickness: 6,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  Strings.companyoffice,
                  style: TextStyle(
                      color: colorPrimary,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Quicksand-Regular",
                      fontSize: 17),
                ),
                const SizedBox(height: 15),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on),
                    const SizedBox(width: 10),
                    Expanded(
                        child: Text(
                      " GRAIN ‘N’ GRACE FOOD INGREDIENTS MANUFACTURING PVT. LTD. Building No. 464C, Kavumpady, Thrikkalathoor P.O, Muvattupuzha, Ernakulam, Kerala, India, Pin-683 541.",
                      style: TextStyle(
                          color: Colors.grey.shade700,
                          fontFamily: "Quicksand-Regular",
                          fontSize: 15),
                    ))
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
