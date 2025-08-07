import 'package:firebase_auth/firebase_auth.dart';
import 'package:rainboweduzone/styles/design.dart';

class PhoneAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void verifyPhoneNumber(String phoneNumber) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        // ✅ Auto verification is successful (OTP not needed)
        await _auth.signInWithCredential(credential);
        print("Phone number automatically verified!");
        DesignConfig.toast("Phone number automatically verified!");
      },
      verificationFailed: (FirebaseAuthException e) {
        // ❌ Auto verification failed
        print("Verification Failed: ${e.message}");
      },
      codeSent: (String verificationId, int? resendToken) {
        // 🔹 OTP sent, but we are not using it
        print("OTP Sent: $verificationId");
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        // 🔄 Auto retrieval timed out, OTP is required
        print("Auto Retrieval Timeout: $verificationId");
      },
    );
  }
}
