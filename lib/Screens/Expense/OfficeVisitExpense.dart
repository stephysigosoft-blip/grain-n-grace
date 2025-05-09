import 'dart:convert';
import 'dart:io';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:grain_n_grace/Controllers/OfficeExpenseController.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/Notifications/NotificationsListing.dart';
import 'package:grain_n_grace/Screens/Third%20Customer/widgets.dart';
import 'package:grain_n_grace/Screens/Widgets/CustomTextField.dart';
import 'package:grain_n_grace/Screens/Widgets/GradientButton.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/HelperController.dart';

class OfficeVisitExpense extends StatefulWidget {
  OfficeVisitExpense({Key? key}) : super(key: key);

  @override
  State<OfficeVisitExpense> createState() => _OfficeVisitExpenseState();
}

class _OfficeVisitExpenseState extends State<OfficeVisitExpense> {
  DateTime? selectedDate;
  final modeDropDownKey = GlobalKey<DropdownSearchState>();
  Key dropdownKey = UniqueKey();
  RxnString selectedValue = RxnString(null);

  @override
  Widget build(BuildContext context) {
    return Sizer(
        builder: (context, orientation, deviceType) => Scaffold(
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
                Strings.officeVisitExpense,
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
            body: GetBuilder<OfficeExpenseController>(
              init: OfficeExpenseController(),
              initState: (state) {
                Get.put(OfficeExpenseController()).getNameAndDesignation();
                Get.put(HelperContrller())
                    .getModes()
                    .then((value) => state.controller?.modesList.addAll(value));
              },
              didChangeDependencies: (state) async {
                await state.controller?.getClaimTypes();
              },
              builder: (controller) => Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 20,
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              color: Color(0xffD9D9D9),
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(
                                color: Colors.grey.shade400,
                              )),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: TextField(
                              readOnly: true,
                              controller: controller.nameController,
                              decoration: InputDecoration(
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  hintText: Strings.name,
                                  hintStyle: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 14,
                                  )),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              color: Color(0xffD9D9D9),
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(
                                color: Colors.grey.shade400,
                              )),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: TextField(
                              controller: controller.designationController,
                              readOnly: true,
                              decoration: InputDecoration(
                                  enabledBorder: InputBorder.none,
                                  border: InputBorder.none,
                                  hintText: Strings.designation,
                                  hintStyle: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 14,
                                  )),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              color: Color(0xffD9D9D9),
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(
                                color: Colors.grey.shade400,
                              )),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: TextFormField(
                              readOnly: true,
                              onTap: () async {
                                selectedDate = await showDatePicker(
                                    context: context,
                                    initialDate: selectedDate ?? DateTime.now(),
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime(2100));
                                if (selectedDate != null) {
                                  controller.dateController.text =
                                      DateFormat('dd MMM yyyy')
                                          .format(selectedDate!);
                                }
                              },
                              controller: controller.dateController,
                              decoration: InputDecoration(
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  hintText: Strings.date,
                                  hintStyle: TextStyle(
                                    fontFamily: "Poppins-Regular",
                                    fontSize: 14,
                                  )),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 15, left: 15, right: 15),
                          child: Container(
                            height: 60,
                            child: DropdownSearch<Modes>(
                              key: modeDropDownKey,
                              popupProps: PopupProps.menu(
                                showSelectedItems: false,
                                showSearchBox: true,
                              ),
                              itemAsString: (Modes modes) => modes.name,
                              items: controller.modesList,
                              dropdownDecoratorProps: DropDownDecoratorProps(
                                dropdownSearchDecoration: InputDecoration(
                                  fillColor: Colors.white,
                                  filled: true,
                                  border: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  errorBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  enabledBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(80)),
                                      borderSide: BorderSide(
                                          color: Colors.grey.shade300)),
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 15),
                                  label: RichText(
                                      text: TextSpan(
                                          text: Strings.mode,
                                          style: TextStyle(color: Colors.black),
                                          children: [
                                        // TextSpan(
                                        //   text: ' *',
                                        //   style: TextStyle(color: Colors.red),
                                        // )
                                      ])),
                                ),
                              ),
                              dropdownButtonProps: DropdownButtonProps(
                                icon: Image.asset(
                                  'lib/Assets/Images/upanddownarrow.png',
                                  height: 14,
                                  width: 14,
                                  color: Colors.grey.shade900,
                                ),
                              ),
                              onChanged: (Modes? value) {
                                controller.mode = value!.name;
                                controller.modes = value;
                                controller.fareController.text =
                                    value.fare.toString();
                                print(controller.distributor_name);
                              },
                              selectedItem: controller.modes,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        CustomTextField(
                          controller: controller.fromPlaceController,
                          label: Strings.fromPlaceName,
                          isRequired: false,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        CustomTextField(
                          controller: controller.toPlaceController,
                          label: Strings.toPlaceName,
                          isRequired: false,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        CustomTextField(
                          controller: controller.kilometerController,
                          label: Strings.kilometer,
                          isRequired: false,
                          textInputType: TextInputType.number,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        CustomTextField(
                          controller: controller.fareController,
                          label: Strings.fare,
                          isRequired: false,
                          fillColor: Colors.grey.shade400,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: controller.dropdownItems.length,
                          itemBuilder: (context, index) {
                            var image =
                                (controller.attachmentslist.length > index)
                                    ? controller.attachmentslist[index]
                                    : null;
                            double Value = 0.00;
                            return Column(
                              children: [
                                CustomTextField(
                                  textInputType: TextInputType.number,
                                  label: controller.dropdownItems[index],
                                  isRequired: false,
                                  onChanged: (value) {
                                    if (value != null && value.isNotEmpty) {
                                      Value = double.parse(value);
                                      if (index >= 0 &&
                                          index <
                                              controller
                                                  .attachmentslist.length) {
                                        String? imagePath = controller
                                            .attachmentslist[index]?.path;
                                        File imageFile = File(imagePath ?? "");
                                        List<int> imageBytes =
                                            imageFile.readAsBytesSync();
                                        controller.base64Image =
                                            base64Encode(imageBytes);
                                      }
                                      controller.addOrUpdateExpense(
                                          expenseDate: controller
                                              .convertDateFormat(controller
                                                  .dateController.text),
                                          amount: Value ?? 0.00,
                                          expenseType:
                                              controller.dropdownItems[index],
                                          fileType: "jpg",
                                          description: "Expense",
                                          image: controller.base64Image);
                                      print(controller.expensesToSend);
                                      print(controller.dateController.text);
                                    }
                                  },
                                ),
                                InkWell(
                                  onTap: () {
                                    showDialouge(context, index);
                                    controller.addOrUpdateExpense(
                                        expenseDate:
                                            controller.convertDateFormat(
                                                controller.dateController.text),
                                        amount: Value ?? 0.00,
                                        expenseType:
                                            controller.dropdownItems[index],
                                        fileType: "jpg",
                                        description: "Expense",
                                        image: controller.base64Image);
                                    print(controller.expensesToSend);
                                    print(controller.dateController.text);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    margin: EdgeInsets.symmetric(
                                        horizontal: 15, vertical: 10),
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10)),
                                      border: Border.all(
                                          color: colorPrimaryDark
                                              .withOpacity(0.2)),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        image != null
                                            ? Image.file(
                                                controller
                                                    .attachmentslist[index]!,
                                                height: 100,
                                                width: 100,
                                                fit: BoxFit.fill,
                                              )
                                            : Image.asset(
                                                "lib/Assets/Images/addPhoto.png",
                                                height: 100,
                                                width: 100,
                                                fit: BoxFit.fill,
                                              ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                (controller.attachmentslist
                                                            .length >
                                                        index)
                                                    ? controller
                                                        .attachmentslist[index]
                                                        .toString()
                                                    : Strings.attachbillifany,
                                                style: TextStyle(
                                                  color: colorPrimaryDark,
                                                  fontSize: 15,
                                                  fontFamily: 'Poppins-Regular',
                                                  fontWeight: FontWeight.normal,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        DropDownWidgetWithStringValue(
                          key: dropdownKey,
                          hintText: Strings.addBill,
                          labelText: Strings.addBill,
                          icon: Image.asset(
                            'lib/Assets/Images/upanddownarrow.png',
                            height: 14,
                            width: 14,
                            color: Colors.grey.shade900,
                          ),
                          itemAsString: (value) {
                            return value;
                          },
                          selectedItem: selectedValue.value,
                          items: controller.expenseType,
                          onChanged: (value) {
                            if (value != null) {
                              controller.dropdownItems.add(value);
                              controller.expenseType.remove(value);
                              selectedValue.value = null;
                              value = null;
                              dropdownKey = UniqueKey();
                              controller.update();
                            }
                          },
                        ),
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(
                              horizontal: 15, vertical: 10),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            border: Border.all(
                                color: colorPrimaryDark.withOpacity(0.2)),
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
                              SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      Strings.attachbillifany,
                                      style: TextStyle(
                                        color: colorPrimaryDark,
                                        fontSize: 15,
                                        fontFamily: 'Poppins-Regular',
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 35,
                        ),
                        Container(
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
                                      border: Border.all(color: colorPrimary)),
                                  child: TextButton(
                                      child: const Text(Strings.cancel,
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: colorPrimary,
                                              fontFamily: 'Poppins-Regular',
                                              fontWeight: FontWeight.normal)),
                                      style: ButtonStyle(
                                          backgroundColor:
                                              MaterialStateProperty.all<Color>(
                                                  Colors.white),
                                          // padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.only(left: 60,right: 60,)),
                                          foregroundColor:
                                              MaterialStateProperty.all<Color>(
                                                  colorPrimary),
                                          fixedSize: MaterialStateProperty.all(
                                              const Size(200, 40)),
                                          shape: MaterialStateProperty.all<
                                                  RoundedRectangleBorder>(
                                              RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(50.0),
                                            // side: BorderSide(color: colorPrimary),
                                          ))),
                                      onPressed: () =>
                                          {Navigator.pop(context)}),
                                ),
                              ),
                              const SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                  child: GradientButton(
                                      onPressed: () {
                                        controller.createOfficeExpense();
                                      },
                                      height: 40,
                                      borderRadius: BorderRadius.circular(20),
                                      child: const Text(Strings.submit,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontFamily: 'Poppins-Regular',
                                              fontWeight: FontWeight.normal))))
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30,
                        )
                      ],
                    ),
                  )),
            )));
  }

  //show popup dialog
  void showDialouge(BuildContext context, int index) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return GetBuilder<OfficeExpenseController>(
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
                              controller.getImage(ImageSource.gallery, index);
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
                              controller.getImage(ImageSource.camera, index);
                              print(index);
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
}
