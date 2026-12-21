# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# Keep WebRTC and JNI Zero classes and native callbacks in minified release builds.
-keepattributes *Annotation*
-keep class org.webrtc.** { *; }
-keep class org.jni_zero.** { *; }
-dontwarn org.jni_zero.JniZeroJni
-keepclassmembers class * {
    @org.webrtc.CalledByNative <methods>;
}
-keepclassmembers class * {
    @org.webrtc.CalledByNativeUnchecked <methods>;
}
-keepclassmembers class * {
    @org.jni_zero.CalledByNative <methods>;
}
-keepclassmembers class * {
    @org.jni_zero.CalledByNativeUnchecked <methods>;
}
