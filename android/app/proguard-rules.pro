# Flutter wrapper
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Keep Tink / flutter_secure_storage classes
-keepclassmembers class * {
    @com.google.crypto.tink.shaded.protobuf.* <fields>;
}
-dontwarn com.google.errorprone.annotations.*
-dontwarn javax.annotation.**
