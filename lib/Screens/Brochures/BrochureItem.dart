import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../Configs/ApiConfigs.dart';
class BrochureItem extends StatelessWidget {
  BrochureItem({Key? key,required this.data}) : super(key: key);
  String data;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      margin: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 10),
      child: ClipRRect(
          borderRadius: BorderRadius.circular(10.0),
          child: Image
              .network(
            ApiConfigs.BASE_URL.replaceAll("/api/", '') +
                data,
            fit: BoxFit.contain,
            // width: 100,
          ),
      ),
    );
  }
}
