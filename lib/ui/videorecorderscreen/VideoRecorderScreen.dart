import 'dart:async';
import 'dart:io';
import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rainboweduzone/styles/design.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../network/Apis.dart';
import '../../network/Constants.dart';
import '../../network/model/whatsapp_number_model/whatsapp_number_model.dart';

class VideoRecorderScreen extends StatefulWidget {
  @override
  _VideoRecorderScreenState createState() => _VideoRecorderScreenState();
}

class _VideoRecorderScreenState extends State<VideoRecorderScreen> {
  CameraController? _controller;
  List<CameraDescription>? _cameras;
  bool _isRecording = false;
  XFile? _videoFile;
  Timer? _timer;
  int _recordDuration = 0;
  int _selectedCameraIndex = 0;
  bool loading = true;
  var whatsappNo = "";

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    whatsappNoApi();
  }




  void whatsappNoApi() async {
    Map<String, dynamic> map = {};
    final response = await Apis.get2(Constants.whatsappNoUrl, map, context);
    var data = WhatsAppNumberModel.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        whatsappNo = data.whatsappNo.toString();
        print("asddsadsadsadas   ->>$whatsappNo");
      });
    } else {
      setState(() {
        loading = false;
      });

      // Handle error
    }
  }

  Future<void> _initializeCamera() async {
    await Permission.camera.request();
    await Permission.microphone.request();

    _cameras = await availableCameras();
    if (_cameras != null && _cameras!.isNotEmpty) {
      _controller = CameraController(_cameras![0], ResolutionPreset.high);
      await _controller!.initialize();
      if (mounted) {
        setState(() {});
      }
    }
  }

  /*Future<void> _startRecording() async {
    if (_controller != null && !_controller!.value.isRecordingVideo) {
      try {
        _isRecording = true;
        _recordDuration = 0; // Reset timer
        setState(() {});

        await _controller!.startVideoRecording();
        _startTimer();
      } catch (e) {
        print("Error starting video recording: $e");
      }
    }
  }*/

  Future<void> _startRecording() async {
    if (_controller != null && !_controller!.value.isRecordingVideo) {
      try {
        _isRecording = true;
        _recordDuration = 0; // Reset timer
        setState(() {});

        await _controller!.startVideoRecording();
        _startTimer();
      } catch (e) {
        print("Error starting video recording: $e");
      }
    }
  }

  Future<void> _stopRecording() async {
    if (_controller != null && _controller!.value.isRecordingVideo) {
      try {
        XFile videoFile = await _controller!.stopVideoRecording();
        _videoFile = videoFile;
        _isRecording = false;
        _stopTimer();
        setState(() {});
        print("Video saved at: ${_videoFile!.path}");
      } catch (e) {
        print("Error stopping video recording: $e");
      }
    }
  }

  Future<void> _toggleCamera() async {
    if (_cameras == null || _cameras!.isEmpty) return;

    _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras!.length;

    if (_controller != null) {
      await _controller!.dispose();
    }

    _controller = CameraController(
        _cameras![_selectedCameraIndex], ResolutionPreset.high);
    await _controller!.initialize();

    if (mounted) {
      setState(() {});
    }
  }

  /*void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _recordDuration++;
      });
    });
  }*/

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _recordDuration++;
      });

      // Stop recording automatically after 5 minutes (300 seconds)
      if (_recordDuration >= 300) {
        //
        _stopRecording();
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
  }

  // system share sheet
  Future<void> _shareVideo() async {
    if (_videoFile != null) {
      File file = File(_videoFile!.path);
      await Share.shareXFiles([XFile(file.path)],
          text: "Check out this video!");
    }
  }

  /*Future<void> shareVideoToWhatsApp(
      String phoneNumber, String videoPath) async {
    if (videoPath.isEmpty || !File(videoPath).existsSync()) {
      print('Error: Video file does not exist');
      return;
    }

    try {
      await WhatsappShare.shareFile(
        phone: phoneNumber,
        filePath: [videoPath],
        text: "Hey, check out this video!",
      );
    } catch (e) {
      print("Error sharing video to WhatsApp: $e");
    }
  }*/

  /*/// Function to share a video on WhatsApp to a specific number
  Future<void> shareVideoToWhatsApp(
      String phoneNumber, String videoPath) async {
    try {
      File videoFile = File(videoPath);
      if (!videoFile.existsSync()) {
        DesignConfig.toast('Error: Video file does not exist');
        return;
      }

      // Move video to a publicly accessible directory
      final Directory tempDir =
          await getExternalStorageDirectory() ?? await getTemporaryDirectory();
      final String newFilePath = '${tempDir.path}/shared_video.mp4';
      final File newFile = await videoFile.copy(newFilePath);

      // Get FileProvider URI
      final Uri fileUri = Uri.parse("content://${newFile.path}");

      // Get MIME type
      final mimeType = lookupMimeType(newFilePath) ?? "video/mp4";

      // Share the video using an intent
      final intent = AndroidIntent(
        action: 'android.intent.action.SEND',
        package: 'com.whatsapp',
        type: mimeType,
        flags: <int>[Flag.FLAG_GRANT_READ_URI_PERMISSION],
        arguments: {
          'android.intent.extra.STREAM': fileUri.toString(),
          'android.intent.extra.TEXT': "Hey, check out this video!",
        },
      );

      await intent.launch();
    } catch (e) {
      DesignConfig.toast("Error sharing video: $e");
    }
  }*/

  // Future<void> shareVideoToWhatsApp(String phoneNumber, String videoPath) async {
  //   try {
  //     File videoFile = File(videoPath);
  //
  //     if (!videoFile.existsSync()) {
  //       print('Error: Video file does not exist');
  //       return;
  //     }
  //
  //     // ✅ Get the proper FileProvider URI
  //     //final Uri fileUri = await FileProvider.getUri(videoFile);
  //     final Uri fileUri = Uri.parse("content://${Uri.file(videoPath)}");
  //     print("content//////:   ---? "+fileUri.toString());
  //
  //     // ✅ Send video via WhatsApp to a specific number
  //     final intent = AndroidIntent(
  //       action: 'android.intent.action.SEND',
  //       package: 'com.whatsapp',
  //       type: "video/*",
  //       flags: <int>[Flag.FLAG_GRANT_READ_URI_PERMISSION],
  //       arguments: {
  //         'android.intent.extra.STREAM': fileUri.toString(),  // ✅ Corrected sharing format
  //         'android.intent.extra.TEXT': "Hey, check out this video!",
  //         //'jid': "$phoneNumber@s.whatsapp.net",  // ✅ Ensure the number format is correct
  //       },
  //     );
  //
  //     await intent.launch();
  //   } catch (e) {
  //     print("Error sharing video: $e");
  //   }
  // }

  // Future<void> shareVideoToWhatsApp(String phoneNumber, String videoPath) async {
  //   try {
  //     File videoFile = File(videoPath);
  //     if (!videoFile.existsSync()) {
  //       print('Error: Video file does not exist');
  //       return;
  //     }
  //
  //     Uri fileUri = await getFileUri(videoFile);
  //     print("Corrected FileProvider URI: $fileUri");
  //
  //     final intent = AndroidIntent(
  //       action: 'android.intent.action.SEND',
  //       package: "com.whatsapp",
  //       type: "video/*",
  //       flags: <int>[Flag.FLAG_GRANT_READ_URI_PERMISSION],
  //       arguments: {
  //         'android.intent.extra.STREAM': fileUri.toString(),
  //         'android.intent.extra.TEXT': "Hey, check out this video!",
  //       },
  //     );
  //
  //     await intent.launch();
  //   } catch (e) {
  //     print("Error sharing video: $e");
  //   }
  // }

  void shareVideoToWhatsApp(String number, String videoPath) async {
    try {
      File videoFile = File(videoPath);

      if (!videoFile.existsSync()) {
        print("File does not exist!");
        DesignConfig.toast("Video file not found.");
        return;
      }

      // Request storage permission (required for some devices)
      if (await Permission.storage.request().isDenied) {
        DesignConfig.toast("Storage permission is required.");
        return;
      }

      // Get External Storage Directory
      final Directory? extDir = await getExternalStorageDirectory();
      final String newPath =
          "${extDir!.path}/${videoFile.uri.pathSegments.last}";
      final File newFile = await videoFile.copy(newPath);

      // Get FileProvider URI
      final Uri fileUri = Uri.parse(
          "content://com.app.rainboweduzone.fileprovider${newFile.path}");

      print("FileProvider URI: $fileUri");

      final AndroidIntent intent = AndroidIntent(
        action: "android.intent.action.SEND",
        type: "video/mp4",
        package: "com.whatsapp",
        arguments: {
          "android.intent.extra.STREAM": fileUri, // Use Uri, not String
          "jid": "$number@s.whatsapp.net" // WhatsApp Number
        },
        flags: [Flag.FLAG_GRANT_READ_URI_PERMISSION],
      );

      await intent.launch();
    } catch (e) {
      print("Error sharing video: $e");
      DesignConfig.toast("Failed to share video.");
    }
  }

// Convert File Path to FileProvider URI
  Future<Uri> getFileUri(File file) async {
    try {
      final String filePath = file.path;
      final Uri fileUri =
          Uri.parse("content://com.app.rainboweduzone.fileprovider${filePath}");
      print("Corrected FileProvider URI: $fileUri");
      return fileUri;
    } catch (e) {
      print("Error getting FileProvider URI: $e");
      return Uri();
    }
  }

// Function to get the content URI
  Future<Uri> getContentUri(File file) async {
    const MethodChannel _channel = MethodChannel('com.app.rainboweduzone');
    final String? uri =
        await _channel.invokeMethod('getFileUri', {'filePath': file.path});
    return Uri.parse(uri!);
  }

  // Function to check if an app is installed
  Future<bool> isAppInstalled(String packageName) async {
    try {
      final intent = AndroidIntent(
        action: 'android.intent.action.VIEW',
        package: packageName,
      );
      await intent.launch();
      return true;
    } on PlatformException {
      return false;
    }
  }

  String _formatDuration(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return "$minutes:${remainingSeconds.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    _controller?.dispose();
    _stopTimer();
    super.dispose();
  }

  Future<void> requestStoragePermission() async {
    if (await Permission.manageExternalStorage.request().isGranted) {
      print("Storage permission granted.");
    } else {
      print("Storage permission not granted.");
      DesignConfig.toast("Please enable storage permission.");
      setState(() {
        openAppSettings();
      });
      // Open app settings if permission is denied
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Full-Screen Camera Preview
          Positioned.fill(
            child: _controller == null || !_controller!.value.isInitialized
                ? Center(child: CircularProgressIndicator())
                : CameraPreview(_controller!),
          ),

          // Countdown Timer Overlay
          if (_isRecording)
            Positioned(
              top: 50,
              right: 20,
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _formatDuration(_recordDuration),
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
              ),
            ),

          // Overlay Buttons
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Visibility(
                  visible: !_isRecording,
                  child: FloatingActionButton(
                    backgroundColor: Colors.red,
                    onPressed: _startRecording,
                    child: Icon(Icons.videocam, color: Colors.white),
                  ),
                ),
                SizedBox(width: 20),
                Visibility(
                  visible: _isRecording,
                  child: FloatingActionButton(
                    backgroundColor: Colors.green,
                    onPressed: _stopRecording,
                    child: Icon(Icons.stop, color: Colors.white),
                  ),
                ),
                SizedBox(width: 20),
                Visibility(
                  visible: _videoFile != null && !_isRecording,
                  child: FloatingActionButton(
                    backgroundColor: Colors.blue,
                    onPressed: () {
                      print("whatsappNo $whatsappNo");
                      File file = File(_videoFile!.path);
                      // _shareVideo();
                      print("filePath---->>>>> : " + file.path);

                      // if (whatsappNo != null ||
                      //     whatsappNo != "null" ||
                      //     whatsappNo != "") {
                      //
                      // } else {
                      //   DesignConfig.toast("Whats app number not found");
                      // }
                      if (_videoFile != null) {
                        DesignConfig.toast(
                            "Sharing video to WhatsApp: ${_videoFile!.path}");
                        print("Sharing video to WhatsApp: ${_videoFile!.path}");
                        print("Sharing video to WhatsApp2: ${_videoFile}");
                        shareVideoWithPhoneNumber("+917093660800");
                        // shareVideoOnWhatsApp("+917093660800",_videoFile as File);
                        // WhatsAppShare.shareVideo("6378387893", _videoFile!);

                        /*shareVideoToWhatsApp(
                            "+91$ dwhatsappNo", _videoFile!.path);*/
                        /* WhatsAppShare.shareVideoToWhatsApp(
                            "+$whatsappNo",
                            _videoFile!.path,//"/storage/emulated/0/Download/sample.mp4",
                            "Check this out!");*/
                      } else {
                        DesignConfig.toast("No video found to share");
                      }

                      /*if (whatsappNo != null ||
                          whatsappNo != "null" ||
                          whatsappNo != "") {

                        File file = File(_videoFile!.path);
                        shareVideoToWhatsApp("+91${whatsappNo}",
                            _videoFile!.path); //_shareVideoToWhatsApp,
                      } else {
                        DesignConfig.toast("Whats app number not found");
                      }*/
                    },
                    child: Icon(Icons.share, color: Colors.white),
                  ),
                ),
                SizedBox(width: 20),
                Visibility(
                  visible: _videoFile != null && !_isRecording,
                  child: FloatingActionButton(
                    backgroundColor: Colors.blue,
                    onPressed: () {
                      print("whatsappNo $whatsappNo");
                      File file = File(_videoFile!.path);
                      print("filePath---->>>>> : " + file.path);

                      if (_videoFile != null) {
                        File file = File(_videoFile!.path);
                        print("5454");
                        // saveVideoToStorage(file);
                        saveVideoToDownloads(file);
                      } else {
                        DesignConfig.toast("No video found to share");
                      }

                      /*if (whatsappNo != null ||
                          whatsappNo != "null" ||
                          whatsappNo != "") {

                        File file = File(_videoFile!.path);
                        shareVideoToWhatsApp("+91${whatsappNo}",
                            _videoFile!.path); //_shareVideoToWhatsApp,
                      } else {
                        DesignConfig.toast("Whats app number not found");
                      }*/
                    },
                    child: Icon(Icons.save_alt_rounded, color: Colors.white),
                  ),
                ),

                SizedBox(width: 30),
                // Flip Camera Button
                FloatingActionButton(
                  backgroundColor: Colors.orange,
                  onPressed: _toggleCamera,
                  child: Icon(Icons.flip_camera_ios, color: Colors.white),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }

  // Function to share video with a specific phone number via WhatsApp
  void shareVideoWithPhoneNumber(String phoneNumber) async {
    try {
      // Step 1: Share the video file using share_plus
      File file = File(_videoFile!.path);
      await Share.shareXFiles([XFile(file.path)],
          text: 'Check out this video!');

      // Step 2: Use url_launcher to open WhatsApp with a specific phone number
      final String whatsappUrl =
          "https://wa.me/$phoneNumber?text=Hi, check out this video!";

      // Check if WhatsApp is available to open the URL
      if (await canLaunch(whatsappUrl)) {
        await launch(whatsappUrl);
      } else {
        print("WhatsApp is not installed.");
      }
    } catch (e) {
      print('Error sharing video: $e');
    }
  }

  void shareVideoOnWhatsApp(String phoneNumber, File videoFile) async {
    try {
      // Check if the video file exists
      if (!videoFile.existsSync()) {
        print("Video file does not exist.");
        return;
      }

      // Get the file path
      String filePath = videoFile.path;

      // Encode phone number (WhatsApp format)
      String encodedPhone = Uri.encodeComponent(phoneNumber);

      // Generate the WhatsApp URL with a direct intent to send a video
      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=$encodedPhone&text=Check out this video!");

      // Check if WhatsApp is installed
      if (await canLaunchUrl(whatsappUri)) {
        await launchUrl(whatsappUri);
      } else {
        print("WhatsApp is not installed.");
      }
    } catch (e) {
      print("Error sharing video: $e");
    }
  }
// ✅ Function to request storage permissions
  Future<bool> requestStorage2Permission() async {
    if (Platform.isAndroid) {
      PermissionStatus status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    }
    return true; // No permission needed for iOS
  }

  Future<void> saveVideoToDownloads(File videoFile) async {
    try {
      // ✅ Check and Request Permission for Android < 10
      if (Platform.isAndroid && int.parse(Platform.version.split('.')[0]) < 10) {
        var status = await Permission.storage.request();
        if (!status.isGranted) {
          Fluttertoast.showToast(msg: "Storage permission denied");
          return;
        }
      }

      // ✅ Get the Downloads directory (Works on Android 10+)
      Directory? downloadsDir = Directory('/storage/emulated/0/Download');

      // ✅ Ensure the directory exists
      if (!downloadsDir.existsSync()) {
        downloadsDir.createSync(recursive: true);
      }

      // ✅ Create a unique filename
      String newFilePath = "${downloadsDir.path}/video_${DateTime.now().millisecondsSinceEpoch}.mp4";

      // ✅ Copy the video to the Downloads folder
      File newFile = await videoFile.copy(newFilePath);

      Fluttertoast.showToast(msg: "Video saved: $newFilePath");
      print("Video saved to: $newFilePath");
    } catch (e) {
      print("Error saving video: $e");
      Fluttertoast.showToast(msg: "Error saving video");
    }
  }

  // Future<String> saveVideoToStorage(videoFile) async {
  //   try {
  //     if (Platform.isAndroid) {
  //       if (!await requestStorage2Permission()) {
  //         print("Storage permission denied");
  //         return '';
  //       }
  //
  //       // Directory? downloadsDir = await getExternalStorageDirectory();
  //       Directory? downloadsDir = Directory('/storage/emulated/0/Download');
  //       if (!downloadsDir.existsSync()) {
  //         downloadsDir.createSync(recursive: true);
  //       }
  //       String newPath = "${downloadsDir!.path}";
  //
  //
  //       Directory(newPath).createSync(recursive: true);
  //
  //       String filePath = "$newPath/${DateTime.now().millisecondsSinceEpoch}.mp4";
  //       File newFile = await videoFile.copy(filePath);
  //       Fluttertoast.showToast(msg: "Save Successfully");
  //       return newFile.path;
  //     } else if (Platform.isIOS) {
  //       String path = (await getApplicationDocumentsDirectory()).path;
  //       String newPath = "$path/${DateTime.now().millisecondsSinceEpoch}.mp4";
  //       File newFile = await videoFile.copy(newPath);
  //       return newFile.path;
  //     }
  //   } catch (e) {
  //     print("Error saving video: $e");
  //   }
  //   return '';
  // }

}


class WhatsAppShare {
  static const platform = MethodChannel("whatsapp_share");

  static Future<void> shareVideo(String phoneNumber, XFile videoFile) async {
    try {

      String videoPath = videoFile.path; // Convert XFile to path

      await platform.invokeMethod("shareVideoOnWhatsApp", {
        "phone": phoneNumber,
        "videoPath": videoFile.path,
      });

    } catch (e) {
      print("Error sharing video: $e");
    }
  }
}

