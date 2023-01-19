import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Screens/Widgets/GradientButton.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class NewSecondarySalesOrder extends StatefulWidget {
  const NewSecondarySalesOrder({Key? key}) : super(key: key);

  @override
  State<NewSecondarySalesOrder> createState() => _NewSecondarySalesOrderState();
}

class _NewSecondarySalesOrderState extends State<NewSecondarySalesOrder> {
  String? selectedCountryCode;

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
            title:  const Text(Strings.newsecondarysalesorder,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Poppins-Regular',
                  fontWeight: FontWeight.bold
              ),),

            actions: [
              InkWell(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const NotificationsListing(),
                  ));
                },
                child:
                Container(
                  margin: const EdgeInsets.only(right: 15),
                  child: Image.asset('lib/Assets/Images/bell.png',width: 25,height: 25,),
                ),)

            ],
          ),
          body: SingleChildScrollView(
              child: Container(
                color: bgGray,
                child:Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CustomTextField(label: Strings.date,fillColor: textfieldGrey,),
                    Container(
                      width: double.infinity,
                      height: 45,
                      margin: EdgeInsets.only(top: 15,left: 15,right: 15),
                      padding:  EdgeInsets.only(
                        left: 15, right: 15, ),
                      // margin: EdgeInsets.only(bottom:
                      // 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                              Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)
                      ),
                      child: DropdownSearch<String>(
                        popupProps: PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                          textStyle: TextStyle(
                              color: colorPrimary.withOpacity(0.7),
                              fontSize: 12,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold),

                        ),
                        items: ["Grain N Grace", "Grain N Grace1","Grain N Grace 3"],
                        dropdownDecoratorProps:DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: Strings.distributor_name,
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            hintStyle: const TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontFamily: "Poppins-Regular"),
                          ),
                        ) ,
                        dropdownButtonProps: DropdownButtonProps(
                          icon: Image.asset('lib/Assets/Images/upanddownarrow.png',
                            height: 14,
                            width: 14,
                            color: Colors.grey.shade900,
                          ),
                        ),
                        onChanged: print,
                        selectedItem: Strings.primaryCustomerName,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 45,
                      margin: EdgeInsets.only(top: 15,left: 15,right: 15),
                      padding:  EdgeInsets.only(
                        left: 15, right: 15, ),
                      // margin: EdgeInsets.only(bottom:
                      // 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                              Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)
                      ),
                      child: DropdownSearch<String>(
                        popupProps: PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                          textStyle: TextStyle(
                              color: colorPrimary.withOpacity(0.7),
                              fontSize: 12,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold),

                        ),
                        items: ["Grain N Grace", "Grain N Grace1","Grain N Grace 3"],
                        dropdownDecoratorProps:DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: Strings.distributor_name,
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            hintStyle: const TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontFamily: "Poppins-Regular"),
                          ),
                        ) ,
                        dropdownButtonProps: DropdownButtonProps(
                          icon: Image.asset('lib/Assets/Images/upanddownarrow.png',
                            height: 14,
                            width: 14,
                            color: Colors.grey.shade900,
                          ),
                        ),
                        onChanged: print,
                        selectedItem: Strings.secondaryCustomerName,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 45,
                      margin: EdgeInsets.only(top: 15,left: 15,right: 15),
                      padding:  EdgeInsets.only(
                        left: 15, right: 15, ),
                      // margin: EdgeInsets.only(bottom:
                      // 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                              Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)
                      ),
                      child: DropdownSearch<String>(
                        popupProps: PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                          textStyle: TextStyle(
                              color: colorPrimary.withOpacity(0.7),
                              fontSize: 12,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold),

                        ),
                        items: ["Grain N Grace", "Grain N Grace1","Grain N Grace 3"],
                        dropdownDecoratorProps:DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: Strings.item_code,
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            hintStyle: const TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontFamily: "Poppins-Regular"),
                          ),
                        ) ,
                        dropdownButtonProps: DropdownButtonProps(
                          icon: Image.asset('lib/Assets/Images/upanddownarrow.png',
                            height: 14,
                            width: 14,
                            color: Colors.grey.shade900,
                          ),
                        ),
                        onChanged: print,
                        selectedItem: Strings.itemCode,
                      ),
                    ),

                    const CustomTextField(label: Strings.item_name,),
                    const CustomTextField(label: Strings.quantity,),
                    const CustomTextField(label: Strings.rate,),
                    const CustomTextField(label: Strings.basic_amount,),
                    Container(
                      margin: EdgeInsets.only(right: 15,top: 15),
                      child:
                      Align(
                        alignment: Alignment.topRight,
                        child:GradientButton(
                            onPressed: () {
                              // Navigator.push(
                              //     context, MaterialPageRoute(builder: (context) => TrackDelivery()));
                            },
                            height: 40,
                            width: 140,
                            borderRadius: BorderRadius.circular(20),
                            child: const Text(Strings.addNewItem,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontFamily: 'Poppins-Regular',
                                    fontWeight: FontWeight.normal))
                        ),),),

                    Container(
                      width: double.infinity,
                      height: 45,
                      margin: EdgeInsets.only(top: 15,left: 15,right: 15),
                      padding:  EdgeInsets.only(
                        left: 15, right: 15, ),
                      // margin: EdgeInsets.only(bottom:
                      // 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                              Radius.circular(80)),
                          border: Border.all(color: Colors.grey.shade300)
                      ),
                      child: DropdownSearch<String>(
                        popupProps: PopupProps.menu(
                          showSelectedItems: true,
                          showSearchBox: true,
                          textStyle: TextStyle(
                              color: colorPrimary.withOpacity(0.7),
                              fontSize: 12,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold),

                        ),
                        items: ["Grain N Grace", "Grain N Grace1","Grain N Grace 3"],
                        dropdownDecoratorProps:DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: Strings.tax,
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            hintStyle: const TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontFamily: "Poppins-Regular"),
                          ),
                        ) ,
                        dropdownButtonProps: DropdownButtonProps(
                          icon: Image.asset('lib/Assets/Images/upanddownarrow.png',
                            height: 14,
                            width: 14,
                            color: Colors.grey.shade900,
                          ),
                        ),
                        onChanged: print,
                        selectedItem: Strings.tax,
                      ),
                    ),
                    const CustomTextField(label: Strings.final_amount,),
                    const CustomTextField(label: Strings.scheme,),

                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: const EdgeInsets.all(15),
                      child:
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child:
                            Container(
                              height: 40,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: colorPrimary,
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(color: colorPrimary)
                              ),
                              child: TextButton(
                                  child: const Text(
                                      Strings.cancel,
                                      style: TextStyle(fontSize: 14,
                                          color: colorPrimary,
                                          fontFamily: 'Poppins-Regular',
                                          fontWeight: FontWeight.normal
                                      )
                                  ),
                                  style: ButtonStyle(
                                      backgroundColor: MaterialStateProperty.all<Color>(Colors.white),
                                      // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                      foregroundColor: MaterialStateProperty.all<Color>(colorPrimary),
                                      fixedSize: MaterialStateProperty.all(const Size(200, 40)),
                                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(50.0),
                                            // side: BorderSide(color: colorPrimary),
                                          )
                                      )
                                  ),
                                  onPressed: () => {
                                    Navigator.pop(context)
                                  }
                              ),
                            ),),

                          const SizedBox(width: 15,),

                          Expanded(child:
                          GradientButton(
                              onPressed: () {
                                // Navigator.push(
                                //     context, MaterialPageRoute(builder: (context) => TrackDelivery()));
                              },
                              height: 40,
                              borderRadius: BorderRadius.circular(20),
                              child: const Text(Strings.submit,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.normal))
                          ))
                        ],
                      ),),
                    // SizedBox(
                    //   height: 30,
                    // ),

                  ],
                ),
              )
          ));
    });

  }
}