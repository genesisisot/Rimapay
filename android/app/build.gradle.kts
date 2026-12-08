import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing: android/key.properties (never committed) or CI env vars.
val keystoreProperties = Properties().apply {
    val f = rootProject.file("key.properties")
    if (f.exists()) load(FileInputStream(f))
}
fun signingValue(key: String, env: String): String? =
    (keystoreProperties.getProperty(key) ?: System.getenv(env))?.takeIf { it.isNotBlank() }

android {
    namespace = "com.rimapay.app"
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {

        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true 
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // Must match the Play Console app (Rima MFB). Never change after first upload.
        applicationId = "ng.rimabank.rimamfb"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 23
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            val storePath = signingValue("storeFile", "RIMA_UPLOAD_STORE_FILE")
            if (storePath != null) {
                storeFile = file(storePath)
                storePassword = signingValue("storePassword", "RIMA_UPLOAD_STORE_PASSWORD")
                keyAlias = signingValue("keyAlias", "RIMA_UPLOAD_KEY_ALIAS")
                keyPassword = signingValue("keyPassword", "RIMA_UPLOAD_KEY_PASSWORD")
            }
        }
    }

    buildTypes {
        release {
            val release = signingConfigs.getByName("release")
            // Fall back to debug signing only for local `flutter run --release`;
            // such builds are rejected by Play, so the bundle task checks below.
            signingConfig = if (release.storeFile != null) release else signingConfigs.getByName("debug")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
        }
    }
    flavorDimensions += "flavors"
    productFlavors {
        create("staging") {
            dimension = "flavors"
            applicationIdSuffix = ".stag"
            versionNameSuffix = " Stag"
            resValue("string", "app_name", "RimaPay-Staging")
        }
        create("production") {
            dimension = "flavors"
            resValue("string", "app_name", "RIMA MFB")
        }
    }
}

flutter {
    source = "../.."
}
dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

// Refuse to produce a release app bundle (the Play upload artifact) without the upload key.
tasks.matching { it.name.startsWith("bundle") && it.name.endsWith("Release") }.configureEach {
    doFirst {
        if (android.signingConfigs.getByName("release").storeFile == null) {
            throw GradleException(
                "Release bundle needs the upload key: create android/key.properties " +
                    "(storeFile, storePassword, keyAlias, keyPassword) or set RIMA_UPLOAD_* env vars."
            )
        }
    }
}