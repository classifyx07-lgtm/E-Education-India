import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:dio/dio.dart';
import 'package:flutter_svg/svg.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rainboweduzone/common/app_colors.dart';
import 'package:rainboweduzone/common/custom_text.dart';
import 'package:rainboweduzone/styles/design.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PDFViewer extends StatefulWidget {
  String? url;
  String? title;
   PDFViewer({super.key,this.title,this.url});

  @override
  State<PDFViewer> createState() => _MarksheetViewerState();
}

class _MarksheetViewerState extends State<PDFViewer> {
  String? localPath;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    downloadPDF();
  }

  Future<void> downloadPDF() async {
    try {
      final status = await Permission.storage.request();
      if (!status.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Storage permission required")));
        return;
      }

      final dir = await getApplicationDocumentsDirectory();
      final filePath = '${dir.path}/marksheet.pdf';

      final response = await Dio().download(widget.url!, filePath);
      if (response.statusCode == 200) {
        setState(() {
          localPath = filePath;
          isLoading = false;
        });
      }
    } catch (e) {
      print("Download error: $e");
    }
  }

  Future<void> savePDFToDownloads() async {
    final downloadsDir = Directory('/storage/emulated/0/Download');
    final targetPath = '${downloadsDir.path}/${widget.title!.toLowerCase()}.pdf';

    try {
      final file = File(localPath!);
      await file.copy(targetPath);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('PDF saved to Downloads')),
      );
    } catch (e) {
      print("Save error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save PDF')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(
        leadingWidth: 40,
        iconTheme: IconThemeData(color: whiteColor),
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: SvgPicture.asset(
                DesignConfig.setSvgPath('back_arrow'),
                width: 10,
                height: 30,
                color: whiteColor,
                //fit: BoxFit.scaleDown,
              ),
            )),
        backgroundColor: primaryColor,
        //shadowColor: Theme.of(context).colorScheme.onBackground,
        elevation: 0.5,
        centerTitle: Platform.isIOS ? true : false,
        title: CustomText(
            text: widget.title!,
            // color: Theme.of(context).colorScheme.onSecondary,
            fontSize: 15.71.px,
            color: whiteColor,
            fontWeight: FontWeight.w500),
        actions: [
          IconButton(
            icon: Icon(Icons.download),
            onPressed: localPath != null ? savePDFToDownloads : null,
          ),
        ],
      ),

      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : PDFView(
        filePath: localPath!,
        enableSwipe: true,
        swipeHorizontal: false,
        autoSpacing: false,
        pageFling: false,
      ),
    );
  }
}
