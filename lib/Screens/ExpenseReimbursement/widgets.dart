
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:image_picker/image_picker.dart';

import '../../Controllers/ExpenseReimbursementController.dart';
import '../../Resource/colors.dart';

class ExpenseTextFieldWidget extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final void Function()? onEditingComplete;

  const  ExpenseTextFieldWidget({
    super.key,
    this.controller,
    required this.hintText,
    this.onEditingComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(10),
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.black, fontSize: 13),
          labelText: hintText,
          labelStyle: const TextStyle(color: Colors.black, fontSize: 13),
          fillColor: Colors.white,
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
        onEditingComplete: () {
          // Call the passed function when editing is complete
          if (onEditingComplete != null) {
            onEditingComplete!();
          }
          // Optionally, you can unfocus to dismiss the keyboard
          FocusScope.of(context).unfocus();
        },
        textInputAction: TextInputAction.next,
      ),
    );
  }
}




//show popup dialog
void showDialouge(BuildContext context,int index) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return GetBuilder<ExpenseReimbursementController>(
            builder: (controller) => AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              title: Text('Please choose media to select',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Poppins-Regular',
                      fontWeight: FontWeight.bold)),
              content: Container(
                height: MediaQuery.of(context).size.height / 6,
                child: Column(
                  children: [
                    ElevatedButton(
                      //if user click this button, user can upload image from gallery
                      onPressed: () {
                        Navigator.pop(context);
                        controller.getImageForEdit(ImageSource.gallery,index);
                      },
                      child: Row(
                        children: [
                          Icon(Icons.image),
                          Text('  From Gallery',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: 'Poppins-Regular',
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      //if user click this button. user can upload image from camera
                      onPressed: () {
                        Navigator.pop(context);
                        controller.getImageForEdit(ImageSource.camera,index);
                      },
                      child: Row(
                        children: [
                          Icon(Icons.camera),
                          Text('  From Camera',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: 'Poppins-Regular',
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ));
      });
}

