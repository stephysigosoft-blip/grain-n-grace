
import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/HelperController.dart';
import '../../Model/TaxTemplateModel.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Widgets/GradientButton.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onTap1;
  final String title;
  const AppBarWidget({
    super.key,
    required this.onTap1,
    required this.title,
  });
  @override
  Widget build(BuildContext context) {
    return AppBar(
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
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontFamily: 'Poppins-Regular',
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        InkWell(
          onTap: onTap1,
          child: Container(
            margin: const EdgeInsets.only(right: 15),
            child: Image.asset(
              'lib/Assets/Images/bell.png',
              width: 25,
              height: 25,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}





class DropDownWidget extends StatelessWidget {
  final String hintText;
  final String labelText;
  final Image icon;
  final String Function(Customer) itemAsString;
  final Customer? selectedItem;
  final List<Customer> items;
  final void Function(Customer?)? onChanged;
  final String? Function(Customer?)? validator;
  final bool isRequired;

  // Constructor with required parameters
  const DropDownWidget({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.icon,
    required this.itemAsString,
    required this.items,
    this.onChanged,
    this.validator,  this.selectedItem,
    required this.isRequired
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
      child: DropdownSearch<Customer>(
        popupProps: PopupProps.menu(
          showSelectedItems: false,
          showSearchBox: true,
          searchDelay: Duration(microseconds: 500),
        ),
        dropdownButtonProps: DropdownButtonProps(
          icon: icon,
        ),
        itemAsString: itemAsString,
        items: items,
        onChanged: onChanged,
        validator: validator,
        selectedItem: selectedItem ,
        dropdownDecoratorProps: DropDownDecoratorProps(
          dropdownSearchDecoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.only(left: 15, right: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            hintText: hintText,
            label:RichText(
              text: TextSpan(
                text: labelText,
                style: TextStyle(color: Colors.black),
                children: isRequired
                    ? [
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: Colors.red),
                  ),
                ]
                    : [],
              ),
            ),

          ),
        ),
      ),
    );
  }
}


class ExpansionTileRowWidget extends StatelessWidget {
  final String text1;
  final String text2;

  const ExpansionTileRowWidget({
    super.key,
    required this.text1,
    required this.text2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10, right: 10, bottom: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(text1,
                style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                    fontFamily: "Poppins-Regular")),
          ),
          const Text(" : ",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 13,
                  fontWeight: FontWeight.normal,
                  fontFamily: "Poppins-Regular")),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            flex: 3,
            child: Text(text2,
                textAlign: TextAlign.start,
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Poppins-Regular")),
          ),
        ],
      ),
    );
  }
}

class EditButton extends StatelessWidget {
  final VoidCallback onPressed;

  const EditButton({
    super.key,
    required this.onPressed, // mark onPressed as required
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 70,
      margin: const EdgeInsets.only(
        top: 10,
        bottom: 0,
      ),
      alignment: Alignment.centerRight,
      decoration: BoxDecoration(
        color: colorPrimary,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: colorPrimary),
      ),
      child: TextButton(
        child: Text(
          Strings.edit,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            color: colorPrimary,
            fontFamily: 'Poppins-Regular',
            fontWeight: FontWeight.normal,
          ),
        ),
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(lightprimaryColor),
          foregroundColor: MaterialStateProperty.all<Color>(colorPrimary),
          fixedSize: MaterialStateProperty.all(const Size(70, 30)),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0),
            ),
          ),
        ),
        onPressed:onPressed,  // Use the passed onPressed function
      ),
    );
  }
}


class LoadingWidget extends StatelessWidget {
  const LoadingWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 250),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}


class DropDownWidgetWithTypeItem extends StatelessWidget {
  final String hintText;
  final String labelText;
  final Image icon;
  final String Function(ItemData) itemAsString;
  final List<ItemData> items;
  final void Function(ItemData?)? onChanged;
  final ItemData? selectedItem;
  final String? Function(ItemData?)? validation;
  const DropDownWidgetWithTypeItem({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.icon,
    required this.itemAsString,
    required this.items,
    this.onChanged,
    this.selectedItem, this.validation
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
      child: DropdownSearch<ItemData>(
        selectedItem:selectedItem,
        dropdownButtonProps: DropdownButtonProps(
          icon: icon,
        ),
        itemAsString: itemAsString,
        items: items,
        onChanged: onChanged,
        validator: validation,
        dropdownDecoratorProps: DropDownDecoratorProps(
          dropdownSearchDecoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.only(left: 15, right: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            hintText: hintText,
            label: RichText(
                text: TextSpan(text:labelText, style: TextStyle(color: Colors.black), children: [
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: Colors.red),
                  )
                ])),
          ),
        ),
      ),
    );
  }
}



class DropDownWidgetWithTaxTemplate extends StatelessWidget {
  final String hintText;
  final String labelText;
  final Image icon;
  final String Function(TaxTemplateData) itemAsString;
  final List<TaxTemplateData> items;
  final void Function(TaxTemplateData?)? onChanged;
  final TaxTemplateData? selectedItem;
  final String? Function(String?)? validator;

  const DropDownWidgetWithTaxTemplate({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.icon,
    required this.itemAsString,
    required this.items,
    this.onChanged,
    this.selectedItem, this.validator
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
      child: DropdownSearch<TaxTemplateData>(
        selectedItem: selectedItem,
        dropdownButtonProps: DropdownButtonProps(
          icon: icon,
        ),
        itemAsString: itemAsString,
        items: items,
        onChanged:onChanged,
        dropdownDecoratorProps: DropDownDecoratorProps(
          dropdownSearchDecoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.only(left: 15, right: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            hintText: hintText,
            label: Text(
              labelText,
              style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontFamily: 'Poppins-Regular',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AddNewItemButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String buttonText;

  const AddNewItemButton({
    super.key,
    required this.onPressed,
    required this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 15, top: 15),
      child: Align(
        alignment: Alignment.topRight,
        child: GradientButton(
          onPressed: onPressed, // Using the passed onPressed function
          height: 40,
          width: 140,
          borderRadius: BorderRadius.circular(20),
          child: Text(
            buttonText, // Using the passed buttonText value
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontFamily: 'Poppins-Bold',
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}





class CancelAndSubmitButtonSet extends StatelessWidget {
  final VoidCallback onCancelPressed;
  final VoidCallback onSavePressed;

  const CancelAndSubmitButtonSet({
    super.key,
    required this.onCancelPressed, // onCancelPressed is a required parameter
    required this.onSavePressed,   // onSavePressed is a required parameter
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colorPrimary,
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: colorPrimary),
              ),
              child: TextButton(
                child: const Text(
                  Strings.cancel,
                  style: TextStyle(
                    fontSize: 14,
                    color: colorPrimary,
                    fontFamily: 'Poppins-Regular',
                    fontWeight: FontWeight.normal,
                  ),
                ),
                style: ButtonStyle(
                  backgroundColor:
                  MaterialStateProperty.all<Color>(Colors.white),
                  foregroundColor:
                  MaterialStateProperty.all<Color>(colorPrimary),
                  fixedSize: MaterialStateProperty.all(const Size(200, 40)),
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                  ),
                ),
                onPressed: onCancelPressed, // Using onCancelPressed callback
              ),
            ),
          ),
          const SizedBox(
            width: 15,
          ),
          Expanded(
            child: GradientButton(
              onPressed: onSavePressed, // Using onSavePressed callback
              height: 40,
              borderRadius: BorderRadius.circular(20),
              child: const Text(
                Strings.submit,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontFamily: 'Poppins-Regular',
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}




class DropDownWidgetWithStringValue extends StatelessWidget {
  final String hintText;
  final String labelText;
  final Image icon;
  final String Function(String)  itemAsString;
  final List<String> items;
  final void Function(String?)?  onChanged;
  final String? selectedItem;
  final String? Function(String?)? validation;
  const DropDownWidgetWithStringValue({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.icon,
    required this.itemAsString,
    required this.items,
    this.onChanged,
    this.selectedItem,
    this.validation
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
      child: DropdownSearch<String>(
        dropdownButtonProps: DropdownButtonProps(
          icon: icon,
        ),
        selectedItem: selectedItem,
        itemAsString: itemAsString,
        items: items,
        onChanged:onChanged,
        validator: validation,
        dropdownDecoratorProps: DropDownDecoratorProps(
          dropdownSearchDecoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.only(left: 15, right: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            hintText: hintText,
            label: RichText(
                text: TextSpan(text:labelText, style: TextStyle(color: Colors.black), children: [
                ])),
          ),
        ),
      ),
    );
  }
}

class AttachBillWidget extends StatelessWidget {
  final VoidCallback onTap;
  final List<Widget> rowChildren;

  const AttachBillWidget({
    super.key,
    required this.onTap,
    required this.rowChildren,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // Using onTap parameter
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(10)),
          border: Border.all(color: colorPrimaryDark.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: rowChildren
        ),
      ),
    );
  }
}





class DropDownWidgetWithEmployee extends StatelessWidget {
  final String hintText;
  final String labelText;
  final Image icon;
  final String Function(Employee) itemAsString;
  final Employee? selectedItem;
  final List<Employee> items;
  final void Function(Employee?)? onChanged;
  final String Function(Employee?)? validator;
  final bool isRequired;

  // Constructor with required parameters
  const DropDownWidgetWithEmployee({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.icon,
    required this.itemAsString,
    required this.items,
    this.onChanged,
    this.validator,  this.selectedItem,
    required this.isRequired
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
      child: DropdownSearch<Employee>(
        popupProps: PopupProps.menu(
          showSelectedItems: false,
          showSearchBox: true,
          searchDelay: Duration(microseconds: 500),
        ),
        dropdownButtonProps: DropdownButtonProps(
          icon: icon,
        ),
        itemAsString: itemAsString,
        items: items,
        onChanged: onChanged,
        validator: validator,
        selectedItem: selectedItem ,
        dropdownDecoratorProps: DropDownDecoratorProps(
          dropdownSearchDecoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.only(left: 15, right: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(80)),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            hintText: hintText,
            label:RichText(
              text: TextSpan(
                text: labelText,
                style: TextStyle(color: Colors.black),
                children: isRequired
                    ? [
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: Colors.red),
                  ),
                ]
                    : [],
              ),
            ),

          ),
        ),
      ),
    );
  }
}




