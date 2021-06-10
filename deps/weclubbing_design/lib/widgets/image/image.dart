// import 'package:flutter/material.dart';
//
// import 'package:cached_network_image/cached_network_image.dart';
//
//
//
// /// 图片
// class DSImage extends StatelessWidget {
//   /// 初始化
//   const DSImage(
//     this.src, {
//     Key? key,
//     this.fit = BoxFit.fill,
//     this.width,
//     this.height,
//     this.radius = 0,
//     this.round = false,
//     this.showProgress = false,
//     this.showLoading = true,
//     this.showError = true,
//     this.loadingIcon = DSIcons.photo,
//     this.errorIcon = DSIcons.photoFail,
//     this.progressWidget,
//     this.loadingWidget,
//     this.errorWidget,
//     this.onPress,
//     this.onLongPress,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 链接
//   final String src;
//
//   /// 填充模式
//   final BoxFit fit;
//
//   /// 宽度
//   final double? width;
//
//   /// 高度
//   final double? height;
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
//   /// 失败时提示的组件
//   final Widget? errorWidget;
//
//   /// 点击回调
//   final VoidCallback? onPress;
//
//   /// 长按回调
//   final VoidCallback? onLongPress;
//
//   /// 自定义主题
//   final DSImageTheme? theme;
//
//   /// 自定义样式
//   final DSImageStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSImageStyles get _styles => styles ?? DSImageStyles(theme: theme);
//
//   /// 外层样式
//   DSViewStyles get containerStyles => _styles.getContainerStyles(
//         width: width,
//         height: height,
//         radius: radius,
//         round: round,
//       );
//
//   /// 是否展示下载进度
//   bool get hasProgress => showProgress && progressWidget != null;
//
//   /// 构建渲染
//   @override
//   Widget build(BuildContext context) {
//     final imageElement = CachedNetworkImage(
//       fit: fit,
//       width: containerStyles.computedMinWidth,
//       height: containerStyles.computedMinHeight,
//       imageUrl: src,
//       placeholder: hasProgress || !showLoading ? null : renderLoading,
//       progressIndicatorBuilder: hasProgress ? renderProgress : null,
//       errorWidget: renderError,
//       fadeOutDuration: Duration.zero,
//       fadeInDuration: Duration.zero,
//     );
//     if (onPress != null || onLongPress != null) {
//       return DSTouchable(
//         styles: containerStyles,
//         onPress: onPress,
//         onLongPress: onLongPress,
//         child: imageElement,
//       );
//     }
//     return DSView(styles: containerStyles, children: [
//       imageElement,
//     ]);
//   }
//
//   /// TODO 下载进度
//   Widget renderProgress(
//     BuildContext context,
//     String url,
//     DownloadProgress progress,
//   ) {
//     return const DSView();
//   }
//
//   /// 加载中
//   Widget renderLoading(
//     BuildContext context,
//     String url,
//   ) {
//     if (loadingWidget != null) {
//       return loadingWidget!;
//     }
//     return DSIcon(
//       loadingIcon,
//       size: _styles.activeTheme.imageLoadingIconSize,
//       color: _styles.activeTheme.imageLoadingIconColor,
//       styles: containerStyles,
//     );
//   }
//
//   /// 失败
//   Widget renderError(
//     BuildContext context,
//     String url,
//     dynamic error,
//   ) {
//     if (errorWidget != null) {
//       return errorWidget!;
//     }
//     return DSIcon(
//       errorIcon,
//       size: _styles.activeTheme.imageLoadingIconSize,
//       color: _styles.activeTheme.imageLoadingIconColor,
//       styles: containerStyles,
//     );
//   }
// }
