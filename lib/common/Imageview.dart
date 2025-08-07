import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../styles/design.dart';

class Imageview extends StatefulWidget {
  final title;
  final type;
  final url;
  const Imageview({super.key,this.title, this.type, this.url});

  @override
  State<Imageview> createState() => _ImageviewState();
}

class _ImageviewState extends State<Imageview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesignConfig.appBar2(context, double.infinity, widget.title),
      body:SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              "https://londiniumkids.com/uploads/${widget.url.toString()}",
            ),

          ],
        ),
      ),
    );
  }
}
