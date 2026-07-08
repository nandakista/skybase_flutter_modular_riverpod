import java.text.SimpleDateFormat
import java.util.Date
import java.util.Properties
import java.io.FileInputStream
import com.android.build.gradle.internal.api.ApkVariantOutputImpl
import org.gradle.kotlin.dsl.support.uppercaseFirstChar

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

/// ==================== Start of Keystore Config ================================
val localProperties = Properties()
val localPropertiesFile = rootProject.file("local.properties")

if (localPropertiesFile.exists()) {
    localPropertiesFile.reader(Charsets.UTF_8).use { reader ->
        localProperties.load(reader)
    }
}

val flutterVersionCode: String =
    localProperties.getProperty("flutter.versionCode") ?: "1"

val flutterVersionName: String =
    localProperties.getProperty("flutter.versionName") ?: "1.0"

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")

if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}
/// ==================== End of Keystore Config ================================

android {
    val date = Date()
    val formattedDate = SimpleDateFormat("yyyyMMdd").format(date)
    val fileName = "Basecode"

    namespace = "main.app.basecode"
    // Compile SDK: Must be >= targetSdk
    // API 36 = Android 15+ (required by some plugins like path_provider_android)
    // API 35 = Android 15 (required by Google Play starting Nov 2025)
    compileSdk = 36
    
    // NDK Version: Use latest installed NDK (28.2.13676358) for 16KB page size support
    // NDK r28+ supports 16KB page size by default
    // Using explicit version to ensure 16KB page size support
    // If flutter.ndkVersion is available, it will be used; otherwise use latest installed NDK
    ndkVersion = if (flutter.ndkVersion != null) flutter.ndkVersion else "28.2.13676358"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // Application ID will be overridden by flavor.gradle.kts for each flavor
        applicationId = "skybase.flutter.modular"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        
        // Min SDK: API 24 = Android 7.0 (Nougat)
        // Recommended minimum for modern apps and AndroidX libraries
        minSdk = 24
        
        // Target SDK: API 35 = Android 15
        // Required by Google Play Store starting November 2025
        targetSdk = 36
        
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        multiDexEnabled = true
        
        // 16KB Page Size Support
        // AGP 8.5.1+ automatically applies 16KB alignment for native libraries
        // NDK r28+ compiles with 16KB alignment by default
        // This ensures compatibility with devices using 16KB page size
        ndk {
            // Specify ABI filters if needed (optional)
            // abiFilters += listOf("armeabi-v7a", "arm64-v8a", "x86", "x86_64")
        }
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"]?.toString()
            keyPassword = keystoreProperties["keyPassword"]?.toString()
            storeFile = keystoreProperties["storeFile"]?.toString()?.let { file(it) }
            storePassword = keystoreProperties["storePassword"]?.toString()
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            // signingConfig = signingConfigs.getByName("debug")
            signingConfig = signingConfigs.getByName("release")

            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
        debug {
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false
            isShrinkResources = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }

    applicationVariants.configureEach {
        outputs.configureEach {
            (this as? ApkVariantOutputImpl)?.outputFileName =
                "${fileName} ${versionName}(${versionCode}) - ${formattedDate}(${buildType.name}).apk"
        }
    }
}

flutter {
    source = "../.."
}

apply { from("flavor.gradle.kts") }