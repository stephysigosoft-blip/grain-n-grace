import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../Resource/colors.dart';

class CustomTextField extends StatelessWidget {
  final BorderRadiusGeometry? borderRadius;
  final double height;
  final TextEditingController? controller;
  final String label;
  final String? hintText;
  final TextInputType? textInputType;
  final bool isRequired;
  final Color fillColor;
  final EdgeInsetsGeometry? padding;
  final String? Function(String?)? validator;
  final String? Function(String?)? onChanged;
  final void Function ()? onEditComplete;
  final void Function (String)? onFieldSubmitted;
  final bool readOnly;
  final Function()? onTap;
  final int length;
  final String? initialValue;

  const CustomTextField({
    Key? key,
    this.borderRadius,
    this.height = 45.0,
    this.controller,
    required this.label,
    this.hintText,
    this.textInputType = TextInputType.text,
    this.isRequired = false,
    this.validator,
    this.fillColor = Colors.white,
    this.readOnly = false,
    this.length = 50,
    this.onTap,
    this.onChanged,
    this.onFieldSubmitted,
    this.initialValue,
    this.padding = const EdgeInsets.only(left: 15, right: 15, top: 10), this.onEditComplete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding!,
      child: TextFormField(
        inputFormatters: <TextInputFormatter>[
          LengthLimitingTextInputFormatter(length),
        ],
        readOnly: readOnly,
        textCapitalization: label == "Email ID"
            ? TextCapitalization.none
            : TextCapitalization.words,
        style: const TextStyle(color: colorPrimary),
        cursorColor: Colors.black,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(10),
          label: readOnly && controller!.text.isEmpty
              ? null
              : RichText(
                  text: TextSpan(
                      style: const TextStyle(color: Colors.black),
                      text: label,
                      children: [
                      TextSpan(
                          text: isRequired ? ' *' : "",
                          style: const TextStyle(color: Colors.red))
                    ])),
          hintText: readOnly ? label : null,
          hintStyle: TextStyle(color: Colors.black, fontSize: 13),
          fillColor: fillColor,
          filled: true,
          border: InputBorder.none,
          enabledBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(30.0)),
            borderSide:
                BorderSide(color: colorPrimaryDark.withOpacity(0.2), width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(30.0)),
            borderSide:
                BorderSide(color: colorPrimaryDark.withOpacity(0.2), width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(30.0)),
            borderSide:
                BorderSide(color: colorPrimaryDark.withOpacity(0.2), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(30.0)),
            borderSide:
                BorderSide(color: colorPrimaryDark.withOpacity(0.2), width: 1),
          ),
        ),
        onTap: onTap,
        keyboardType: label.contains("Email")
            ? TextInputType.emailAddress
            : textInputType,
        controller: controller,
        validator: validator,
        onChanged: onChanged,
        onEditingComplete: onEditComplete,
        onFieldSubmitted: onFieldSubmitted,
        textInputAction: TextInputAction.next,
        initialValue: initialValue,
      ),
    );
  }
}
