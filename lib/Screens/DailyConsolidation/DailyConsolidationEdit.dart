import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Controllers/HelperController.dart';
import '../../Controllers/SalesOrderController.dart';
import '../../Model/DailyConsolidationModel.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';
import '../Widgets/GradientButton.dart';

class DailyConsolidationEdit extends StatefulWidget {
  final DailyConsolidationData data;
  const DailyConsolidationEdit({
    Key? key,
    required this.data,
  }) : super(key: key);
  @override
  State<DailyConsolidationEdit> createState() => _DailyConsolidationEditState();
}

class _DailyConsolidationEditState extends State<DailyConsolidationEdit> {
  @override
  void initState() {
    if (widget.data.customerName != "No result" &&
        widget.data.customer != "No result") {
      customer = Customer(
        customerName: widget.data.customerName,
        customerId: widget.data.customer,
      );
    }
    if (widget.data.endCustomer != "No result") {
      secondaryCustomer = Customer(
          customerId: widget.data.endCustomer,
          customerName: 'Secondary Customer');
    }
    if (widget.data.itemName != "No result") {
      itemName =
          ItemData(itemName: widget.data.itemName, itemCode: "Item Code");
    }

    super.initState();
  }

  Customer? customer;
  Customer? secondaryCustomer;
  ItemData? itemName;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          'Edit Daily Consolidation',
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
      backgroundColor: bgGray,
      body: GetBuilder<SalesOrderController>(
        init: SalesOrderController(),
        initState: (_) {},
        didChangeDependencies: (state) async {
          state.controller?.quantityController.text =
              widget.data.quantity != "No result" ? widget.data.quantity : "";
          await Get.put(HelperContrller()).customerIdAndName().then(
              (value) => state.controller?.customerIdAndName.addAll(value));

          // await Get.put(HelperContrller())
          //     .secondaryCustomerIdAndName()
          //     .then((value) {
          //   state.controller?.secondaryCustomerIdAndName.addAll(value);
          //   value.forEach((element) {
          //     if (secondaryCustomer != null &&
          //         element.customerId == secondaryCustomer!.customerId) {
          //       state.controller?.secondaryCustomer = element.customerId;
          //       secondaryCustomer!.customerName = element.customerName;
          //     }
          //   });
          // });
          await Get.put(HelperContrller()).itemNameAndCode().then((value) {
            state.controller?.itemCodeType.addAll(value);
            value.forEach((element) {
              if (itemName != null && element.itemName == itemName!.itemName) {
                state.controller?.itemName = itemName!.itemName;
                itemName!.itemCode = element.itemCode;
              }
            });
          });
          state.controller?.update();
        },
        builder: (controller) {
          return controller.customerIdAndName.isEmpty ||
                  controller.secondaryCustomerIdAndName.isEmpty
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                  child: Column(
                    children: [
                      DropdownSearch<Customer>(
                        popupProps: PopupProps.menu(
                          showSelectedItems: false,
                          showSearchBox: true,
                          searchDelay: Duration(microseconds: 500),
                        ),
                        itemAsString: (Customer customer) =>
                            "${customer.customerName}",
                        items: controller.customerIdAndName,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                              fillColor: Colors.white,
                              filled: true,
                              border: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300)),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300)),
                              errorBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300)),
                              focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300)),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide: BorderSide(color: Colors.grey.shade300)),
                              hintText: Strings.distributor_name,
                              label: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.distributor_name, children: [])),
                              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                        ),
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        dropdownButtonProps: DropdownButtonProps(
                          icon: Image.asset(
                            'lib/Assets/Images/upanddownarrow.png',
                            height: 14,
                            width: 14,
                            color: Colors.grey.shade900,
                          ),
                        ),
                        validator: (value) {
                          if (value == null) {
                            return "Enter distributor name";
                          }
                          return null;
                        },
                        onChanged: (Customer? value) {
                          controller.distributorName = value!.customerId;
                          customer = value;

                          print(controller.distributorName);
                        },
                        selectedItem: customer,
                      ),
                      SizedBox(height: 15),
                      DropdownSearch<Customer>(
                        popupProps: PopupProps.menu(
                          showSelectedItems: false,
                          showSearchBox: true,
                          searchDelay: Duration(microseconds: 500),
                        ),
                        itemAsString: (Customer customer) =>
                            customer.customerName,
                        items: controller.secondaryCustomerIdAndName,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                              fillColor: Colors.white,
                              filled: true,
                              border: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300)),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300)),
                              errorBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300)),
                              focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300)),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(80)),
                                  borderSide: BorderSide(color: Colors.grey.shade300)),
                              hintText: Strings.secondaryCustomerName,
                              label: RichText(text: TextSpan(style: const TextStyle(color: Colors.black), text: Strings.secondaryCustomerName, children: [])),
                              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15)),
                        ),
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        dropdownButtonProps: DropdownButtonProps(
                          icon: Image.asset(
                            'lib/Assets/Images/upanddownarrow.png',
                            height: 14,
                            width: 14,
                            color: Colors.grey.shade900,
                          ),
                        ),
                        validator: (value) {
                          if (value == null) {
                            return "Enter secondary Customer";
                          }
                          return null;
                        },
                        onChanged: (Customer? value) {
                          controller.secondaryCustomer = value!.customerId;
                          customer = value;
                          print(controller.secondaryCustomer);
                        },
                        selectedItem: secondaryCustomer,
                      ),
                      SizedBox(height: 15),
                      DropdownSearch<ItemData>(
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
                                    borderSide:
                                        BorderSide(color: Colors.grey.shade300)),
                                enabledBorder: OutlineInputBorder(borderRadius: const BorderRadius.all(Radius.circular(80)), borderSide: BorderSide(color: Colors.grey.shade300)),
                                hintText: Strings.itemName,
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
                          onChanged: (value) async {
                            itemName = value!;
                            controller.itemName = value.itemName;
                          },
                          selectedItem: itemName),
                      SizedBox(height: 15),
                      CustomTextField(
                        padding: EdgeInsets.zero,
                        controller: controller.quantityController,
                        label: Strings.quantity,
                        textInputType: TextInputType.number,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Enter the qunatity";
                          }
                          return null;
                        },
                      ),
                      Spacer(),
                      Row(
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
                                        // side: BorderSide(color: colorPrimary),
                                      ))),
                                  onPressed: () => {Navigator.pop(context)},
                                  child: const Text(Strings.cancel,
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: colorPrimary,
                                          fontFamily: 'Poppins-Bold ',
                                          fontWeight: FontWeight.normal))),
                            ),
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          Expanded(
                              child: GradientButton(
                                  onPressed: () {
                                    // if (formKey.currentState!.validate()) {
                                    //   if (controller.orderitems.isNotEmpty) {
                                    controller.editDailyConsolidation(
                                        naming: widget.data.name);
                                    // } else {
                                    //   showToast("Please add items");
                                    // }
                                    // }
                                  },
                                  height: 40,
                                  borderRadius: BorderRadius.circular(20),
                                  child: Text(Strings.submit,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontFamily: 'Poppins-Regular',
                                          fontWeight: FontWeight.normal))))
                        ],
                      )
                    ],
                  ),
                );
        },
      ),
    );
  }
}
