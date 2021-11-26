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