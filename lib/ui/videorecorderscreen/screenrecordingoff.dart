// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:screen_protector/screen_protector.dart';
//
// class ScreenRecordingService {
//   Timer? _timer;
//
//   void startMonitoring(BuildContext context) {
//     _timer = Timer.periodic(Duration(seconds: 2), (timer) async {
//       bool isRecording = await ScreenProtector.isRecording();
//       if (isRecording) {
//         _showWarningDialog(context);
//       }
//     });
//   }
//
//   void _showWarningDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false, // User dismiss na kar sake
//       builder: (context) => AlertDialog(
//         title: Text("Warning"),
//         content: Text("Screen recording is not allowed!"),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               _exitApp(); // App band karne ke liye
//             },
//             child: Text("Exit"),
//           )
//         ],
//       ),
//     );
//   }
//
//   void _exitApp() {
//     // App ko minimize ya close karna
//     Future.delayed(Duration(seconds: 1), () {
//       // exit(0);  // Poora app band karne ke liye
//       // Ya phir app ko background me daalne ke liye:
//       // SystemNavigator.pop();
//     });
//   }
//
//   void stopMonitoring() {
//     _timer?.cancel();
//   }
// }