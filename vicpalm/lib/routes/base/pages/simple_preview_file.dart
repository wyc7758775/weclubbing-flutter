import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/base/middlewares/simple_preview_file_middleware.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:mime/mime.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/base/middlewares/simple_preview_file_middleware.dart';

/// 文件类型
enum SimplePreviewFileType {
  /// 默认未知
  unknown,

  /// 图片
  image,

  /// 音视频
  media,

  /// 文档
  document,
}

/// 跳转参数
class SimplePreviewFileProps {
  /// 构造
  const SimplePreviewFileProps({
    String? title,
    this.fileType = SimplePreviewFileType.unknown,
    this.fileUrl = '',
  }) : title = title ?? '文件预览';

  /// 导航条标题
  final String title;

  /// 显示指定文件类型
  final SimplePreviewFileType fileType;

  /// 文件链接
  final String fileUrl;

  /// 文件链接验证
  bool get validFileUrl =>
      fileUrl.isNotEmpty &&
      (fileUrl.startsWith('http://') || fileUrl.startsWith('https://'));

  /// 文件类型
  String? get mimeType {
    try {
      final _uri = Uri.parse(fileUrl);
      if (_uri.path.isNotEmpty) {
        return lookupMimeType(_uri.path);
      }
    } catch (_) {}
  }

  /// 是否未知
  bool get isUnknown {
    return fileType == SimplePreviewFileType.unknown;
  }

  /// 是否图片
  bool get isImage {
    if (fileType == SimplePreviewFileType.image) {
      return true;
    } else if (isUnknown && mimeType != null) {
      return mimeType!.startsWith('image/');
    }
    return false;
  }

  /// 是否音视频
  bool get isMedia {
    if (fileType == SimplePreviewFileType.media) {
      return true;
    } else if (isUnknown && mimeType != null) {
      return mimeType!.startsWith('audio/') || mimeType!.startsWith('video/');
    }
    return false;
  }

  /// 是否文档
  bool get isDocument {
    if (fileType == SimplePreviewFileType.media) {
      return true;
    } else if (isUnknown && mimeType != null) {
      return
          // .doc
          mimeType == 'application/msword' ||
              // .docx
              mimeType ==
                  'application/vnd.openxmlformats-officedocument.wordprocessingml.document' ||
              // .pdf
              mimeType == 'application/pdf' ||
              // .xls
              mimeType == 'application/vnd.ms-excel' ||
              // .xlsx
              mimeType ==
                  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' ||
              // .ppt
              mimeType == 'application/vnd.ms-powerpoint' ||
              // .pptx
              mimeType ==
                  'application/vnd.openxmlformats-officedocument.presentationml.presentation' ||
              // .txt
              mimeType == 'text/plain' ||
              // .zip
              mimeType == 'application/zip' ||
              // .rar
              mimeType == 'application/x-rar-compressed' ||
              // .7z
              mimeType == 'application/x-7z-compressed' ||
              // .wps
              mimeType == 'application/application/vnd.ms-works';
    }
    return false;
  }

  ///
  SimplePreviewFileProps fromJson(Map<String, String?>? value) =>
      SimplePreviewFileProps(
        title: value?['title'],
        fileType: _stringToFileType(value?['fileType']),
        fileUrl: value?['fileUrl'] ?? '',
      );

  ///
  Map<String, String> toJson() {
    return <String, String>{
      'title': title,
      'fileType': fileType.toString(),
      'fileUrl': fileUrl,
    };
  }

  SimplePreviewFileType _stringToFileType(String? type) {
    if (type == null ||
        type.isEmpty ||
        !type.startsWith('SimplePreviewFileType.')) {
      return SimplePreviewFileType.unknown;
    }
    final _type = type.split('.').last;
    switch (_type) {
      case 'image':
        return SimplePreviewFileType.image;
      case 'media':
        return SimplePreviewFileType.media;
      case 'document':
        return SimplePreviewFileType.document;
      default:
        return SimplePreviewFileType.unknown;
    }
  }
}

/// 文件预览错误视图
/// 路由中间件[SimplePreviewFileMiddleware]重定向
@GetXRouteGetPage(
  name: BasePageKeys.simplePreviewFile,
  middlewares: [SimplePreviewFileMiddleware],
)
class SimplePreviewFile extends StatelessWidget {
  /// 跳转
  ///
  /// ```dart
  ///
  /// SimplePreviewFile.open(
  ///   SimplePreviewFileProps(
  ///     title: item.title,
  ///     fileUrl: item.url ?? '',
  ///   ),
  /// );
  ///
  /// ```
  static void open(SimplePreviewFileProps props) {
    Get.toNamed<void>(
      BasePageKeys.simplePreviewFile,
      parameters: props.toJson(),
    );
  }

  /// 构造
  const SimplePreviewFile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _props = const SimplePreviewFileProps().fromJson(Get.parameters);
    return Scaffold(
      appBar: DSNavBar(titleText: _props.title),
      body: DSLoaderWidget.error(
        padding: const EdgeInsets.all(50),
        text: '暂不支持该文件类型',
        reloadText: _props.fileUrl,
      ),
    );
  }
}
