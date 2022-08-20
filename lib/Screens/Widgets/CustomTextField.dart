import 'package:flutter/material.dart';
import '../../Resource/colors.dart';
import '../../Utils/Utils.dart';
class CustomTextField extends StatelessWidget {
  final BorderRadiusGeometry? borderRadius;
  final double height;
  final TextEditingController? controller;
  final String label;
  final TextInputType? textInputType;
  final bool isRequired;
  final Color fillColor;

  const CustomTextField({
    Key? key,
    this.borderRadius,
    this.height = 45.0,
    this.controller,
    required this.label,
    this.textInputType = TextInputType.text,
    this.isRequired = false,
    this.fillColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final borderRadius = this.borderRadius ?? BorderRadius.circular(0);
    return Container(
      margin: EdgeInsets.only(top: 15,left: 15,right: 15),
      height: height,
      padding: EdgeInsets.all(0),
      alignment: Alignment.centerLeft,
      child: TextField(
        style: TextStyle(color: colorPrimary),
        cursorColor: Colors.black,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(10),
          label:  RichText(
              text: TextSpan(
                  style: TextStyle(color: Colors.black),
                  text: label,
                  children: [
                    TextSpan(text:isRequired? ' *':"", style: TextStyle(color: Colors.red))
                  ])),
          fillColor: fillColor,
          filled: true,
          border: InputBorder.none,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30.0)),
            borderSide: BorderSide(color: colorPrimaryDark.withOpacity(0.2), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30.0)),
            borderSide: BorderSide(color: colorPrimaryDark.withOpacity(0.2), width: 1),
          ),
        ),
        keyboardType: TextInputType.text,
        controller: controller,
        textInputAction: TextInputAction.next,
      ),
    );

  }
}