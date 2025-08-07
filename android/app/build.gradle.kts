plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services") // Add this line

}

android {
    namespace = "in.india.eeducation"
    compileSdk = 35
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "in.india.eeducation"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 23
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName

    }

    signingConfigs {
        create("release") {
            storeFile = file("../../securitykey.jks")
            storePassword = "gyanmoney"
            keyPassword = "gyanmoney"
            keyAlias = "key0"
        }
    }

    buildTypes {
        getByName("release") {
            isMinifyEnabled = true          // ✅ This must be true
            isShrinkResources = true        // ✅ Now allowed
            signingConfig = signingConfigs.getByName("release")
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }


    }
}

flutter {
    source = "../.."
}
dependencies {
    implementation("com.google.android.material:material:1.12.0")
    implementation("com.android.support:multidex:2.0.1")
    implementation("com.google.android.play:app-update:2.1.0")
    implementation("com.google.android.play:app-update-ktx:2.1.0")
    implementation("com.google.android.gms:play-services-safetynet:18.0.1")
    implementation("com.google.code.gson:gson:2.10.1")

}
