import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:grain_n_grace/Controllers/SalesOrderController.dart';
import 'package:grain_n_grace/Resource/Strings.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:grain_n_grace/Screens/Notifications/NotificationsListing.dart';
import 'package:grain_n_grace/Screens/Widgets/CustomTextField.dart';
import 'package:sizer/sizer.dart';

class ViewthirdSalesOrder extends StatelessWidget {
  const ViewthirdSalesOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return Scaffold(
            backgroundColor: bgGray,
            appBar: AppBar(
              backgroundColor: colorPrimary,
              titleSpacing: 0,
              elevation: 1,
              centerTitle: false,
              leading: InkWell(
                onTap: () {},
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                ),
              ),
              title: const Text(
                Strings.view_primary_sale,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontFamily: 'Poppins-Regular',
                    fontWeight: FontWeight.bold),
              ),
              actions: [
                InkWell(
                  onTap: () {},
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
            body: Container(
              color: bgGray,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
                        child: DropdownSearch<String>(
                            dropdownButtonProps: DropdownButtonProps(
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            dropdownDecoratorProps: DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                contentPadding:
                                    const EdgeInsets.only(left: 15, right: 15),
                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Blue border when focused
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Red border for errors
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Red border when focused with error
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Grey border for disabled state
                                ),
                                hintText: Strings.employee,
                                label: Text(
                                  Strings.employee,
                                  style: TextStyle(
                                      color: colorPrimary.withOpacity(0.5),
                                      fontSize: 12,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ))),
                    Padding(
                        padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
                        child: DropdownSearch<String>(
                            dropdownButtonProps: DropdownButtonProps(
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            dropdownDecoratorProps: DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                contentPadding:
                                    const EdgeInsets.only(left: 15, right: 15),
                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Blue border when focused
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Red border for errors
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Red border when focused with error
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Grey border for disabled state
                                ),
                                hintText: Strings.primary_customer_name,
                                label: Text(
                                  Strings.primary_customer_name,
                                  style: TextStyle(
                                      color: colorPrimary.withOpacity(0.5),
                                      fontSize: 12,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ))),
                    Padding(
                        padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
                        child: DropdownSearch<String>(
                            dropdownButtonProps: DropdownButtonProps(
                              icon: Image.asset(
                                'lib/Assets/Images/upanddownarrow.png',
                                height: 14,
                                width: 14,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            dropdownDecoratorProps: DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                contentPadding:
                                    const EdgeInsets.only(left: 15, right: 15),
                                border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Blue border when focused
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Red border for errors
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Red border when focused with error
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(80)),
                                  borderSide: BorderSide(
                                      color: Colors.grey
                                          .shade300), // Grey border for disabled state
                                ),
                                hintText: Strings.secondaryCustomerName,
                                label: Text(
                                  Strings.secondaryCustomerName,
                                  style: TextStyle(
                                      color: colorPrimary.withOpacity(0.5),
                                      fontSize: 12,
                                      fontFamily: 'Poppins-Regular',
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ))),
                    Padding(
                      padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
                      child: TextFormField(
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          contentPadding:
                              const EdgeInsets.only(left: 15, right: 15),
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
                            borderSide: BorderSide(
                                color: Colors
                                    .grey.shade300), // Blue border when focused
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(80)),
                            borderSide: BorderSide(
                                color: Colors
                                    .grey.shade300), // Red border for errors
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(80)),
                            borderSide: BorderSide(
                                color: Colors.grey
                                    .shade300), // Red border when focused with error
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(80)),
                            borderSide: BorderSide(
                                color: Colors.grey
                                    .shade300), // Grey border for disabled state
                          ),
                          hintText: Strings.view_Third_sales,
                          label: Text(
                            Strings.delivery_status,
                            style: TextStyle(
                              color: colorPrimary.withOpacity(0.5),
                              fontSize: 12,
                              fontFamily: 'Poppins-Regular',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 1.h, left: 15, right: 15),
                      child: DropdownSearch<String>(
                          dropdownButtonProps: DropdownButtonProps(
                            icon: Image.asset(
                              'lib/Assets/Images/upanddownarrow.png',
                              height: 14,
                              width: 14,
                              color: Colors.grey.shade900,
                            ),
                          ),
                          dropdownDecoratorProps: DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              fillColor: Colors.white,
                              filled: true,
                              contentPadding:
                                  const EdgeInsets.only(left: 15, right: 15),
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(80)),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(80)),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(80)),
                                borderSide: BorderSide(
                                    color: Colors.grey
                                        .shade300), // Blue border when focused
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(80)),
                                borderSide: BorderSide(
                                    color: Colors.grey
                                        .shade300), // Red border for errors
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(80)),
                                borderSide: BorderSide(
                                    color: Colors.grey
                                        .shade300), // Red border when focused with error
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(80)),
                                borderSide: BorderSide(
                                    color: Colors.grey
                                        .shade300), // Grey border for disabled state
                              ),
                              hintText: Strings.delivery_status,
                              label: Text(
                                Strings.delivery_status,
                                style: TextStyle(
                                    color: colorPrimary.withOpacity(0.5),
                                    fontSize: 12,
                                    fontFamily: 'Poppins-Regular',
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          )),
                    )
                    //Expanded(
                    //           child: SingleChildScrollView(
                    //             controller: scrollController,
                    //             child: controller.salesData.isEmpty
                    //                 ? NoDataWidget()
                    //                 : Column(
                    //                     children: [
                    //                       ListView.builder(
                    //                         itemCount:
                    //                             controller.salesData.length,
                    //                         physics:
                    //                             const NeverScrollableScrollPhysics(),
                    //                         shrinkWrap: true,
                    //                         itemBuilder: (BuildContext context,
                    //                             int index) {
                    //                           var salesData =
                    //                               controller.salesData[index];

                    //                           return SalesOrderItem(
                    //                               salesData: salesData);
                    //                         },
                    //                       ),
                    //                       controller.loadMore.value
                    //                           ? const Center(
                    //                               child:
                    //                                   CircularProgressIndicator(),
                    //                             )
                    //                           : SizedBox()
                    //                     ],
                    //                   ),
                    //           ),
                    //         )
                  ]),
            ));
      },
    );
  }
}
