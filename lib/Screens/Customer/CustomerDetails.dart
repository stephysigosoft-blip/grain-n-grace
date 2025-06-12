// ignore_for_file: prefer_const_constructors

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Configs/ApiConfigs.dart';
import 'package:grain_n_grace/Controllers/PaymentController.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/Person.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../CollectionOfPayment/CollectionOfPayment.dart';
import '../Notifications/NotificationsListing.dart';
import '../PrimaryCustomer/ExpansionTileCustom.dart';
import '../Widgets/GradientButton.dart';
import '../Widgets/MySeperator.dart';
import 'ItemLogs.dart';

class CustomerDetails extends StatefulWidget {
  const CustomerDetails({Key? key}) : super(key: key);

  @override
  State<CustomerDetails> createState() => _CustomerDetailsState();
}

class _CustomerDetailsState extends State<CustomerDetails> {
  bool visible = true;
  PaymentController paymentController = Get.put(PaymentController());

  @override
  void initState() {
    super.initState();
    paymentController.getCustomerDetails();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentController>(
      init: PaymentController(),
      builder: (paymentController) {
        return Sizer(builder: (context, orientation, deviceType) {
          return paymentController.mainLoading == true
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : Scaffold(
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
                      Strings.customerDetails,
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
                  body: SingleChildScrollView(
                      child: Container(
                    margin: EdgeInsets.all(15),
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
                          child: Align(
                            alignment: Alignment.center,
                            child: paymentController.image == ""
                                ? Container(
                                    width: 130,
                                    height: 130,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                          image: AssetImage(ApiConfigs.BASE_URL
                                                  .contains('aro.matrixindia')
                                              ? 'lib/Assets/Images/matrix2.png'
                                              : 'lib/Assets/Images/appicon.png'),
                                        )),
                                  )
                                : CachedNetworkImage(
                                    fit: BoxFit.contain,
                                    imageUrl: paymentController.image,
                                    imageBuilder: (context, imageProvider) =>
                                        Image(
                                      image: imageProvider,
                                    ),
                                    placeholder: (context, url) => Container(
                                        alignment: Alignment.center,
                                        width: 70,
                                        height: 85,
                                        padding: const EdgeInsets.all(15),
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2,
                                        )),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                            alignment: Alignment.center,
                                            child: const Icon(Icons.error)),
                                  ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          paymentController.customerNames,
                          style: TextStyle(
                              color: colorPrimary,
                              fontSize: 16,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          child: Card(
                            elevation: 2,
                            shadowColor: Colors.black,
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10))),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  top: 10.0, bottom: 10, left: 5, right: 5),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding:
                                        EdgeInsets.only(left: 10, right: 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text(Strings.type,
                                              style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily:
                                                      "Poppins-Regular")),
                                        ),
                                        Text(" : ",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 13,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: "Poppins-Regular")),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Text(paymentController.type,
                                              textAlign: TextAlign.start,
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily:
                                                      "Poppins-Regular")),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Container(
                                    padding: EdgeInsets.only(
                                        left: 10, right: 10, bottom: 0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text(Strings.customer_group,
                                              style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily:
                                                      "Poppins-Regular")),
                                        ),
                                        Text(" : ",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 13,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: "Poppins-Regular")),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                              paymentController.customerGroup,
                                              textAlign: TextAlign.start,
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily:
                                                      "Poppins-Regular")),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Container(
                                    padding: EdgeInsets.only(
                                        left: 10, right: 10, bottom: 0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Text(Strings.territory,
                                              style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily:
                                                      "Poppins-Regular")),
                                        ),
                                        Text(" : ",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 13,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: "Poppins-Regular")),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                              paymentController.territory,
                                              textAlign: TextAlign.start,
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily:
                                                      "Poppins-Regular")),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              //Column
                            ), //SizedBox
                          ),
                          //Card
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        GradientButton(
                            height: 50,
                            width: double.infinity,
                            onPressed: () {
                              Get.to(CollectionOfPayment());
                            },
                            borderRadius: BorderRadius.circular(80),
                            child: Text(
                                Strings.colllectionOfPayment.toUpperCase(),
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontFamily: 'Poppins-Regular',
                                    fontWeight: FontWeight.w600))),
                        SizedBox(
                          height: 20,
                        ),
                        DottedLine(
                          direction: Axis.horizontal,
                          lineLength: double.infinity,
                          lineThickness: 1.0,
                          dashLength: 4.0,
                          dashColor: Colors.grey,
                          // dashGradient: [Colors.red, Colors.blue],
                          dashRadius: 1.0,
                          dashGapLength: 4.0,
                          dashGapColor: Colors.transparent,
                          // dashGapGradient: [Colors.red, Colors.blue],
                          dashGapRadius: 0.0,
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            Strings.logs,
                            style: TextStyle(
                                color: colorPrimary,
                                fontSize: 18,
                                fontFamily: 'Poppins-Regular',
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        GetBuilder<PaymentController>(
                            init: PaymentController(),
                            builder: (paymentController) {
                              return ListView.builder(
                                itemCount: paymentController.logs.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return ItemLogs(
                                      message: paymentController.logs[index]);
                                },
                              );
                            })
                      ],
                    ),
                  )));
        });
      },
    );
  }
}
