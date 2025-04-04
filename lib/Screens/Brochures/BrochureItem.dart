import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../Configs/ApiConfigs.dart';
class BrochureItem extends StatefulWidget {
  final String data;

  const BrochureItem({Key? key, required this.data}) : super(key: key);

  @override
  State<BrochureItem> createState() => _BrochureItemState();
}

class _BrochureItemState extends State<BrochureItem> {
  bool isLoading = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: SfPdfViewer.network(
              ApiConfigs.BASE_URL.replaceAll("/api/", '') + widget.data,
              onDocumentLoaded: (details) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) {
                    setState(() {
                      isLoading = false;
                    });
                  }
                });
              },
              onDocumentLoadFailed: (details) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) {
                    setState(() {
                      isLoading = false;
                    });
                  }
                });
              },
            ),
          ),
          if (isLoading)
            Container(
              decoration: BoxDecoration(
                color: Colors.white, // Match your PDF background
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}
