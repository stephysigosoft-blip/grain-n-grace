import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Controllers/CompetitorAnalysisController.dart';
import 'package:sizer/sizer.dart';

import '../../Controllers/HelperController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/CustomTextField.dart';

class NewCompetitorAnalysis extends StatelessWidget {
  NewCompetitorAnalysis({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => Scaffold(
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
            title: Text(
              Strings.newcompetitoranalysis,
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
          body: GetBuilder<CompetitorAnalysisController>(
              init: CompetitorAnalysisController(),
              initState: (_) {},
              didChangeDependencies: (state) async {
                await Get.put(HelperContrller()).getCompetitorType().then(
                    (value) =>
                        state.controller?.competitorTypeData.addAll(value));
              },
              builder: (controller) {
                return controller.isLoading.value
                    ? const Expanded(
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      )
                    : Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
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
                                    readOnly: true,
                                    controller:
                                        controller.companyNameController,
                                    decoration: InputDecoration(
                                        enabledBorder: InputBorder.none,
                                        border: InputBorder.none,
                                        // hintText: 'Your Profile (company name)',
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
                                width: double.infinity,
                                height: 65,
                                margin: EdgeInsets.only(
                                    top: 1.h, left: 15, right: 15),
                                padding: EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                // margin: EdgeInsets.only(bottom:
                                // 10),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(80)),
                                    border: Border.all(
                                        color: Colors.grey.shade300)),
                                child: DropdownSearch<String>(
                                  popupProps: PopupProps.menu(
                                    showSelectedItems: true,
                                    showSearchBox: true,
                                    // textStyle: TextStyle(
                                    //     color: colorPrimary.withOpacity(0.5),
                                    //     fontSize: 12,
                                    //     fontFamily: 'Poppins-Regular',
                                    //     fontWeight: FontWeight.bold),
                                  ),
                                  items: controller.competitorTypeData,
                                  dropdownDecoratorProps:
                                      DropDownDecoratorProps(
                                    dropdownSearchDecoration: InputDecoration(
                                      border: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      label: Text(
                                        Strings.competitor_type,
                                        style: TextStyle(
                                            color:
                                                colorPrimary.withOpacity(0.5),
                                            fontSize: 12,
                                            fontFamily: 'Poppins-Regular',
                                            fontWeight: FontWeight.bold),
                                      ),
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
                                  onChanged: (value) {
                                    controller.competitor_type = value!;
                                  },
                                  selectedItem:
                                      controller.competitorTypeData.isNotEmpty
                                          ? controller.competitor_type
                                          : "Choose competitor type",
                                ),
                              ),
                              Container(
                                width: double.infinity,
                                height: 65,
                                margin: EdgeInsets.only(
                                    top: 1.h, left: 15, right: 15),
                                padding: EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                // margin: EdgeInsets.only(bottom:
                                // 10),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(80)),
                                    border: Border.all(
                                        color: Colors.grey.shade300)),
                                child: DropdownSearch<String>(
                                  popupProps: PopupProps.menu(
                                    showSelectedItems: true,
                                    showSearchBox: true,
                                    // textStyle: TextStyle(
                                    //     color: colorPrimary.withOpacity(0.5),
                                    //     fontSize: 12,
                                    //     fontFamily: 'Poppins-Regular',
                                    //     fontWeight: FontWeight.bold),
                                  ),
                                  items: controller.competitorList,
                                  dropdownDecoratorProps:
                                      DropDownDecoratorProps(
                                    dropdownSearchDecoration: InputDecoration(
                                      border: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      label: Text(
                                        Strings.competitive_name,
                                        style: TextStyle(
                                            color:
                                                colorPrimary.withOpacity(0.5),
                                            fontSize: 12,
                                            fontFamily: 'Poppins-Regular',
                                            fontWeight: FontWeight.bold),
                                      ),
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
                                  onChanged: (value) {
                                    controller.competitor_name.text = value!;
                                  },
                                  selectedItem:
                                      controller.competitorTypeData.isNotEmpty
                                          ? controller.competitor_name.text
                                          : "Choose competitor name",
                                ),
                              ),
                              // CustomTextField(
                              //   controller: controller.competitor_name,
                              //   label: Strings.competitor_name,
                              //   isRequired: false,
                              // ),
                              CustomTextField(
                                controller: controller.cmp_adavantage,
                                label: Strings.competitive_advantage,
                                isRequired: false,
                              ),
                              CustomTextField(
                                controller: controller.target_market,
                                label: Strings.target_market,
                                isRequired: false,
                              ),
                              CustomTextField(
                                controller: controller.marketing_strategies,
                                label: Strings.marketing_strategies,
                                isRequired: false,
                              ),
                              CustomTextField(
                                controller: controller.pdtAndServices,
                                label: Strings.product_services,
                                isRequired: false,
                              ),
                              CustomTextField(
                                controller: controller.pricingAndCosts,
                                label: Strings.pricing_costs,
                                isRequired: false,
                              ),
                              CustomTextField(
                                controller: controller.cmp_takeQuantity,
                                label: Strings.competitor_product,
                                isRequired: false,
                              ),
                              CustomTextField(
                                controller: controller.socialMediaPresence,
                                label: Strings.social_media,
                                isRequired: false,
                              ),
                              SizedBox(
                                height: 40,
                              ),
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 15),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: Container(
                                        width: 170,
                                        height: 40,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            border: Border.all(
                                                color: Color(0xff554625),
                                                width: 2),
                                            color: Colors.white),
                                        child: Center(
                                          child: Text(
                                            Strings.cancel,
                                            style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xff554625),
                                              fontSize: 15,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        controller.addClick();
                                      },
                                      child: Container(
                                        width: 170,
                                        height: 40,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            color: Color(0xff554625)),
                                        child: Center(
                                          child: Text(
                                            Strings.submit,
                                            style: TextStyle(
                                              fontFamily: "Poppins-Regular",
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                              fontSize: 15,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
              })),
    );
  }
}
