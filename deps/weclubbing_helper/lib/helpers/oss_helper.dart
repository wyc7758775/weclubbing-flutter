part of '../weclubbing_helper.dart';

/// oss 工具类
class OssHelper {
  /// 单例
  static OssHelper? _instance;

  /// 单例
  factory OssHelper() {
    _instance ??= OssHelper._();
    return _instance!;
  }

  /// 构造
  OssHelper._();

  /// 图片缩放
  static String resizeImage(
    String url, {
    OssResizeImageMode mode = OssResizeImageMode.lfit,
    int width = 100,
    int height = 100,
    int long = 100,
    int small = 100,
    int limit = 1,
    Color color = Colors.white,
  }) {
    if (url == '' ||
        !url.startsWith('http://') ||
        !url.startsWith('https://')) {
      return url;
    }
    assert(width >= 1 && width <= 4096);
    assert(height >= 1 && height <= 4096);
    assert(long >= 1 && long <= 4096);
    assert(small >= 1 && small <= 4096);
    assert(limit == 0 || limit == 1);
    final uriHelper = UriHelper(url);
    if (uriHelper.queryParameters['x-oss-process'] == null) {
      uriHelper.updateQuery(<String, dynamic>{
        'x-oss-process': 'image/resize',
      });
    }
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process':
          '${uriHelper.queryParameters['x-oss-process']},m_${enumStringValue(mode)},w_$width,h_$height,l_$long,s_$small,limit_$limit,color_${color.red.toRadixString(16)}${color.green.toRadixString(16)}${color.blue.toRadixString(16)}',
    });
    return uriHelper.toString();
  }
}

/// 图片缩放模式
enum OssResizeImageMode {
  /// （默认值）：等比缩放，缩放图限制为指定w与h的矩形内的最大图片
  lfit,

  /// 等比缩放，缩放图为延伸出指定w与h的矩形框外的最小图片
  mfit,

  /// 将原图等比缩放为延伸出指定w与h的矩形框外的最小图片，之后将超出的部分进行居中裁剪
  fill,

  /// 将原图缩放为指定w与h的矩形内的最大图片，之后使用指定颜色居中填充空白部分
  pad,

  /// 固定宽高，强制缩放
  fixed,
}

/// 扩展 阿里云 Oss 类
extension OssHelperExtension on String {
  /// 图片缩放-头
  /// 必须
  String get resize {
    final uriHelper = UriHelper(this);
    if (uriHelper.queryParameters['x-oss-process'] == null) {
      uriHelper.updateQuery(<String, dynamic>{
        'x-oss-process': 'image/resize',
      });
    }
    return uriHelper.toString();
  }

  /// 图片缩放-指定缩放的模式
  /// lfit（默认值）：等比缩放，缩放图限制为指定w与h的矩形内的最大图片。
  /// mfit：等比缩放，缩放图为延伸出指定w与h的矩形框外的最小图片。
  /// fill：将原图等比缩放为延伸出指定w与h的矩形框外的最小图片，之后将超出的部分进行居中裁剪。
  /// pad：将原图缩放为指定w与h的矩形内的最大图片，之后使用指定颜色居中填充空白部分。
  /// fixed：固定宽高，强制缩放。
  String mode(OssResizeImageMode? m) {
    final uriHelper = UriHelper(resize);
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process':
          '${uriHelper.queryParameters['x-oss-process']},m_${(m ?? OssResizeImageMode.lfit).toString().replaceFirst('OssResizeImageMode.', '')}',
    });
    return uriHelper.toString();
  }

  /// 图片缩放-指定目标缩放图的宽度
  /// [1,4096]
  String width(int v) {
    assert(v >= 1 && v <= 4096);
    final uriHelper = UriHelper(resize);
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process': '${uriHelper.queryParameters['x-oss-process']},w_$v'
    });
    return uriHelper.toString();
  }

  /// 图片缩放-指定目标缩放图的高度
  /// [1,4096]
  String height(int v) {
    assert(v >= 1 && v <= 4096);
    final uriHelper = UriHelper(resize);
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process': '${uriHelper.queryParameters['x-oss-process']},h_$v',
    });
    return uriHelper.toString();
  }

  /// 图片缩放-指定目标缩放图的最长边
  /// 长边是指原尺寸与目标尺寸的比值大的那条边
  /// 短边是指原尺寸与目标尺寸的比值小的那条边
  /// 例如原图为400 px*200 px，缩放为800 px*100 px
  /// 因为（400/800）<（200/100），所以200那条是长边，400那条是短边。
  /// [1,4096]
  String long(int v) {
    assert(v >= 1 && v <= 4096);
    final uriHelper = UriHelper(resize);
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process': '${uriHelper.queryParameters['x-oss-process']},l_$v',
    });
    return uriHelper.toString();
  }

  /// 图片缩放-指定目标缩放图的最短边
  /// [1,4096]
  String small(int v) {
    assert(v >= 1 && v <= 4096);
    final uriHelper = UriHelper(resize);
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process': '${uriHelper.queryParameters['x-oss-process']},s_$v',
    });
    return uriHelper.toString();
  }

  /// 图片缩放-指定当目标缩放图大于原图时是否进行缩放
  /// 0、1
  /// 1（默认值）：表示不按指定参数进行缩放，直接返回原图
  /// 0：按指定参数进行缩放
  String limit(int v) {
    assert(v == 0 || v == 1);
    final uriHelper = UriHelper(resize);
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process': '${uriHelper.queryParameters['x-oss-process']},limit_$v',
    });
    return uriHelper.toString();
  }

  /// 图片缩放-当缩放模式选择为pad（缩放填充）时，可以设置填充的颜色
  /// RGB颜色值，例如：000000 表示黑色，FFFFFF 表示白色
  /// 默认值：FFFFFF（白色）
  String color(Color v) {
    final uriHelper = UriHelper(resize);
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process':
          '${uriHelper.queryParameters['x-oss-process']},color_${v.red.toRadixString(16)}${v.green.toRadixString(16)}${v.blue.toRadixString(16)}',
    });
    return uriHelper.toString();
  }
}
