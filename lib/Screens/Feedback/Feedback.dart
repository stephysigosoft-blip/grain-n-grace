
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../Resource/Strings.dart';
import '../../Resource/colors.dart';

import '../Widgets/GradientButton.dart';

class Feedback extends StatefulWidget {
  const Feedback({Key? key}) : super(key: key);

  @override
  State<Feedback> createState() => _FeedbackState();
}

class _FeedbackState extends State<Feedback> {
  var phoneController = TextEditingController();
  bool loading = true;
  bool _obscureText = true;
  bool valuefirst = true;
  String _password = '';

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  String? selectedCompany = 'Grain n grace' ;
  List<String> companyName = ['Grain n grace', 'Grain n grace 2'];

  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.infinity,
                  height: 300,
                  child: Image.asset('lib/Assets/Images/login.png'),
                ),
                SizedBox(height: 40,),
                Text(
                  Strings.login,
                  style: TextStyle(
                      color: colorPrimary,
                      fontSize: 20,
                      fontFamily: 'Poppins-Regular',
                      fontWeight: FontWeight.bold),),
                SizedBox(height: 20,),
                Text(
                  Strings.continueWith,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: colorPrimary,
                      fontSize: 14,
                      fontFamily: 'Poppins-Regular',
                      fontWeight: FontWeight.w500),),
                Container(
                  width: double.infinity,
                  height: 60,
                  margin: EdgeInsets.only(top: 6.h,left: 15,right: 15),
                  padding:  EdgeInsets.only(
                      left: 15, right: 15, top: 10, bottom: 10),
                  // margin: EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(
                          Radius.circular(80)),
                      border: Border.all(color: Colors.grey.shade300)
                  ),
                  child:Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Strings.companyName,
                        style: TextStyle(
                            color: colorPrimary,
                            fontSize: 12,
                            fontFamily: 'Poppins-Regular',
                            fontWeight: FontWeight.bold),),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: DropdownButtonHideUnderline(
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
                                    value: selectedCompany,
                                    style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 14.0,
                                        fontFamily: "Poppins-Regular"),
                                    hint: Text("typeOfIssue",style: TextStyle(color: Colors.black),),
                                    items: companyName.map((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        selectedCompany = newValue!;
                                      });
                                    },
                                  )),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(top: 2.h,left: 15,right: 15),
                  height: 45,
                  padding: EdgeInsets.all(5),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(20.0))),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 0),
                          child: TextField(
                            style: TextStyle(color: colorPrimary),
                            cursorColor: Colors.black,
                            // maxLength: 10,
                            inputFormatters: <TextInputFormatter>[
                              LengthLimitingTextInputFormatter(10),
                              FilteringTextInputFormatter.digitsOnly],
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.only(bottom: 12),
                              hintText: Strings.username,
                              fillColor: Colors.transparent,
                              filled: true,
                              hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: colorPrimary,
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
                            controller: phoneController,
                            textInputAction: TextInputAction.next,
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 2.h, left: 15, right: 15),
                  height: 45,
                  child: TextFormField(
                    keyboardType: TextInputType.text,
                    cursorColor: Colors.black,
                    inputFormatters: <TextInputFormatter>[
                      LengthLimitingTextInputFormatter(16),
                    ],
                    decoration: InputDecoration(
                      contentPadding:
                      const EdgeInsets.only(left: 10.0, right: 10),
                      labelText: Strings.paswd,
                      fillColor: Colors.white,
                      filled: true,
                      labelStyle: TextStyle(
                          fontFamily: 'Poppins-Regular',
                          fontSize: 14,
                          color: colorPrimary),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                          )),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Colors.grey,
                        ),
                        onPressed: _toggle,
                      ),
                    ),
                    validator: (password) {
                      Pattern pattern =
                          r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
                      RegExp regex = new RegExp(pattern.toString());
                      if (password!.isEmpty) {
                        return Strings.enterpswd;
                      } else if (!regex.hasMatch(password))
                        return Strings.entervalidpswd;
                      else
                        return null;
                    },
                    onChanged: (value) => _password = value,
                    onSaved: (password) => _password = password!,
                    textInputAction: TextInputAction.done,
                    obscureText: _obscureText,
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 15,right: 15,top: 6.h),
                  child:

                  GradientButton(
                      width: double.infinity,
                      onPressed: () {
                        /* Navigator.push(
                          context, MaterialPageRoute(builder: (context) => Home()));*/
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Text(Strings.login.toUpperCase(),
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.w600))
                  ),

                ),
                SizedBox(
                  height: 50,
                ),

              ],
            ),
          )
      );
    });
  }
}
