import 'package:flutter/services.dart';

class WhatsAppShare {
  static const MethodChannel _channel = MethodChannel("com.demo.methodchannel");

  static Future<void> shareVideoToWhatsApp(String number, String videoPath,
      String message) async {
    try {
      await _channel.invokeMethod("sendNative", {
        "num": number,
        "video": videoPath,
        "msg": message,
      });
    } on PlatformException catch (e) {
      print("Failed to share video: $e");
    }
  }
}