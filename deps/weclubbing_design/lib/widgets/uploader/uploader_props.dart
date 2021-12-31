part of 'uploader.dart';

/// 文件上传参数
class DSUploaderProps {
  /// 构造
  const DSUploaderProps({
    required this.value,
    this.disabled = false,
    this.deletable = true,
    this.showDeleteWhenUploading = true,
    this.showUpload = true,
    this.showUploadWhenMaxCount = true,
    this.uploadIcon,
    this.uploadIconWidget,
    this.uploadText = '上传',
    this.uploadTextWidget,
    this.maxCount = 9,
    this.onPreview,
    this.onDelete,
    this.onChoice,
    this.uploadWidget,
    this.gridThemeData,

    /// [DSGrid]
    this.columnNum = 4,
    this.iconSize,
    this.gutter = 10,
    this.border = false,
    this.center = true,
    this.square = false,
    this.clickable = false,
    this.scrollable = false,
    this.showScrollBar = true,
    this.scrollableLineNum = 8,
    this.contentDirection = Axis.vertical,
  });

  /// 开关选中状态
  final List<DSUploaderItem> value;

  /// 是否禁用文件上传
  final bool disabled;

  /// 是否展示删除按钮
  final bool deletable;

  /// 上传时是否展示删除按钮
  final bool showDeleteWhenUploading;

  /// 是否展示上传区域
  final bool showUpload;

  /// 达到最大上传数时是否展示上传区域
  final bool showUploadWhenMaxCount;

  /// 上传区域图标
  final IconData? uploadIcon;

  /// 上传区域图标组件
  final Widget? uploadIconWidget;

  /// 上传区域文字
  final String uploadText;

  /// 上传区域文字组件
  final Widget? uploadTextWidget;

  /// 文件上传数量限制
  final int maxCount;

  /// 文件点击回调
  final DSUploaderCallback? onPreview;

  /// 文件删除回调
  final DSUploaderCallback? onDelete;

  /// 文件选择回调
  final VoidCallback? onChoice;

  /// 上传按钮组件
  final Widget? uploadWidget;

  /// 宫格主题
  final DSGridThemeData? gridThemeData;

  /// [DSGrid]
  /// 列数
  final int columnNum;

  /// 图标大小
  final double? iconSize;

  /// 格子之间的间距
  final double gutter;

  /// 是否显示边框
  final bool border;

  /// 是否将格子内容居中显示
  final bool center;

  /// 是否将格子固定为正方形
  final bool square;

  /// 是否开启格子点击反馈
  final bool clickable;

  /// 滚动
  final bool scrollable;

  /// 是否显示滚动条
  final bool showScrollBar;

  /// 滚动时一行个数
  final int scrollableLineNum;

  /// 格子内容排列的方向，可选值为 `horizontal` `vertical`
  final Axis contentDirection;

  /// 复制
  DSUploaderProps copyWith({
    List<DSUploaderItem>? value,
    bool? disabled,
    bool? deletable,
    bool? showDeleteWhenUploading,
    bool? showUpload,
    bool? showUploadWhenMaxCount,
    IconData? uploadIcon,
    Widget? uploadIconWidget,
    String? uploadText,
    Widget? uploadTextWidget,
    int? maxCount,
    DSUploaderCallback? onPreview,
    DSUploaderCallback? onDelete,
    VoidCallback? onChoice,
    Widget? uploadWidget,
    DSGridThemeData? gridThemeData,

    /// [DSGrid]
    int? columnNum,
    double? iconSize,
    double? gutter,
    bool? border,
    bool? center,
    bool? square,
    bool? clickable,
    bool? scrollable,
    bool? showScrollBar,
    int? scrollableLineNum,
    Axis? contentDirection,
  }) {
    return DSUploaderProps(
      value: value ?? this.value,
      disabled: disabled ?? this.disabled,
      deletable: deletable ?? this.deletable,
      showDeleteWhenUploading:
          showDeleteWhenUploading ?? this.showDeleteWhenUploading,
      showUpload: showUpload ?? this.showUpload,
      showUploadWhenMaxCount:
          showUploadWhenMaxCount ?? this.showUploadWhenMaxCount,
      uploadIcon: uploadIcon ?? this.uploadIcon,
      uploadIconWidget: uploadIconWidget ?? this.uploadIconWidget,
      uploadText: uploadText ?? this.uploadText,
      uploadTextWidget: uploadTextWidget ?? this.uploadTextWidget,
      maxCount: maxCount ?? this.maxCount,
      onPreview: onPreview ?? this.onPreview,
      onDelete: onDelete ?? this.onDelete,
      onChoice: onChoice ?? this.onChoice,
      uploadWidget: uploadWidget ?? this.uploadWidget,
      gridThemeData: gridThemeData ?? this.gridThemeData,

      /// [DSGrid]
      columnNum: columnNum ?? this.columnNum,
      iconSize: iconSize ?? this.iconSize,
      gutter: gutter ?? this.gutter,
      border: border ?? this.border,
      center: center ?? this.center,
      square: square ?? this.square,
      clickable: clickable ?? this.clickable,
      scrollable: scrollable ?? this.scrollable,
      showScrollBar: showScrollBar ?? this.showScrollBar,
      scrollableLineNum: scrollableLineNum ?? this.scrollableLineNum,
      contentDirection: contentDirection ?? this.contentDirection,
    );
  }

  /// 合并
  DSUploaderProps merge(DSUploaderProps? other) {
    return copyWith(
      value: other?.value,
      disabled: other?.disabled,
      deletable: other?.deletable,
      showDeleteWhenUploading: other?.showDeleteWhenUploading,
      showUpload: other?.showUpload,
      showUploadWhenMaxCount: other?.showUploadWhenMaxCount,
      uploadIcon: other?.uploadIcon,
      uploadIconWidget: other?.uploadIconWidget,
      uploadText: other?.uploadText,
      uploadTextWidget: other?.uploadTextWidget,
      maxCount: other?.maxCount,
      onPreview: other?.onPreview,
      onDelete: other?.onDelete,
      onChoice: other?.onChoice,
      uploadWidget: other?.uploadWidget,
      gridThemeData: other?.gridThemeData,

      /// [DSGrid]
      columnNum: other?.columnNum,
      iconSize: other?.iconSize,
      gutter: other?.gutter,
      border: other?.border,
      center: other?.center,
      square: other?.square,
      clickable: other?.clickable,
      scrollable: other?.scrollable,
      showScrollBar: other?.showScrollBar,
      scrollableLineNum: other?.scrollableLineNum,
      contentDirection: other?.contentDirection,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSUploaderProps &&
        other.value == value &&
        other.disabled == disabled &&
        other.deletable == deletable &&
        other.showDeleteWhenUploading == showDeleteWhenUploading &&
        other.showUpload == showUpload &&
        other.showUploadWhenMaxCount == showUploadWhenMaxCount &&
        other.uploadIcon == uploadIcon &&
        other.uploadIconWidget == uploadIconWidget &&
        other.uploadText == uploadText &&
        other.uploadTextWidget == uploadTextWidget &&
        other.maxCount == maxCount &&
        other.onPreview == onPreview &&
        other.onDelete == onDelete &&
        other.onChoice == onChoice &&
        other.uploadWidget == uploadWidget &&
        other.gridThemeData == gridThemeData &&
        other.columnNum == columnNum &&
        other.iconSize == iconSize &&
        other.gutter == gutter &&
        other.border == border &&
        other.center == center &&
        other.square == square &&
        other.clickable == clickable &&
        other.scrollable == scrollable &&
        other.showScrollBar == showScrollBar &&
        other.scrollableLineNum == scrollableLineNum &&
        other.contentDirection == contentDirection;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      value,
      disabled,
      deletable,
      showDeleteWhenUploading,
      showUpload,
      showUploadWhenMaxCount,
      uploadIcon,
      uploadIconWidget,
      uploadText,
      uploadTextWidget,
      maxCount,
      onPreview,
      onDelete,
      onChoice,
      uploadWidget,
      gridThemeData,

      /// [DSGrid]
      columnNum,
      iconSize,
      gutter,
      border,
      center,
      square,
      clickable,
      scrollable,
      showScrollBar,
      scrollableLineNum,
      contentDirection,
    ];
    return hashList(values);
  }
}
