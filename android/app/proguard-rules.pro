-keepattributes *Annotation*
-dontwarn com.razorpay.**

-keep class com.razorpay.** {*;}
#-keep class android.window.BackEvent { *; }


-optimizations !method/inlining/
#-keep class com.pichillilorenzo.** { *; }

#-keep class io.flutter.plugins.webviewflutter.** { *; }

-keepclasseswithmembers class * {
  public void onPayment*(...);
}