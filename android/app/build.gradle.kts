// android/app/build.gradle.kts
// App-level build configuration

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    // Google Services plugin for Firebase
    id("com.google.gms.google-services")
}

android {
    namespace = "com.bpkpenabur.absensi2025"
    compileSdk = 36  // ✅ UPDATED: Changed from 34 to 36 for plugin compatibility
    ndkVersion = "27.2.12479018"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.bpkpenabur.absensi2025"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion  // Minimum SDK for Firebase Auth
        targetSdk = 36  // ✅ UPDATED: Changed from 34 to 36
        versionCode = 1
        versionName = "1.0.0"
        multiDexEnabled = true  // Enable MultiDex for Firebase
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Import the Firebase BoM (Bill of Materials)
    // This ensures all Firebase libraries are compatible versions
    implementation(platform("com.google.firebase:firebase-bom:33.6.0"))
    
    // Firebase Authentication
    implementation("com.google.firebase:firebase-auth")
    
    // Google Play Services for Google Sign-In
    implementation("com.google.android.gms:play-services-auth:21.2.0")
    
    // MultiDex support for apps with many dependencies
    implementation("androidx.multidex:multidex:2.0.1")
}
