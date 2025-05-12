
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Controllers/ViewThirdCustomerController.dart';
import 'package:grain_n_grace/Screens/NoDataFound/NoDataFound.dart';
import 'package:grain_n_grace/Screens/Notifications/NotificationsListing.dart';
import 'package:grain_n_grace/Screens/PrimaryCustomer/ExpansionTileCustom.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/EditThirdCustomer.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/widgets.dart';
import 'package:grain_n_grace/Screens/ThirdCustomer/ThirdCustomer.dart';
import 'package:grain_n_grace/Screens/Widgets/NoDataWidget.dart';
import 'package:sizer/sizer.dart';
import '../../Controllers/HelperController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Widgets/MySeperator.dart';

class ViewThirdCustomer extends StatefulWidget {
  const ViewThirdCustomer({super.key});

  @override
  State<ViewThirdCustomer> createState() => _ViewThirdCustomerState();
}

class _ViewThirdCustomerState extends State<ViewThirdCustomer> {


  @override
  Widget build(BuildContext context) {
    return  Sizer(builder: (context, orientation, deviceType) {
      return Scaffold(
        appBar:  AppBarWidget(onTap1: () {
          Get.to(NotificationsListing());
        },
          title: Strings.viewThirdCustomer,
        ),
        body: GetBuilder<ViewThirdCustomerController>(
          init: ViewThirdCustomerController(),
          initState: (state) {
             Get.put(HelperContrller()).fetchEmployee().then(
                    (value) => state.controller?.employeeList.addAll(value));
            Get.put(ViewThirdCustomerController()).getDistributors("");
            Get.put(HelperContrller()).getSecondaryCustomer().then(
                    (value) => state.controller?.customerNameList.addAll(value));
            Get.put(HelperContrller()).customerIdAndName("").then(
                    (value) => state.controller?.customerIdAndName.addAll(value));
            Get.put(HelperContrller()).secondaryCustomerIdAndName("").then(
                    (value) => state.controller?.secondaryCustomerIdAndName
                    .addAll(value));
          },
          builder: (controller) =>
          Container(
            height: MediaQuery.of(context).size.height,
            color: bgGray,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                DropDownWidgetWithEmployee(
                  isRequired: false,
                    hintText: Strings.employee,
                    labelText: Strings.employee,
                    icon: Image.asset(
                      'lib/Assets/Images/upanddownarrow.png',
                      height: 14,
                      width: 14,
                      color: Colors.grey.shade900,
                    ),
                    itemAsString: (Employee employee) {
                      return employee.customerName;
                    },
                    items: controller.employeeList,
                    onChanged: (value)async {
                    if(value!=null){
                      print(value);
                      controller.customerId=value.customerName.toString();
                      controller.employee=value.customerName.toString();
                      final helperController = Get.find<HelperContrller>();
                      final result = await helperController.customerIdAndName(controller.employee.toString());
                      controller.customerIdAndName.addAll(result);
                      controller.distributorsData.clear();
                      print("the customer id to send   ${controller.customerId.toString()}");
                      final result2 = await controller.getDistributors(controller.customerId.toString());
                      setState(() {
                        controller.fetchThirdCustomers();
                      });
                    }
                    },
                ),
                DropDownWidgetWithStringValue(
                    hintText: Strings.distributorName,
                    labelText: Strings.distributorName,
                    icon: Image.asset(
                      'lib/Assets/Images/upanddownarrow.png',
                      height: 14,
                      width: 14,
                      color: Colors.grey.shade900,
                    ),
                    itemAsString:(value) =>
                    value,
                  items: controller.distributorsData,
                  onChanged: (value) {
                      if(value!=null){
                        controller.distibutor_name=value.toString();
                        setState(() {
                          controller.fetchThirdCustomers();
                        });
                      }
                  },
                ),
                DropDownWidget(
                  isRequired: false,
                    hintText: Strings.primary_customer_name,
                    labelText: Strings.primary_customer_name,
                    icon: Image.asset(
                      'lib/Assets/Images/upanddownarrow.png',
                      height: 14,
                      width: 14,
                      color: Colors.grey.shade900,
                    ),
                    itemAsString:(Customer customer) =>
                    customer.customerName,
                    items: controller.customerIdAndName,
                    onChanged: (value)async {
                    if(value!=null){
                      controller.primaryCustomer_name=value.toString();
                      controller.primaryCustomer=value.customerId.toString();
                      final helperController = Get.find<HelperContrller>();
                      final result = await helperController.secondaryCustomerIdAndName(controller.primaryCustomer.toString());
                      controller.secondaryCustomerIdAndName.clear();
                      controller.secondaryCustomerIdAndName.addAll(result);
                        controller.fetchThirdCustomers();
                      controller.update();
                    }
                    },
                ),
                DropDownWidget(
                  isRequired: false,
                  hintText: Strings.secondaryCustomerName,
                  labelText: Strings.secondaryCustomerName,
                  icon: Image.asset(
                    'lib/Assets/Images/upanddownarrow.png',
                    height: 14,
                    width: 14,
                    color: Colors.grey.shade900,
                  ),
                  itemAsString:(Customer customer) =>
                  customer.customerName,
                  items: controller.secondaryCustomerIdAndName,
                  onChanged: (value) {
                    if(value!=null){
                      controller.secondaryCustomer_name=value.toString();
                      controller.secondaryCustomer=value.customerId.toString();
                      setState(() {
                        controller.fetchThirdCustomers();
                      });
                    }
                  },
                ),
               Obx(() {
                 if(controller.isLoading.value) {
                   return Center(child: CircularProgressIndicator());
                 } else if (controller.viewThirdCustomerList.isEmpty) {
                 return NoResultFoundWidget();
                 }  else {
               return  Expanded(
                   child:
                   ListView.builder(
                 itemCount:controller.viewThirdCustomerList.length ,
                 itemBuilder: (context, index) {
                   var currency = controller.viewThirdCustomerList[index];
                   if(currency.name!=null){
                     return ExpansionTileCustom(
                       editClick: () {
                         Get.to(EditThirdCustomer(), arguments: {
                           'index': index,
                         });
                       },
                       title:
                       Column(
                         children: [
                           const SizedBox(
                             height: 15,
                           ),
                           ExpansionTileRowWidget(
                               text1: Strings.distributor_name,
                               text2: currency.primaryCustomer??""),
                           const SizedBox(
                             height: 10,
                           ),
                           ExpansionTileRowWidget(
                               text1: Strings.thirdCustomername,
                               text2: currency.name.toString()),
                         ],
                       ),
                       children: [
                         Container(
                           alignment:
                           Alignment.topLeft,
                           color: Colors.white,
                           padding:
                           EdgeInsets.only(
                               bottom: 10,
                               top: 10),
                           child: Column(
                             mainAxisAlignment:
                             MainAxisAlignment
                                 .start,
                             crossAxisAlignment:
                             CrossAxisAlignment
                                 .start,
                             children: [
                               ExpansionTileRowWidget(
                                   text1: Strings.shopAddress,
                                   text2: currency.shopAddress.toString()),
                               SizedBox(
                                 height: 15,
                               ),
                               ExpansionTileRowWidget(
                                   text1: Strings.mobile,
                                   text2: currency.mobileNo.toString()),
                               SizedBox(
                                 height: 15,
                               ),
                               ExpansionTileRowWidget(
                                   text1: Strings.route,
                                   text2: currency.route.toString()),
                               Container(
                                 padding: EdgeInsets
                                     .only(
                                     left: 10,
                                     right: 10,
                                     bottom:
                                     0),
                                 child: Row(
                                   mainAxisAlignment:
                                   MainAxisAlignment
                                       .spaceBetween,
                                   crossAxisAlignment:
                                   CrossAxisAlignment
                                       .start,
                                   children: [
                                     Expanded(
                                       flex: 1,
                                       child:
                                       Container(
                                         margin: EdgeInsets
                                             .only(
                                             top: 30),
                                         child: Text(
                                             Strings
                                                 .photo,
                                             style: TextStyle(
                                                 color: Colors.grey.shade600,
                                                 fontSize: 13,
                                                 fontWeight: FontWeight.normal,
                                                 fontFamily: "Poppins-Regular")),
                                       ),
                                     ),
                                     Container(
                                       margin: EdgeInsets
                                           .only(
                                           top:
                                           30),
                                       child: Text(
                                           " : ",
                                           style: TextStyle(
                                               color: Colors
                                                   .black,
                                               fontSize:
                                               13,
                                               fontWeight:
                                               FontWeight.normal,
                                               fontFamily: "Poppins-Regular")),
                                     ),
                                     SizedBox(
                                       width: 5,
                                     ),
                                     Expanded(
                                       flex: 1,
                                       child: Align(
                                         alignment: Alignment.topLeft,
                                         child: currency.image != null && currency.image!.isNotEmpty&& isValidBase64(currency.image!)
                                             ? Image.memory(
                                           base64Decode(currency.image!),
                                           width: 100,
                                           height: 100,
                                           fit: BoxFit.cover,
                                         )
                                             : Image.asset(
                                           'lib/Assets/Images/photo.png',
                                           width: 100,
                                           height: 100,
                                         ),
                                       ),
                                     ),

                                   ],
                                 ),
                               ),
                               Column(
                                   crossAxisAlignment:
                                   CrossAxisAlignment
                                       .end,
                                   children: [
                                     SizedBox(
                                       height: 10,
                                     ),
                                     MySeparator(
                                       color:
                                       lineColor,
                                       height: 1,
                                     ),
                                     EditButton(onPressed:() {
                                       Get.to(EditThirdCustomer(), arguments: {
                                         'index': index,
                                       });
                                     }, )
                                   ]),

                             ],
                           ),
                         )
                       ],
                     );
                   }else{
                     return NoDataWidget();
                   }
                 },));
             }
               },)
              ],
            ),
          ),
        ),
      );
    },);
  }
}

class NoResultFoundWidget extends StatelessWidget {
  const NoResultFoundWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.only(left: 15, right: 15, top: 100),
      child: SafeArea(
        child: Stack(
          children: <Widget>[
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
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
                    children: [
                      Text(
                        "No Result Found",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins-Regular',
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        "There is no result to show",
                        style: TextStyle(
                          fontFamily: 'Poppins-Regular',
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      Text(
                        "you right now.",
                        style: TextStyle(
                          fontFamily: 'Poppins-Regular',
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

bool isValidBase64(String base64String) {
  // Regex to check if the string is a valid base64 string
  final base64Pattern = RegExp(r'^[A-Za-z0-9+/]+={0,2}$');
  return base64Pattern.hasMatch(base64String) && (base64String.length % 4 == 0);
}
