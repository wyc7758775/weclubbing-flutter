import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_images.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_preview_file.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_video.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_web_view.dart';
import 'package:flutter/material.dart';

/// https://www.ow365.cn 提供文件服务前置
const _ow365HttpPrefix = 'http://vip.ow365.cn/?i=20952&furl=';
const _ow365HttpsPrefix = 'https://vip.ow365.cn/?i=20952&ssl=1&furl=';

/// 文件预览中间件
class SimplePreviewFileMiddleware extends GetMiddleware {
  ///
  SimplePreviewFileMiddleware() : super(priority: -1);

  @override
  RouteSettings? redirect(String? route) {
    final _props = const SimplePreviewFileProps().fromJson(Get.parameters);
    // 跳转到预览文件默认错误页
    if (route == null || !_props.validFileUrl) {
      return null;
    }
    // 是否图片
    if (_props.isImage) {
      return RouteSettings(
        name: BasePageKeys.simpleImages,
        arguments: SimpleImagesProps(
          index: 0,
          images: [_props.fileUrl],
        ),
      );
    }
    // 是否音视频
    if (_props.isMedia) {
      return RouteSettings(
        name: BasePageKeys.simpleVideo,
        arguments: SimpleVideoProps(
          url: _props.fileUrl,
        ),
      );
    }
    // 是否文档
    if (_props.isDocument) {
      String _url = _props.fileUrl;
      if (_props.fileUrl.startsWith('http://')) {
        _url = '$_ow365HttpPrefix$_url';
      } else {
        _url = '$_ow365HttpsPrefix$_url';
      }
      return RouteSettings(
        name: BasePageKeys.simpleWebView,
        arguments: SimpleWebViewProps(
          title: _props.title,
          url: _url,
        ),
      );
    }

    // 无文件类型，使用WebView打开
    return RouteSettings(
      name: BasePageKeys.simpleWebView,
      arguments: SimpleWebViewProps(
        title: _props.title,
        url: _props.fileUrl,
      ),
    );
  }
}
