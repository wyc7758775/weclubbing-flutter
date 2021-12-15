# 环信
-keep class com.hyphenate.** {*;}
-dontwarn  com.hyphenate.**

# 阿里云oss
-keep class com.alibaba.sdk.android.oss.** { *; }
-dontwarn okio.**
-dontwarn org.apache.commons.codec.binary.**

# 阿里云播放器
-keep class com.alivc.**{*;}
-keep class com.aliyun.**{*;}
-keep class com.cicada.**{*;}
-dontwarn com.alivc.**
-dontwarn com.aliyun.**
-dontwarn com.cicada.**

# 阿里云推送
-keepclasseswithmembernames class ** {
    native <methods>;
}
-keepattributes Signature
-keep class sun.misc.Unsafe { *; }
-keep class com.taobao.** {*;}
-keep class com.alibaba.** {*;}
-keep class com.alipay.** {*;}
-keep class com.ut.** {*;}
-keep class com.ta.** {*;}
-keep class anet.**{*;}
-keep class anetwork.**{*;}
-keep class org.android.spdy.**{*;}
-keep class org.android.agoo.**{*;}
-keep class android.os.**{*;}
-keep class org.json.**{*;}
-dontwarn com.taobao.**
-dontwarn com.alibaba.**
-dontwarn com.alipay.**
-dontwarn anet.**
-dontwarn org.android.spdy.**
-dontwarn org.android.agoo.**
-dontwarn anetwork.**
-dontwarn com.ut.**
-dontwarn com.ta.**

# 小米
-keep class com.xiaomi.** {*;}
-dontwarn com.xiaomi.**

# 华为
-keep class com.huawei.** {*;}
-dontwarn com.huawei.**

# vivo
-keep class com.vivo.** {*;}
-dontwarn com.vivo.**

# oppo
-keep public class * extends android.app.Service

# 魅族
-keep class com.meizu.cloud.** {*;}
-dontwarn com.meizu.cloud.**

# 谷歌
-keep class com.google.firebase.**{*;}
-dontwarn com.google.firebase.**

# 腾讯云
-keep class com.tencent.** { *; }

# mmkv
#-keepclasseswithmembers,includedescriptorclasses class com.tencent.mmkv.** {
#    native <methods>;
#    long nativeHandle;
#    private static *** onMMKVCRCCheckFail(***);
#    private static *** onMMKVFileLengthError(***);
#    private static *** mmkvLogImp(...);
#    private static *** onContentChangedByOuterProcess(***);
#}

# 高德地图
# 3D 地图 V5.0.0之后：
-keep class com.amap.api.maps.**{*;}
-keep class com.autonavi.**{*;}
-keep class com.amap.api.trace.**{*;}
# 定位
-keep class com.amap.api.location.**{*;}
-keep class com.amap.api.fence.**{*;}
-keep class com.autonavi.aps.amapapi.model.**{*;}
# 搜索
-keep class com.amap.api.services.**{*;}
# 2D地图
-keep class com.amap.api.maps2d.**{*;}
-keep class com.amap.api.mapcore2d.**{*;}
# 导航
-keep class com.amap.api.navi.**{*;}
-keep class com.autonavi.**{*;}

# sentry
-keep class io.sentry.flutter.** { *; }