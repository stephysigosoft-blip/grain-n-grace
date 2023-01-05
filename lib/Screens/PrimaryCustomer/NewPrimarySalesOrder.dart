import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grain_n_grace/Screens/Widgets/GradientButton.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:sizer/sizer.dart';

import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class NewPrimaryCustomer extends StatefulWidget {
  const NewPrimaryCustomer({Key? key}) : super(key: key);

  @override
  State<NewPrimaryCustomer> createState() => _NewPrimaryCustomerState();
}

class _NewPrimaryCustomerState extends State<NewPrimaryCustomer> {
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
                Navigator.of(context).pop(true);
              },
              child: const Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
              ),
            ),
            title:  const Text(Strings.newPrimaryCustomer,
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
                    const CustomTextField(label: Strings.fullName,isRequired: true,),
                    const CustomTextField(label: Strings.company,fillColor: textfieldGrey,),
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
                            hintText: Strings.customerGroup,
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
                        selectedItem: Strings.customerGroup,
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
                            hintText: Strings.territory,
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
                        selectedItem: Strings.territory,
                      ),
                    ),
                    const CustomTextField(label: Strings.taxID,),
                    const CustomTextField(label: Strings.GSTcategory,),
                    const CustomTextField(label: Strings.primaryAddressAndContactDetails,isRequired: true,),
                    Container(
                      margin: EdgeInsets.only(top: 15,left: 15,right: 15),
                      height: 45,
                      padding: EdgeInsets.all(5),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                          color: Colors.white,

                          border: Border.all(
                            color: colorPrimaryDark.withOpacity(0.2),
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(20.0))),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                isExpanded: false,
                                icon: Image.asset(
                                    'lib/Assets/Images/upanddownarrow.png',
                                    height: 13.0,
                                    // width: 13.0,
                                    color: Colors.grey.shade600
                                  // color: Colors.white
                                ),
                                iconSize: 24,
                                value: selectedCountryCode,
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 14.0,
                                    fontFamily: "Poppins-Regular"),
                                hint: Text('+252 ',style: TextStyle(color: Colors.black),),
                                items: ['+91 ', '+971 '].map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    selectedCountryCode = newValue!;
                                  });
                                },
                              )),
                          Container(height: double.infinity, child: VerticalDivider(color: Colors.grey.shade600)),
                          Expanded(
                            child: Padding(
                              padding:  EdgeInsets.symmetric(horizontal: 0),
                              child: TextField(
                                style: TextStyle(color: Colors.black),
                                cursorColor: Colors.black,
                                // maxLength: 10,
                                inputFormatters: <TextInputFormatter>[
                                  LengthLimitingTextInputFormatter(10),
                                  FilteringTextInputFormatter.digitsOnly],
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.only(bottom: 12),
                                  // hintText: Strings.mobile,
                                  fillColor: Colors.transparent,
                                  floatingLabelBehavior: FloatingLabelBehavior.never,
                                  label: getRequiredLabel(Strings.mobile),
                                  // alignLabelWithHint: true,
                                  filled: true,
                                  labelStyle: TextStyle(
                                      fontSize: 0,
                                      color: Colors.grey.shade600,
                                      fontFamily: 'Poppins-Regular'),
                                  border: InputBorder.none,
                                  // counterText: "",
                                  // enabledBorder: OutlineInputBorder(
                                  //   borderRadius:
                                  //   BorderRadius.all(Radius.circular(20.0)),
                                  //   borderSide: BorderSide(
                                  //       width: 1.0, color: Colors.grey.shade300),
                                  // ),
                                  // border: OutlineInputBorder.n,
                                  // focusedBorder: OutlineInputBorder(
                                  //     borderRadius: BorderRadius.circular(20.0),
                                  //     borderSide: BorderSide(
                                  //         width: 1.0,
                                  //         color: Colors.grey.shade300)),

                                  //fillColor: Colors.green
                                ),
                                keyboardType: TextInputType.number,
                                textInputAction: TextInputAction.next,
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                    const CustomTextField(label: Strings.emailID,),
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
                            hintText: Strings.customerGroup,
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
                        selectedItem: Strings.route,
                      ),
                    ),

                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.only(
                          top: 2.h, left: 15, right: 15),
                      padding: const EdgeInsets.only(
                          left: 10, right: 10, top: 10, bottom: 10),
                      // margin: EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.all(Radius.circular(10)),
                        border: Border.all(color: colorPrimaryDark.withOpacity(0.2))
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            "lib/Assets/Images/addPhoto.png",
                            height: 100,
                            width: 100,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Expanded(
                              child: Column(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    Strings.uploadPhoto,
                                    style: TextStyle(
                                        color: colorPrimaryDark,
                                        fontSize: 15,
                                        fontFamily: 'Poppins-Regular',
                                        fontWeight: FontWeight.normal),
                                  ),

                                ],
                              ))
                        ],
                      ),
                    ),


                    const SizedBox(
                      height: 50,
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