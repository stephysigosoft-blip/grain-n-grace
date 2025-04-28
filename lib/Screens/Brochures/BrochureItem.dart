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
      height: MediaQuery.of(context).size.height,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: SfPdfViewer.network(
              ApiConfigs.BASE_URL.replaceAll("/api/", '') + widget.data,
              pageLayoutMode: PdfPageLayoutMode.continuous, // Enable continuous page scrolling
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
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}
