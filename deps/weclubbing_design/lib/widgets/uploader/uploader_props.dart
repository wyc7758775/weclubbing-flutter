part of 'uploader.dart';

/// 文件上传参数
class DSUploaderProps {
  /// 构造
  const DSUploaderProps({
    required this.value,
    this.disabled = false,
    this.deletable = true,
    this.showUpload = true,
    this.uploadIcon = DSIcons.plus,
    this.uploadIconWidget,
    this.uploadText = '上传',
    this.uploadTextWidget,
    this.maxCount,
    this.gutter = 10,
    this.onPreview,
    this.onDelete,
    this.onChoice,
    this.gridThemeData,
  });

  /// 开关选中状态
  final List<DSUploaderItem> value;

  /// 是否禁用文件上传
  final bool disabled;

  /// 是否展示删除按钮
  final bool deletable;

  /// 是否展示上传区域
  final bool showUpload;

  /// 上传区域图标
  final IconData uploadIcon;

  /// 上传区域图标组件
  final Widget? uploadIconWidget;

  /// 上传区域文字
  final String uploadText;

  /// 上传区域文字组件
  final Widget? uploadTextWidget;

  /// 文件上传数量限制
  final int? maxCount;

  /// 间隔
  final double gutter;

  /// 文件点击回调
  final DSUploaderCallback? onPreview;

  /// 文件删除回调
  final DSUploaderCallback? onDelete;

  /// 文件选择回调
  final VoidCallback? onChoice;

  /// 宫格主题
  final DSGridThemeData? gridThemeData;
}
