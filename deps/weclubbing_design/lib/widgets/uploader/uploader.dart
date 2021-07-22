import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/loading/loading.dart';

/// 类型
enum DSUploaderType {
  /// 上传中
  uploading,

  /// 上传失败
  failed,

  /// 上传成功_显示图片
  image,

  /// 上传成功_显示视频
  video,
}

/// Uploader 文件上传
class DSUploader extends StatelessWidget {
  ///
  DSUploader({
    this.size = 80,
    this.type,
    this.schedule,
    required this.bgImage,
    this.onDelete,
    this.onTap,
    Key? key,
  }) : super(key: key);

  /// 尺寸
  double? size;

  /// 类型
  DSUploaderType? type;

  /// 进度
  String? schedule;

  /// 背景图
  String bgImage;

  /// 删除
  Function? onDelete;

  /// 点击事件
  Function? onTap;

  /// 视频上传成功图标
  Widget videoUploadSuccessIcon() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.5),
            borderRadius: BorderRadius.circular(32),
          ),
          child: const Icon(
            Icons.play_arrow_rounded,
            size: 32,
            color: Color(0xFF27292B),
          ),
        ),
      ],
    );
  }

  /// 预处理
  Widget uploadingAndFailedView({DSUploaderType? types}) {
    Widget item = Container();

    if (types != null) {
      switch (types) {
        case DSUploaderType.uploading:
          item = const DSLoadingTheme(
            data: DSLoadingThemeData(
              loadingSize: 22,
              loadingColor: Colors.white,
            ),
            child: DSLoading(
              type: DSLoadingType.circular,
            ),
          );
          break;
        case DSUploaderType.failed:
          item = const Icon(
            Icons.error_outline,
            size: 30,
            color: Colors.white,
          );
          break;
        case DSUploaderType.image:
          // TODO: Handle this case.
          break;
        case DSUploaderType.video:
          // TODO: Handle this case.
          break;
      }
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [item],
        ),
        const SizedBox(
          height: 7,
        ),
        Text(
          types == DSUploaderType.failed
              ? "上传失败"
              : types == DSUploaderType.uploading
                  ? schedule ?? ""
                  : "",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  /// 处理显示视图
  Widget handleView() {
    switch (type) {
      case DSUploaderType.uploading:
        return uploadingAndFailedView(types: type);
      case DSUploaderType.failed:
        return uploadingAndFailedView(types: type);
      case DSUploaderType.video:
        return videoUploadSuccessIcon();
      default:
        return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.all(
            Radius.circular(12),
          ),
          child: Image.network(
            bgImage,
            width: size,
            height: size,
            fit: BoxFit.cover,
          ),
        ),
        GestureDetector(
          onTap: () {
            if (onTap != null) {
              onTap!();
            }
          },
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: type == DSUploaderType.uploading ||
                      type == DSUploaderType.failed
                  ? Colors.black.withOpacity(.5)
                  : null,
            ),
            child: handleView(),
          ),
        ),
        Positioned(
          right: 0,
          child: GestureDetector(
            onTap: () {
              if (onDelete != null) {
                onDelete!();
              }
            },
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(.8),
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              child: const Icon(
                Icons.close,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
