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
    this.uploadIcon = DSIcons.plus,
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
  final IconData uploadIcon;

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
    bool? showUpload,
    IconData? uploadIcon,
    Widget? uploadIconWidget,
    String? uploadText,
    Widget? uploadTextWidget,
    int? maxCount,
    double? gutter,
    DSUploaderCallback? onPreview,
    DSUploaderCallback? onDelete,
    VoidCallback? onChoice,
    DSGridThemeData? gridThemeData,
  }) {
    return DSUploaderProps(
      value: value ?? this.value,
      disabled: disabled ?? this.disabled,
      deletable: deletable ?? this.deletable,
      showUpload: showUpload ?? this.showUpload,
      uploadIcon: uploadIcon ?? this.uploadIcon,
      uploadIconWidget: uploadIconWidget ?? this.uploadIconWidget,
      uploadText: uploadText ?? this.uploadText,
      uploadTextWidget: uploadTextWidget ?? this.uploadTextWidget,
      maxCount: maxCount ?? this.maxCount,
      gutter: gutter ?? this.gutter,
      onPreview: onPreview ?? this.onPreview,
      onDelete: onDelete ?? this.onDelete,
      onChoice: onChoice ?? this.onChoice,
      gridThemeData: gridThemeData ?? this.gridThemeData,
    );
  }

  /// 合并
  DSUploaderProps merge(DSUploaderProps? other) {
    return copyWith(
      value: other?.value,
      disabled: other?.disabled,
      deletable: other?.deletable,
      showUpload: other?.showUpload,
      uploadIcon: other?.uploadIcon,
      uploadIconWidget: other?.uploadIconWidget,
      uploadText: other?.uploadText,
      uploadTextWidget: other?.uploadTextWidget,
      maxCount: other?.maxCount,
      gutter: other?.gutter,
      onPreview: other?.onPreview,
      onDelete: other?.onDelete,
      onChoice: other?.onChoice,
      gridThemeData: other?.gridThemeData,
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
        other.showUpload == showUpload &&
        other.uploadIcon == uploadIcon &&
        other.uploadIconWidget == uploadIconWidget &&
        other.uploadText == uploadText &&
        other.uploadTextWidget == uploadTextWidget &&
        other.maxCount == maxCount &&
        other.gutter == gutter &&
        other.onPreview == onPreview &&
        other.onDelete == onDelete &&
        other.onChoice == onChoice &&
        other.gridThemeData == gridThemeData;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      value,
      disabled,
      deletable,
      showUpload,
      uploadIcon,
      uploadIconWidget,
      uploadText,
      uploadTextWidget,
      maxCount,
      gutter,
      onPreview,
      onDelete,
      onChoice,
      gridThemeData,
    ];
    return hashList(values);
  }
}
