import 'dart:async';
import 'dart:io';
import 'package:grain_n_grace/Utils/Utils.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:folder_file_saver/folder_file_saver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:grain_n_grace/Resource/colors.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

class PdfPreviewPage extends StatefulWidget {
  final String title;
  final List<List<String>> dataList;

  const PdfPreviewPage({
    Key? key,
    required this.title,
    required this.dataList,
  }) : super(key: key);

  @override
  State<PdfPreviewPage> createState() => _PdfPreviewPageState();
}

class _PdfPreviewPageState extends State<PdfPreviewPage> {
  String filePath = "";
  @override
  void initState() {
    savePdf();
    super.initState();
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


  bool isLoading = true;
  writeOnPdf() {
    final pdf = pw.Document();
    pdf.addPage(pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(32),
      build: (pw.Context context) {
        return <pw.Widget>[
          pw.Header(
              level: 0,
              child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: <pw.Widget>[
                    pw.Text(widget.title, textScaleFactor: 2),
                  ])),
          pw.Padding(padding: const pw.EdgeInsets.all(10)),
          pw.TableHelper.fromTextArray(
            cellAlignment: pw.Alignment.center,
            context: context,
            data: widget.dataList,
          )
        ];
      },
    ));
    return pdf.save();
  }

  Future<void> savePdf() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String appName = packageInfo.appName;
    final dir = await getTemporaryDirectory();
    String name = '${widget.title}-${DateTime.now()}';
    final file = File(dir.path + ('/$name.pdf'));
    file.writeAsBytesSync(await writeOnPdf());
    filePath =
        "/storage/emulated/0/Documents/$appName Documents/${name.replaceAll(':', '_')}.pdf";
    await FolderFileSaver.saveFileIntoCustomDir(
      dirNamed: "Documents",
      filePath: file.path,
      removeOriginFile: true,
    );
    isLoading = false;
    setState(() {});
  }

  final Completer<PDFViewController> _controller =
      Completer<PDFViewController>();
  int totalPage = 0;
  int currentPage = 0;
  bool isReady = false;
  String errorMessage = '';

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        title: const Text("Preview PDF"),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Stack(
              children: <Widget>[
                PDFView(
                  filePath: filePath,
                  enableSwipe: true,
                  swipeHorizontal: false,
                  autoSpacing: false,
                  pageFling: true,
                  pageSnap: true,
                  defaultPage: currentPage,
                  fitPolicy: FitPolicy.BOTH,
                  preventLinkNavigation: false,
                  onRender: (pages) {
                    setState(() {
                      totalPage = pages!;
                      isReady = true;
                    });
                  },
                  onError: (error) {
                    setState(() {
                      errorMessage = error.toString();
                    });
                    debugPrint('errro onError:${error.toString()}');
                  },
                  onPageError: (page, error) {
                    setState(() {
                      errorMessage = '$page: ${error.toString()}';
                    });
                    debugPrint('$page: ${error.toString()}');
                  },
                  onViewCreated: (PDFViewController pdfViewController) {
                    _controller.complete(pdfViewController);
                  },
                  onLinkHandler: (String? uri) {
                    debugPrint('goto uri: $uri');
                  },
                  onPageChanged: (int? page, int? total) {
                    debugPrint('page change: $page/$total');
                    setState(() {
                      currentPage = page!;
                    });
                  },
                ),
                errorMessage.isEmpty
                    ? !isReady
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : Container()
                    : Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            errorMessage,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: colorPrimary,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      )
              ],
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FutureBuilder<PDFViewController>(
        future: _controller.future,
        builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
          if (snapshot.hasData) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      _onSharePDFFile(context, filePath);
                    },
                    child: Icon(Icons.share),
                  ),
                  FloatingActionButton.extended(
                    label: Text("${currentPage + 1} out of $totalPage pages"),
                    onPressed: () async {
                      if (currentPage < totalPage) {
                        await snapshot.data!.setPage(currentPage + 1);
                      }
                    },
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
