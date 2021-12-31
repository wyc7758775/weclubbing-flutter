import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_icons/weclubbing_icons.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import '../../theme/theme.dart';
import '../grid/grid.dart';
import '../icon/icon.dart';
import '../image/image.dart';
import '../loading/loading.dart';
import '../touchable/touchable.dart';

part 'uploader_props.dart';
part 'uploader_theme.dart';
part 'uploader_types.dart';

/// 回调
typedef DSUploaderCallback = void Function(DSUploaderItem item, int index);

/// Uploader 文件上传
class DSUploader extends StatelessWidget {
  ///
  const DSUploader({
    Key? key,
    required this.props,
  }) : super(key: key);

  /// 参数
  final DSUploaderProps props;

  @override
  Widget build(BuildContext context) {
    final _uploaderThemeData = DSUploaderTheme.of(context);

    final List<Widget> children = [];
    final length = props.value.length;
    for (var index = 0; index < length; index += 1) {
      children.add(_renderItem(
        context,
        _uploaderThemeData,
        props.value[index],
        index,
      ));
    }
    if (props.showUpload &&
        (length < props.maxCount || props.showUploadWhenMaxCount)) {
      children.add(_renderUploadItem(_uploaderThemeData));
    }
    return DSGridTheme.merge(
      data: DSGridThemeData(
        itemContentPadding: EdgeInsets.zero,
        itemContentBackgroundColor: _uploaderThemeData.uploaderBackgroundColor,
      ).merge(props.gridThemeData),
      child: DSGrid(
        columnNum: props.columnNum,
        iconSize: props.iconSize,
        gutter: props.gutter,
        border: props.border,
        center: props.center,
        square: props.square,
        clickable: props.clickable,
        scrollable: props.scrollable,
        showScrollBar: props.showScrollBar,
        scrollableLineNum: props.scrollableLineNum,
        contentDirection: props.contentDirection,
        children: children,
      ),
    );
  }

  Widget _renderItem(
    BuildContext context,
    DSUploaderThemeData uploaderThemeData,
    DSUploaderItem item,
    int index,
  ) {
    final _textStyle = TextStyle(
      fontSize: uploaderThemeData.uploaderMaskTextFontSize,
      color: uploaderThemeData.uploaderMaskTextColor,
    );
    return DSGridItem(
      clipBehavior: Clip.hardEdge,
      decoration:
          BoxDecoration(borderRadius: uploaderThemeData.uploaderBorderRadius),
      onPress: () => _handlePreview(item, index),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (item.isImage || item.isVideo)
            if (item.data != null)
              DSImage.memory(
                item.data!,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              )
            else if (item.path != null)
              DSImage.file(
                File(item.path!),
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              )
            else if (item.url != null)
              DSImage.network(
                item.url!,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
          if (item.status != DSUploaderStatus.successed)
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: double.infinity,
              color: uploaderThemeData.uploaderMaskBackgroundColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (item.status == DSUploaderStatus.uploading)
                    DSLoading(
                      value: item.progress,
                      type: DSLoadingType.circular,
                      size: uploaderThemeData.uploaderLoadingIconSize,
                      color: uploaderThemeData.uploaderLoadingIconColor,
                      circularBackgroundColor: Colors.transparent,
                    )
                  else
                    DSIcon(
                      touchableThemeData:
                          const DSTouchableThemeData(style: ButtonStyle()),
                      icon: WBIcons.icon_square_add_to_outline,
                      size: uploaderThemeData.uploaderMaskIconSize,
                      color: uploaderThemeData.uploaderMaskIconColor,
                    ),
                  if (item.message != null) ...[
                    const SizedBox(height: 4),
                    Text(item.message!, style: _textStyle),
                  ],
                ],
              ),
            ),
          if (item.status == DSUploaderStatus.successed &&
              (item.isAudio || item.isVideo))
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: double.infinity,
              color: uploaderThemeData.uploaderMaskBackgroundColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DSIcon(
                    touchableThemeData:
                        const DSTouchableThemeData(style: ButtonStyle()),
                    icon: WBIcons.icon_circle_close_outline,
                    size: (uploaderThemeData.uploaderMaskIconSize ?? 0) * 1.5,
                    color: uploaderThemeData.uploaderMaskIconColor,
                  ),
                ],
              ),
            ),
          if (props.deletable &&
              (item.status != DSUploaderStatus.uploading ||
                  (item.status == DSUploaderStatus.uploading &&
                      props.showDeleteWhenUploading)))
            Positioned(
              top: 0,
              right: 0,
              width: 24,
              height: 24,
              child: Container(
                decoration: BoxDecoration(
                  color: uploaderThemeData.uploaderDeleteBackgroundColor,
                  borderRadius: uploaderThemeData.uploaderDeleteBorderRadius,
                ),
                child: DSIcon(
                  touchableThemeData:
                      const DSTouchableThemeData(style: ButtonStyle()),
                  icon: WBIcons.icon_delete_outline,
                  size: uploaderThemeData.uploaderDeleteIconSize,
                  color: uploaderThemeData.uploaderDeleteIconColor,
                  onPress: () => _handleDelete(item, index),
                ),
              ),
            ),
        ],
      ),
    );
  }

  DSGridItem _renderUploadItem(DSUploaderThemeData uploaderThemeData) {
    final _textStyle = TextStyle(
      fontSize: uploaderThemeData.uploaderTextFontSize,
      color: uploaderThemeData.uploaderTextColor,
    ).adaptTextStyle;
    return DSGridItem(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: uploaderThemeData.uploaderBorderRadius,
        color: uploaderThemeData.uploaderUploadActiveBackgroundColor,
      ),
      onPress: props.disabled ? null : _handleChoice,
      child: props.uploadWidget != null
          ? props.uploadWidget!
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (props.uploadIconWidget != null)
                  props.uploadIconWidget!
                else
                  DSIcon(
                    icon: props.uploadIcon,
                    size: uploaderThemeData.uploaderIconSize,
                    color: uploaderThemeData.uploaderIconColor,
                  ),
                if (props.uploadTextWidget != null)
                  props.uploadTextWidget!
                else ...[
                  const SizedBox(height: 4),
                  Text(props.uploadText, style: _textStyle),
                ],
              ],
            ),
    );
  }

  void _handleChoice() {
    if (props.onChoice != null) {
      props.onChoice!();
    }
  }

  void _handlePreview(DSUploaderItem item, int index) {
    if (props.onPreview != null) {
      props.onPreview!(item, index);
    }
  }

  void _handleDelete(DSUploaderItem item, int index) {
    if (props.onDelete != null) {
      props.onDelete!(item, index);
    }
  }
}
