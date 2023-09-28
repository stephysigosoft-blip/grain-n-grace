import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grain_n_grace/Screens/Widgets/GradientButton.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/HelperController.dart';
import '../../Controllers/SalesOrderController.dart';
import '../../Model/ViewStockReturnModel.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class EditStockReturn extends StatefulWidget {
  final StockReturn data;
  const EditStockReturn({Key? key, required this.data}) : super(key: key);

  @override
  State<EditStockReturn> createState() => EditStockReturnState();
}

class EditStockReturnState extends State<EditStockReturn> {
  TextEditingController manufactureDateController = TextEditingController();

  String manufactureDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

  Future<DateTime?> _selectMonth(BuildContext context) async {
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(Duration(days: 1000)),
    );
    return d;
  }

  @override
  void initState() {
    if (widget.data.manufacturingDate != null) {
      manufactureDateController.text =
          DateFormat('dd MMM yyyy').format(widget.data.manufacturingDate!);
    }
    if (widget.data.itemName != 'No result') {
      itemName = ItemData(
          itemName: widget.data.itemName, itemCode: widget.data.itemCode);
    }
    super.initState();
  }

  final formKey = GlobalKey<FormState>();

  ItemData? itemName;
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
            title: const Text(
              Strings.newStockReturn,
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
                  margin: const EdgeInsets.only(right: 15),
                  child: Image.asset(
                    'lib/Assets/Images/bell.png',
                    width: 25,
                    height: 25,
                  ),
                ),
              )
            ],
          ),
          body: GetBuilder<SalesOrderController>(
            init: SalesOrderController(),
            initState: (_) {},
            didChangeDependencies: (state) async {
              // await getSavedObject('fullName').then((value) {
              //   state.controller?.salePersonController.text = value ?? "";
              // });
              // await Get.put(HelperContrller()).customerIdAndName().then(
              //     (value) => state.controller?.customerIdAndName.addAll(value));
              await Get.put(HelperContrller()).itemNameAndCode().then((value) {
                // value.forEach((element) {
                // if (element.itemName == widget.data.itemName) {
                // itemName = ItemData(
                //     itemName: widget.data.itemName,
                //     itemCode: element.itemCode);
                // print('item ${itemName?.itemCode} ${itemName?.itemName}');
                // }
                // });
                state.controller?.itemCode = widget.data.itemCode;
                state.controller?.itemCodeType.addAll(value);
              });
              if (widget.data.qualityIssue != 'No result') {
                state.controller?.qualityIssueController.text =
                    widget.data.qualityIssue;
              }
              state.controller?.quantityController.text =
                  widget.data.itemQuantity;
              state.controller?.update();
            },
            builder: (controller) {
              return SingleChildScrollView(
                  child: Container(
                color: bgGray,
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: DropdownSearch<ItemData>(
                            popupProps: const PopupProps.menu(
                              showSelectedItems: false,
                              searchDelay: Duration(microseconds: 500),
                              showSearchBox: true,
                            ),
                            itemAsString: (item) => item.itemName,
                            items: controller.itemCodeType,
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
                                      borderSide: BorderSide(color: Colors.grey.shade300)),
                                  enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                  label: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.itemName, children: [])),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                            ),
                            validator: (value) {
                              if (value == null) {
                                return "Enter the ${Strings.itemName}";
                              }
                              return null;
                            },
                            dropdownButtonProps: DropdownButtonProps(
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            onChanged: (value) {
                              controller.itemName = value?.itemName??"";
                              print('${value!.itemName}');
                              print('${value!.stockUom}');

                              controller.itemCode = value.itemCode;
                              controller.skuController.text = value.stockUom;
                              setState(() {});
                            },
                            selectedItem: itemName),
                      ),
                      SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: TextFormField(
                          style: TextStyle(color: Colors.black),
                          controller: manufactureDateController,
                          autocorrect: true,
                          onTap: () async {
                            var dateTime = await _selectMonth(context);
                            manufactureDate =
                                DateFormat('yyyy-MM-dd').format(dateTime!);
                            manufactureDateController.text =
                                DateFormat('dd MMM yyyy').format(dateTime);
                          },
                          textAlign: TextAlign.justify,
                          readOnly: true,
                          decoration: InputDecoration(
                            hintText: Strings.manufacturingDate,
                            hintStyle: TextStyle(
                                fontSize: 14,
                                color: colorPrimary,
                                fontFamily: 'Poppins-Regular'),
                            suffixIcon: Icon(
                              Icons.calendar_today_outlined,
                              color: colorPrimary,
                            ),
                            filled: true,
                            fillColor: Colors.white70,
                            contentPadding: EdgeInsets.all(10.0),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20.0)),
                              borderSide: BorderSide(
                                  color: Colors.grey.shade300, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20.0)),
                              borderSide: BorderSide(
                                  color: Colors.grey.shade300, width: 1),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      CustomTextField(
                        controller: controller.qualityIssueController,
                        label: Strings.qualityIssue,
                      ),
                      const SizedBox(height: 15),
                      CustomTextField(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        label: Strings.quantity,
                        controller: controller.quantityController,
                        textInputType: TextInputType.number,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Enter quantity";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 30),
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
                                        ))),
                                    onPressed: () => {Navigator.pop(context)}),
                              ),
                            ),
                            const SizedBox(
                              width: 15,
                            ),
                            Expanded(
                                child: GradientButton(
                                    onPressed: () {
                                      if (formKey.currentState!.validate()) {
                                        controller.editStockReturnAPI(
                                            namingSeires: widget.data.name,
                                            manufactureDate: manufactureDate);
                                      }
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
                    ],
                  ),
                ),
              ));
            },
          ));
    });
  }
}
