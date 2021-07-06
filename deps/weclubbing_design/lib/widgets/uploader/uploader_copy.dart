// import 'package:flutter/material.dart';
//
//
// import 'uploader_types.dart';
//
// /// 回调
// typedef DSUploaderCallback = void Function(DSUploaderItem item, int index);
//
// /// Uploader 文件上传
// class DSUploader extends StatelessWidget {
//   ///
//   const DSUploader({
//     Key? key,
//     required this.value,
//     this.disabled = false,
//     this.deletable = true,
//     this.showUpload = true,
//     this.uploadIcon = DSIcons.photograph,
//     this.uploadIconWidget,
//     this.maxCount,
//     this.gutter = 10,
//     this.onPreview,
//     this.onDelete,
//     this.onChoice,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 开关选中状态
//   final List<DSUploaderItem> value;
//
//   /// 是否禁用文件上传
//   final bool disabled;
//
//   /// 是否展示删除按钮
//   final bool deletable;
//
//   /// 是否展示上传区域
//   final bool showUpload;
//
//   /// 上传区域图标
//   final IconData uploadIcon;
//
//   /// 上传区域图标组件
//   final Widget? uploadIconWidget;
//
//   /// 文件上传数量限制
//   final int? maxCount;
//
//   /// 间隔
//   final double gutter;
//
//   /// 文件点击回调
//   final DSUploaderCallback? onPreview;
//
//   /// 文件删除回调
//   final DSUploaderCallback? onDelete;
//
//   /// 文件选择回调
//   final VoidCallback? onChoice;
//
//   /// 自定义主题
//   final DSUploaderTheme? theme;
//
//   /// 自定义样式
//   final DSUploaderStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSUploaderStyles get _styles => styles ?? DSUploaderStyles(theme: theme);
//
//   @override
//   Widget build(BuildContext context) {
//     final List<DSGridItem> children = [];
//     final length = value.length;
//     for (var index = 0; index < length; index += 1) {
//       children.add(_renderItem(value[index], index));
//     }
//     if (showUpload && (maxCount == null || length < maxCount!)) {
//       children.add(_renderUploadItem());
//     }
//     return DSRow(
//       styles: _styles.getContainerStyles().copyWith(paddingVertical: gutter),
//       children: [
//         DSCol(
//           children: [
//             DSGrid(
//               itemHeight: _styles.activeTheme.uploaderSize,
//               gutter: gutter,
//               border: false,
//               theme: _styles.themeConfig.components.gridTheme.copyWith(
//                 gridItemContentBackgroundColor: Colors.transparent,
//               ),
//               children: children,
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   DSGridItem _renderItem(DSUploaderItem item, int index) {
//     return DSGridItem(
//       theme: _styles.themeConfig.components.gridTheme,
//       onPress: () => _handlePreview(item, index),
//       renderChild: (double itemWidth, double itemHeight) {
//         final sizeStyles = DSViewStyles(
//           width: itemWidth,
//           height: itemHeight,
//         );
//         return DSView(
//           styles: _styles.getItemContainerStyles().merge(sizeStyles),
//           children: [
//             DSImage(
//               item.url,
//               styles: DSImageStyles(
//                 containerStyles: sizeStyles,
//               ),
//             ),
//             if (item.status != DSUploaderStatus.done)
//               DSView(
//                 styles: _styles.getItemMaskStyles().merge(sizeStyles),
//                 children: [
//                   if (item.status == DSUploaderStatus.uploading)
//                     DSLoading(
//                       size: _styles.activeTheme.uploaderLoadingIconSize,
//                       color: _styles.activeTheme.uploaderLoadingIconColor,
//                     )
//                   else
//                     DSIcon(
//                       DSIcons.close,
//                       size: _styles.activeTheme.uploaderMaskIconSize,
//                       color: _styles.activeTheme.uploaderMaskIconColor,
//                       onPress: () => _handleDelete(item, index),
//                     ),
//                   if (item.message != null)
//                     DSView(
//                       styles: _styles.getItemMaskTextContainerStyles(),
//                       children: [
//                         DSTextView(
//                           text: item.message,
//                           styles: _styles.getItemMaskTextStyles(),
//                         )
//                       ],
//                     )
//                 ],
//               ),
//             if (deletable && item.status != DSUploaderStatus.uploading)
//               DSView(
//                 styles: _styles.getItemDeleteContainerStyles(),
//                 children: [
//                   DSIcon(
//                     DSIcons.cross,
//                     size: _styles.activeTheme.uploaderDeleteIconSize,
//                     color: _styles.activeTheme.uploaderDeleteIconColor,
//                     onPress: () => _handleDelete(item, index),
//                     styles: _styles.getItemDeleteStyles(),
//                   ),
//                 ],
//               ),
//           ],
//         );
//       },
//     );
//   }
//
//   DSGridItem _renderUploadItem() {
//     return DSGridItem(
//       onPress: disabled ? null : _handleChoice,
//       theme: _styles.themeConfig.components.gridTheme.copyWith(
//         gridItemContentBackgroundColor:
//             _styles.activeTheme.uploaderUploadInactiveBackgroundColor,
//         gridItemContentActiveColor:
//             _styles.activeTheme.uploaderUploadActiveBackgroundColor,
//       ),
//       renderChild: (double itemWidth, double itemHeight) {
//         final sizeStyles = DSViewStyles(
//           width: itemWidth,
//           height: itemHeight,
//         );
//         DSViewStyles uploadItemContainerStyles =
//             _styles.getUploadItemContainerStyles().merge(sizeStyles);
//         if (disabled) {
//           uploadItemContainerStyles = uploadItemContainerStyles.copyWith(
//             opacity: _styles.activeTheme.uploaderDisabledOpacity,
//           );
//         }
//         return DSView(
//           styles: uploadItemContainerStyles,
//           children: [
//             if (uploadIconWidget != null)
//               uploadIconWidget!
//             else
//               DSIcon(
//                 uploadIcon,
//                 size: _styles.activeTheme.uploaderIconSize,
//                 color: _styles.activeTheme.uploaderIconColor,
//               ),
//           ],
//         );
//       },
//     );
//   }
//
//   void _handleChoice() {
//     if (onChoice != null) {
//       onChoice!();
//     }
//   }
//
//   void _handlePreview(DSUploaderItem item, int index) {
//     if (onPreview != null) {
//       onPreview!(item, index);
//     }
//   }
//
//   void _handleDelete(DSUploaderItem item, int index) {
//     if (onDelete != null) {
//       onDelete!(item, index);
//     }
//   }
// }
