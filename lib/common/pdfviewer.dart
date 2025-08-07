/*class PdfViewerFromUrlScreen extends StatefulWidget {
  final title;
  final type;
  final url;

  const PdfViewerFromUrlScreen({super.key, this.title, this.type, this.url});

  @override
  State<PdfViewerFromUrlScreen> createState() => _PdfViewerFromUrlScreenState();
}

class _PdfViewerFromUrlScreenState extends State<PdfViewerFromUrlScreen> {
  PDFDocument? _pdfDocument;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    if (widget.type != 1) {
      loadPdfFromUrl();
    }
    print("sadsddasadad---->" + "${widget.url.toString()}");
    print("sadsddasadad---->" + "${widget.type.toString()}");
  }

  Future<void> loadPdfFromUrl() async {
    // Load PDF from a URL
    String pdfUrl =
        "https://appedu.rainboweduzone.com/assets/file/study-mat/4%20%20DID.pdf";
    //widget.url.toString(); // Replace with your URL
    PDFDocument document = await PDFDocument.fromURL(pdfUrl);

    setState(() {
      _pdfDocument = document;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesignConfig.appBar2(context, double.infinity, widget.title),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 700, // Set a fixed height for the PDF viewer
                    child: PDFViewer(
                      scrollDirection: Axis.vertical,
                      document: _pdfDocument!,
                      showPicker: true, // Show page picker if needed
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}*/
import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';

import '../styles/design.dart';

class PdfViewerScreen extends StatefulWidget {
  final title;
  final type;
  final url;

  const PdfViewerScreen({super.key, this.title, this.type, this.url});

  @override
  _PdfViewerScreenState createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  String? localFilePath;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _downloadPdf();
  }

  Future<void> _downloadPdf() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File("${dir.path}/temp.pdf");

      final response = await Dio().download(widget.url, file.path);
      if (response.statusCode == 200) {
        setState(() {
          localFilePath = file.path;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error downloading PDF: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  final Completer<PDFViewController> _controller =
      Completer<PDFViewController>();
  int? pages = 0;
  int? currentPage = 0;
  bool isReady = false;
  String errorMessage = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesignConfig.appBar2(context, double.infinity, widget.title),
      body: Column(
        children: [
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : localFilePath != null
                ? PDFView(
              filePath: localFilePath!,
              enableSwipe: true,
              swipeHorizontal: true,
              autoSpacing: false,
              pageFling: false,
              onRender: (_pages) {
                setState(() {
                  pages = _pages;
                  isReady = true;
                  currentPage = currentPage ?? 0; // Ensure currentPage is initialized
                });
              },
              onError: (error) {
                setState(() {
                  errorMessage = error.toString();
                });
                print("PDF Error: $error");
              },
              onPageError: (page, error) {
                setState(() {
                  errorMessage = 'Page $page: ${error.toString()}';
                });
                print("Page Error: $page - $error");
              },
              onViewCreated: (PDFViewController pdfViewController) {
                _controller.complete(pdfViewController);
              },
              onPageChanged: (int? page, int? total) {
                print('Page changed: ${page ?? 0 + 1}/$total');
                setState(() {
                  currentPage = page ?? 0;
                });
              },
            )
                : const Center(child: Text("Failed to load PDF")),
          ),

          // Bottom Navigation Buttons
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: (currentPage != null && currentPage! > 0)
                      ? () async {
                    final controller = await _controller.future;
                    int newPage = (currentPage! - 1).clamp(0, pages! - 1);
                    print("Going to previous page: $newPage");
                    await controller.setPage(newPage);
                    setState(() {
                      currentPage = newPage;
                    });
                  }
                      : null,
                  child: const Text("Previous"),
                ),
                Text("Page ${currentPage != null ? currentPage! + 1 : 1} / ${pages ?? '-'}"),
                ElevatedButton(
                  onPressed: (currentPage != null && pages != null && currentPage! < pages! - 1)
                      ? () async {
                    final controller = await _controller.future;
                    int newPage = (currentPage! + 1).clamp(0, pages! - 1);
                    print("Going to next page: $newPage");
                    await controller.setPage(newPage);
                    setState(() {
                      currentPage = newPage;
                    });
                  }
                      : null,
                  child: const Text("Next"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }




/*@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesignConfig.appBar2(context, double.infinity, widget.title),
      floatingActionButton: FutureBuilder<PDFViewController>(
        future: _controller.future,
        builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
          if (snapshot.hasData) {
            return FloatingActionButton.extended(
              label: Text("Go to ${pages! ~/ 2}"),
              onPressed: () async {
                await snapshot.data!.setPage(pages! ~/ 2);
              },
            );
          }

          return Container();
        },
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : localFilePath != null
              ? PDFView(
                  filePath: localFilePath!,
                  enableSwipe: true,
                  swipeHorizontal: true,
                  autoSpacing: false,
                  pageFling: false,
                  onRender: (_pages) {
                    setState(() {
                      pages = _pages;
                      isReady = true;
                    });
                  },
                  onError: (error) {
                    setState(() {
                      errorMessage = error.toString();
                    });
                    print(error.toString());
                  },
                  onPageError: (page, error) {
                    setState(() {
                      errorMessage = '$page: ${error.toString()}';
                    });
                    print('$page: ${error.toString()}');
                  },
                  onViewCreated: (PDFViewController pdfViewController) {
                    _controller.complete(pdfViewController);
                  },
                  onPageChanged: (int? page, int? total) {
                    print('page change: ${page ?? 0 + 1}/$total');
                    setState(() {
                      currentPage = page;
                    });
                  },
                )
              : const Center(child: Text("Failed to load PDF")),
    );
  }*/
}
