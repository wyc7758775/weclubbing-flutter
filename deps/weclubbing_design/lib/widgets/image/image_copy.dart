// import 'dart:io';
// import 'dart:ui';
//
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
//
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter_cache_manager/flutter_cache_manager.dart';
//
// import '../../theme/theme_2.dart';
//
// import '../icon/icon.dart';
//
// part 'image_theme.dart';
//
// /// 图片
// class DSImage extends StatelessWidget {
//   /// 初始化
//   const DSImage(
//     this.src, {
//     Key? key,
//
//     /// CachedNetworkImage
//     this.httpHeaders,
//     this.imageBuilder,
//     this.placeholder,
//     // this.progressIndicatorBuilder,
//     this.errorWidget,
//     this.fadeOutDuration = Duration.zero,
//     this.fadeOutCurve = Curves.easeOut,
//     this.fadeInDuration = Duration.zero,
//     this.fadeInCurve = Curves.easeIn,
//     this.width,
//     this.height,
//     this.fit = BoxFit.fill,
//     this.alignment = Alignment.center,
//     this.repeat = ImageRepeat.noRepeat,
//     this.matchTextDirection = false,
//     this.cacheManager,
//     this.useOldImageOnUrlChange = false,
//     this.color,
//     this.filterQuality = FilterQuality.low,
//     this.colorBlendMode,
//     this.placeholderFadeInDuration,
//     this.memCacheWidth,
//     this.memCacheHeight,
//     this.cacheKey,
//     this.maxWidthDiskCache,
//     this.maxHeightDiskCache,
//
//     /// custom
//     this.radius = 0,
//     this.round = false,
//     this.showProgress = false,
//     this.showLoading = true,
//     this.showError = true,
//     this.loadingIcon = DSIcons.photo,
//     this.errorIcon = DSIcons.photoFail,
//     this.progressWidget,
//     this.loadingWidget,
//   }) : super(key: key);
//
//   /// 链接
//   final String src;
//
//   /// 缓存
//   final BaseCacheManager? cacheManager;
//
//   /// 缓存关键字
//   final String? cacheKey;
//
//   /// 自定义构建渲染
//   final ImageWidgetBuilder? imageBuilder;
//
//   /// 覆盖层
//   final PlaceholderWidgetBuilder? placeholder;
//
//   /// 下载进度构建渲染
//   // final ProgressIndicatorBuilder? progressIndicatorBuilder;
//
//   /// 错误构建渲染
//   final LoadingErrorWidgetBuilder? errorWidget;
//
//   /// 覆盖物淡入动画时间
//   final Duration? placeholderFadeInDuration;
//
//   /// 覆盖物淡出动画时间
//   final Duration? fadeOutDuration;
//
//   ///
//   final Curve fadeOutCurve;
//
//   /// 淡入动画时间
//   final Duration fadeInDuration;
//
//   ///
//   final Curve fadeInCurve;
//
//   /// 宽度
//   final double? width;
//
//   /// 高度
//   final double? height;
//
//   /// 适配
//   final BoxFit? fit;
//
//   /// 定位
//   final Alignment alignment;
//
//   /// 重复
//   final ImageRepeat repeat;
//
//   ///
//   final bool matchTextDirection;
//
//   /// 网络请求头
//   final Map<String, String>? httpHeaders;
//
//   /// 是否使用旧图片
//   final bool useOldImageOnUrlChange;
//
//   /// 颜色
//   final Color? color;
//
//   /// 颜色混合模式
//   final BlendMode? colorBlendMode;
//
//   /// 图片质量
//   final FilterQuality filterQuality;
//
//   /// 缓存宽度
//   final int? memCacheWidth;
//
//   /// 缓存高度
//   final int? memCacheHeight;
//
//   /// 缓存最大宽度
//   final int? maxWidthDiskCache;
//
//   /// 缓存最大高度
//   final int? maxHeightDiskCache;
//
//   /// custom
//
//   /// 圆角大小
//   final double radius;
//
//   /// 是否显示为圆形
//   final bool round;
//
//   /// 是否展示下载进度
//   final bool showProgress;
//
//   /// 是否展示加载中提示
//   final bool showLoading;
//
//   /// 是否展示加载失败提示
//   final bool showError;
//
//   /// 加载时提示的图标
//   final IconData loadingIcon;
//
//   /// 失败时提示的图标
//   final IconData errorIcon;
//
//   /// 下载进度组件
//   final Widget? progressWidget;
//
//   /// 加载时提示的组件
//   final Widget? loadingWidget;
//
//   /// 是否展示下载进度
//   bool get hasProgress => showProgress && progressWidget != null;
//
//   /// 是否网络图片
//   bool get isNetwork =>
//       RegExp(r'^(http|https):\/\/([\w.]+\/?)\S*').hasMatch(src);
//
//   /// 是否本地文件
//   bool get isFile => RegExp(r'^(file):\/\/([\w.]+\/?)\S*').hasMatch(src);
//
//   /// 构建渲染
//   @override
//   Widget build(BuildContext context) {
//     if (isNetwork) {
//       return CachedNetworkImage(
//         imageUrl: src,
//         httpHeaders: httpHeaders,
//         imageBuilder: imageBuilder,
//         placeholder: renderPlaceholder,
//         // progressIndicatorBuilder: renderProgressIndicator,
//         errorWidget: renderError,
//         fadeOutDuration: fadeOutDuration,
//         fadeOutCurve: fadeOutCurve,
//         fadeInDuration: fadeInDuration,
//         fadeInCurve: fadeInCurve,
//         width: width,
//         height: height,
//         fit: fit,
//         alignment: alignment,
//         repeat: repeat,
//         matchTextDirection: matchTextDirection,
//         cacheManager: cacheManager,
//         useOldImageOnUrlChange: useOldImageOnUrlChange,
//         color: color,
//         filterQuality: filterQuality,
//         colorBlendMode: colorBlendMode,
//         placeholderFadeInDuration: placeholderFadeInDuration,
//         memCacheWidth: memCacheWidth,
//         memCacheHeight: memCacheHeight,
//         cacheKey: cacheKey,
//         maxWidthDiskCache: maxWidthDiskCache,
//         maxHeightDiskCache: maxHeightDiskCache,
//       );
//     } else if (isFile) {
//       return Image.file(File(src));
//     } else {
//       return Image.asset(src);
//     }
//   }
//
//   /// 下载进度
//   // Widget renderProgressIndicator(
//   //   BuildContext context,
//   //   String url,
//   //   DownloadProgress progress,
//   // ) {
//   //   if (progressIndicatorBuilder != null) {
//   //     progressIndicatorBuilder!(context, url, progress);
//   //   }
//   //   if (hasProgress) {}
//   //   return const SizedBox();
//   // }
//
//   /// 覆盖物
//   Widget renderPlaceholder(
//     BuildContext context,
//     String url,
//   ) {
//     final imageThemeData = DSImageTheme.of(context);
//     if (placeholder != null) {
//       return placeholder!(context, url);
//     }
//     if (hasProgress || !showLoading) {
//       if (loadingWidget != null) {
//         return loadingWidget!;
//       }
//       return DSIcon(
//         icon: loadingIcon,
//         size: imageThemeData.imageLoadingIconSize,
//         color: imageThemeData.imageLoadingIconColor,
//       );
//     }
//     return const SizedBox();
//   }
//
//   /// 失败
//   Widget renderError(
//     BuildContext context,
//     String url,
//     dynamic error,
//   ) {
//     final imageThemeData = DSImageTheme.of(context);
//     if (errorWidget != null) {
//       return errorWidget!(context, url, error);
//     }
//     return DSIcon(
//       icon: errorIcon,
//       size: imageThemeData.imageLoadingIconSize,
//       color: imageThemeData.imageLoadingIconColor,
//     );
//   }
// }
