import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:share_plus/share_plus.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../Configs/ApiConfigs.dart';
import '../../Controllers/BrochureController.dart';
import '../../Resource/Strings.dart';
import '../../Resource/colors.dart';
import '../Notifications/NotificationsListing.dart';
import '../Widgets/NoDataWidget.dart';
import 'BrochureItem.dart';

class Brochures extends StatefulWidget {
  const Brochures({Key? key}) : super(key: key);

  @override
  State<Brochures> createState() => _BrochuresState();
}
 void _onSharePDFFile(BuildContext context, String pdfFilePath) async {
    final box = context.findRenderObject() as RenderBox?;
    try {
      final pdfFile = File(pdfFilePath);
      if (!await pdfFile.exists()) {
       showToast("PDF file not found!");
        
        return;
      }
       await Share.shareXFiles(
        [
          XFile(pdfFilePath),
        ],
        sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
      );

    } catch (e) {
    showToast( "Failed to share PDF file: $e");
    }
  }
class _BrochuresState extends State<Brochures> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BrochureController>(
          init: BrochureController(),
          initState: (_) {},
          didChangeDependencies: (state) async {},
          builder: (controller) {
            return
      Scaffold(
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
              Strings.brochures,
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
          body:  controller.isLoading.value
                  ? Center(
                    child: CircularProgressIndicator(),
                  )
                  : controller.brochureList.length == 0
                  ? NoDataWidget()
                  : SfPdfViewer.network(
                  ApiConfigs.BASE_URL.replaceAll("/api/", '') +controller.brochureList.first,headers: {"Authorization":controller.token},),
              // ListView.builder(
              //       itemCount: controller.brochureList.length,
              //       shrinkWrap: true,
              //       itemBuilder: (context, index) {
              //         return  BrochureItem(data:controller.brochureList[index]);
              //       },
              //     );
            
          
    
        floatingActionButton: FloatingActionButton.extended(
                    onPressed: () async {
_onSharePDFFile(context,controller.filePath);
                    }, label: Icon(Icons.share),
                  ),

        );
  });
  }
}
