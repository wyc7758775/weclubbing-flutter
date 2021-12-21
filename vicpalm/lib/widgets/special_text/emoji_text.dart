import 'dart:ui' as ui show PlaceholderAlignment;

import 'package:extended_text_library/extended_text_library.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// emoji/image text
class EmojiText extends SpecialText {
  /// 标记
  static const String flag = '[';

  /// 构造
  EmojiText({
    required TextStyle textStyle,
    this.textHeight = 0,
    this.start = 0,
  }) : super(EmojiText.flag, ']', textStyle);

  /// 文字高度
  final double textHeight;

  /// 开始位置
  final int start;

  @override
  InlineSpan finishText() {
    final String _value = toString();
    if (EmojiUtil().emojiMap.containsValue(_value) && !kIsWeb) {
      late String _key;
      EmojiUtil().emojiMap.forEach((key, value) {
        if (value == _value) {
          _key = key;
        }
      });
      final _fontSize = textStyle!.fontSize!;
      return CustomImageSpan(
        AssetImage(
          EmojiUtil().emojiFilePathMap[_key]!,
        ),
        actualText: _value,
        width: textHeight,
        height: textHeight,
        imageWidth: _fontSize,
        imageHeight: _fontSize,
        start: start,
        fit: BoxFit.fill,
      );
    }
    return TextSpan(text: _value, style: textStyle);
  }
}

///
class CustomImageSpan extends ExtendedWidgetSpan {
  ///
  CustomImageSpan(
    ImageProvider image, {
    Key? key,
    required double width,
    required double height,
    required double imageWidth,
    required double imageHeight,
    int start = 0,
    ui.PlaceholderAlignment alignment = ui.PlaceholderAlignment.middle,
    String? actualText,
    TextBaseline? baseline,
    BoxFit fit = BoxFit.scaleDown,
    ImageLoadingBuilder? loadingBuilder,
    ImageFrameBuilder? frameBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    Color? color,
    BlendMode? colorBlendMode,
    AlignmentGeometry imageAlignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    FilterQuality filterQuality = FilterQuality.low,
    GestureTapCallback? onTap,
    HitTestBehavior behavior = HitTestBehavior.deferToChild,
  }) : super(
          child: Container(
            alignment: Alignment.center,
            width: width,
            height: height,
            child: GestureDetector(
              onTap: onTap,
              behavior: behavior,
              child: Image(
                key: key,
                image: image,
                width: imageWidth,
                height: imageHeight,
                fit: fit,
                loadingBuilder: loadingBuilder,
                frameBuilder: frameBuilder,
                semanticLabel: semanticLabel,
                excludeFromSemantics: excludeFromSemantics,
                color: color,
                colorBlendMode: colorBlendMode,
                alignment: imageAlignment,
                repeat: repeat,
                centerSlice: centerSlice,
                matchTextDirection: matchTextDirection,
                gaplessPlayback: gaplessPlayback,
                filterQuality: filterQuality,
              ),
            ),
          ),
          baseline: baseline,
          alignment: alignment,
          start: start,
          deleteAll: true,
          actualText: actualText,
        );
}

///
class EmojiUtil {
  static EmojiUtil? _singleton;

  /// 单例
  factory EmojiUtil() {
    _singleton ??= EmojiUtil._();
    return _singleton!;
  }

  EmojiUtil._() {
    for (final i in _emojiMap.keys) {
      _emojiFilePathMap[i] = '$_emojiFilePath/$i.png';
    }
  }

  final String _emojiFilePath = 'assets/images/emoji';

  ///
  Map<String, String> get emojiFilePathMap => _emojiFilePathMap;
  final Map<String, String> _emojiFilePathMap = <String, String>{};

  ///
  Map<String, String> get emojiMap => _emojiMap;
  final Map<String, String> _emojiMap = <String, String>{
    'weixiao': '[微笑]',
    'piezui': '[撇嘴]',
    'se': '[色]',
    'fadai': '[发呆]',
    'deyi': '[得意]',
    'liulei': '[流泪]',
    'haixiu': '[害羞]',
    'bizui': '[闭嘴]',
    'shui': '[睡]',
    'daku': '[大哭]',
    'ganga': '[尴尬]',
    'fanu': '[发怒]',
    'tiaopi': '[调皮]',
    'ciya': '[呲牙]',
    'jingya': '[惊讶]',
    'nanguo': '[难过]',
    'jiong': '[囧]',
    'zhuakuang': '[抓狂]',
    'tu': '[吐]',
    'touxiao': '[偷笑]',
    'baiyan': '[白眼]',
    'aoman': '[傲慢]',
    'kun': '[困]',
    'jingkong': '[惊恐]',
    'hanxiao': '[憨笑]',
    'zhouma': '[咒骂]',
    'yiwen': '[疑问]',
    'xu': '[嘘]',
    'yun': '[晕]',
    'shuai': '[衰]',
    'zaijian': '[再见]',
    'cahan': '[擦汗]',
    'koubi': '[抠鼻]',
    'guzhang': '[鼓掌]',
    'huaixiao': '[坏笑]',
    'youhengheng': '[右哼哼]',
    'weiqu': '[委屈]',
    'kuaikule': '[快哭了]',
    'yinxian': '[阴险]',
    'qinqin': '[亲亲]',
    'kelian': '[可怜]',
    'xiaolian': '[笑脸]',
    'lianhong': '[脸红]',
    'potiweixiao': '[破涕为笑]',
    'shiwang': '[失望]',
    'wuyu': '[无语]',
    'jianxiao': '[奸笑]',
    'zhoumei': '[皱眉]',
    'han': '[汗]',
    'tiana': '[天啊]',
    'emm': '[Emm]',
    'fanbaiyan': '[翻白眼]',
    'tanqi': '[叹气]',
    'kuse': '[苦涩]',
  };
}
