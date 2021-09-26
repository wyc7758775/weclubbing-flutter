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
  static String resizeImage(String url, {
    // 图片缩放模式
    OssResizeImageMode mode = OssResizeImageMode.lfit,
    int width = 100,
    int height = 100,
    int long = 100,
    int small = 100,
    int limit = 1,
    Color color = Colors.white,
    bool force = false,
  }) {
    if (url == '' ||
        !(url.startsWith('http://') ||
            url.startsWith('https://'))) {
      return url;
    }
    assert(width >= 1 && width <= 4096);
    assert(height >= 1 && height <= 4096);
    assert(long >= 1 && long <= 4096);
    assert(small >= 1 && small <= 4096);
    assert(limit == 0 || limit == 1);
    final uriHelper = UriHelper(url);
    if (!force && uriHelper.queryParameters['x-oss-process'] != null) {
      return url;
    }
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process': 'image/resize',
    });
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process':
      '${uriHelper.queryParameters['x-oss-process']},m_${enumStringValue(
          mode)},w_$width,h_$height,l_$long,s_$small,limit_$limit,color_${color
          .red.toRadixString(16)}${color.green.toRadixString(16)}${color.blue
          .toRadixString(16)}',
    });
    return uriHelper.toString();
  }

  static String snapshotVideo(String url, {
    // 指定截图时间，[0,视频时长]单位：ms
    int t = 1000,
    // 指定截图宽度，如果指定为0，则自动计算，[0,视频宽度]单位：像素（px）
    int w = 0,
    // 指定截图高度，如果指定为0，则自动计算；如果w和h都为0，则输出为原视频宽高，[0,视频高度]单位：像素（px）
    int h = 0,
    // 指定截图模式，不指定则为默认模式，根据时间精确截图。如果指定为fast，则截取该时间点之前的最近的一个关键帧，枚举值：fast
    String? m = 'fast',
    // 指定输出图片的格式，指定输出图片的格式，枚举值：jpg、png
    String f = 'png',
    // 指定是否根据视频信息自动旋转图片。如果指定为auto，则在截图生成之后根据视频信息进行自动旋转，枚举值：auto
    String? ar = 'auto',
    bool force = false,
  }) {
    assert(t >= 0);
    assert(w >= 0);
    assert(h >= 0);
    assert(m == null || m == '' || m == 'fast');
    assert(f == 'jpg' || f == 'png');
    assert(ar == null || ar == '' || ar == 'auto');
    if (url == '' ||
        !(url.startsWith('http://') ||
            url.startsWith('https://'))) {
      return url;
    }
    final uriHelper = UriHelper(url);
    if (!force && uriHelper.queryParameters['x-oss-process'] != null) {
      return url;
    }
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process': 'video/snapshot',
    });
    uriHelper.updateQuery(<String, dynamic>{
      'x-oss-process':
      '${uriHelper
          .queryParameters['x-oss-process']},t_$t,w_$w,h_$h,m_$m,f_$f,ar_$ar',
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
      '${uriHelper.queryParameters['x-oss-process']},m_${(m ??
          OssResizeImageMode.lfit).toString().replaceFirst(
          'OssResizeImageMode.', '')}',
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
      '${uriHelper.queryParameters['x-oss-process']},color_${v.red
          .toRadixString(16)}${v.green.toRadixString(16)}${v.blue.toRadixString(
          16)}',
    });
    return uriHelper.toString();
  }
}
