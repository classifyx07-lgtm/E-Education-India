package `in`.india.eeducation

import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Bundle
import android.util.Log
import android.widget.Toast
import androidx.core.content.FileProvider
import com.google.gson.Gson
import io.flutter.embedding.android.FlutterActivity
import io.flutter.plugin.common.MethodChannel
import org.json.JSONObject
import java.io.File
import io.flutter.embedding.engine.FlutterEngine
import android.view.WindowManager

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.demo.methodchannel"
    private val CHANNELNew = "secureScreen"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNELNew).setMethodCallHandler { call, result ->
            when (call.method) {
                "enableSecureFlag" -> {
                    window.setFlags(WindowManager.LayoutParams.FLAG_SECURE, WindowManager.LayoutParams.FLAG_SECURE)
                    result.success(null)
                }
                "disableSecureFlag" -> {
                    window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }




    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
//disable screen shoot
//        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
///end disable screen shoot

        MethodChannel(
            flutterEngine!!.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->
            if (call.method == "sendNative") {
                try {
                    val gson = Gson()
                    val parameters = JSONObject(gson.toJson(call.arguments))
                    val videoPath = parameters.getString("video")  // Video file path
                    val number = parameters.getString("num")
                    val message = parameters.getString("msg")

                    openWhatsAppAndSendVideo(videoPath, number, message)

                } catch (e: Exception) {
                    Log.e("MethodChannel Error", "$e")
                    Toast.makeText(this, "Error processing request", Toast.LENGTH_SHORT).show()
                }
            }
        }
    }

    // Function to check if WhatsApp is installed
    private fun isAppInstalled(ctx: Context, packageName: String): Boolean {
        val pm = ctx.packageManager
        return try {
            pm.getPackageInfo(packageName, PackageManager.GET_ACTIVITIES)
            true
        } catch (e: PackageManager.NameNotFoundException) {
            false
        }
    }

    // Function to share a video via WhatsApp
    fun openWhatsAppAndSendVideo(videoPath: String, number: String, textMessage: String) {
        var appPackage = ""

        if (isAppInstalled(this, "com.whatsapp.w4b")) {
            appPackage = "com.whatsapp.w4b"
        } else if (isAppInstalled(this, "com.whatsapp")) {
            appPackage = "com.whatsapp"
        } else {
            Toast.makeText(this, "WhatsApp is not installed", Toast.LENGTH_LONG).show()
            return
        }

        try {
            val videoFile = File(videoPath)
            if (!videoFile.exists()) {
                Toast.makeText(this, "Video file not found", Toast.LENGTH_LONG).show()
                return
            }

            // Get a content URI using FileProvider
            val videoUri: Uri = FileProvider.getUriForFile(
                this,
                "in.india.eeducation.fileprovider", // Change this to your package name
                videoFile
            )

            val waIntent = Intent(Intent.ACTION_SEND).apply {
                type = "video/*"
                setPackage(appPackage)
//                putExtra("jid", "$number@s.whatsapp.net") // WhatsApp JID
                putExtra("jid", "$number@s.whatsapp.net") // WhatsApp JID
                putExtra(Intent.EXTRA_STREAM, videoUri)
                putExtra(Intent.EXTRA_TEXT, textMessage)
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }

            startActivity(Intent.createChooser(waIntent, "Share video via WhatsApp"))

        } catch (e: Exception) {
            Log.e("Error on sharing", "$e ")
            Toast.makeText(this, "Failed to share video", Toast.LENGTH_SHORT).show()
        }
    }
}
