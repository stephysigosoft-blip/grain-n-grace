import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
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

Future<void> _downloadAndSharePdf(String fileUrl) async {
  try {
    final fileUrlInUse = ApiConfigs.BASE_URL.replaceAll("/api/", '') + fileUrl;
    final tempDir = await getTemporaryDirectory();
    final filePath = '${tempDir.path}/leaflet.pdf';
    final dio = Dio();
    final response = await dio.download(
      fileUrlInUse,
      filePath,
      options: Options(responseType: ResponseType.bytes),
    );
    final file = File(filePath);
    if (!await file.exists()) {
      debugPrint('File does not exist after download.');
      return;
    }
    await Future.delayed(const Duration(milliseconds: 300));
    await Share.shareXFiles([XFile(file.path)],
        text: 'Check out this brochure!');
  } catch (e) {
    debugPrint('Error sharing PDF: $e');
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
            body: controller.isLoading.value
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : controller.brochureList.isEmpty
                    ? NoDataWidget()
                    : SafeArea(
                        child: Container(
                          height: MediaQuery.of(context).size.height,
                          child: StreamBuilder<Object>(
                              stream: null,
                              builder: (context, snapshot) {
                                return ListView.builder(
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: controller.brochureList.length,
                                  itemBuilder: (context, index) {
                                    return BrochureItem(
                                        data: controller.brochureList[index]);
                                  },
                                );
                              }),
                        ),
                      ),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () async {
                print(controller.brochureList[0]);
                showToast("Download in progress. Please wait...");
                _downloadAndSharePdf(controller.brochureList[0]);
              },
              label: Icon(Icons.share),
            ),
          );
        });
  }
}
