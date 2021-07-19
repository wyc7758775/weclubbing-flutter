part of 'text.dart';

/// 文本主题数据
@immutable
class DSTextThemeData with Diagnosticable {
  /// 构造
  const DSTextThemeData(
      {this.largeTitle,
      this.title1,
      this.title2,
      this.title3,
      this.title4,
      this.title5,
      this.headline,
      this.body,
      this.callout,
      this.subheadline,
      this.footnote,
      this.caption1,
      this.caption2,
      this.largeNumberRed,
      this.largeNumberBlue});

  /// 亮色
  const DSTextThemeData.light({
    this.largeTitle = const TextStyle(
      debugLabel: 'largeTitle',
      fontSize: 18,
      fontWeight: ui.FontWeight.w600,
      color: Colors.black,
    ),
    this.title1 = const TextStyle(
      debugLabel: 'title1',
      fontSize: 18,
      fontWeight: ui.FontWeight.w500,
      color: Colors.black,
    ),
    this.title2 = const TextStyle(
      debugLabel: 'title2',
      fontSize: 15,
      fontWeight: ui.FontWeight.w600,
      color: Colors.black,
    ),
    this.title3 = const TextStyle(
      debugLabel: 'title3',
      fontSize: 15,
      fontWeight: ui.FontWeight.w500,
      color: Colors.black,
    ),
    this.title4 = const TextStyle(
      debugLabel: 'title4',
      fontSize: 14,
      fontWeight: ui.FontWeight.w600,
      color: Colors.black,
    ),
    this.title5 = const TextStyle(
      debugLabel: 'title5',
      fontSize: 14,
      fontWeight: ui.FontWeight.w500,
      color: Colors.black,
    ),
    this.headline = const TextStyle(
      debugLabel: 'headline',
      fontSize: 13,
      fontWeight: ui.FontWeight.w600,
      color: Colors.black,
    ),
    this.body = const TextStyle(
      debugLabel: 'body',
      fontSize: 13,
      fontWeight: ui.FontWeight.w500,
      color: Colors.black,
    ),
    this.callout = const TextStyle(
      debugLabel: 'callout',
      fontSize: 12,
      fontWeight: ui.FontWeight.w600,
      color: Colors.black,
    ),
    this.subheadline = const TextStyle(
      debugLabel: 'subheadline',
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: Colors.black,
    ),
    this.footnote = const TextStyle(
      debugLabel: 'footnote',
      fontSize: 11,
      fontWeight: ui.FontWeight.w600,
      color: Colors.black,
    ),
    this.caption1 = const TextStyle(
      debugLabel: 'caption1',
      fontSize: 11,
      fontWeight: ui.FontWeight.w500,
      color: Colors.black,
    ),
    this.caption2 = const TextStyle(
      debugLabel: 'caption2',
      fontSize: 10,
      fontWeight: ui.FontWeight.w500,
      color: Colors.black,
    ),
    this.largeNumberRed = const TextStyle(
      debugLabel: 'largeNumberRed',
      fontSize: 30,
      height: 42 / 30,
      fontWeight: ui.FontWeight.w700,
      color: Color(0xffFF6300),
    ),
    this.largeNumberBlue = const TextStyle(
      debugLabel: 'largeNumberBlue',
      fontSize: 30,
      height: 42 / 30,
      fontWeight: ui.FontWeight.w700,
      color: Color(0xff2E6DFF),
    ),
  });

  /// 暗色
  const DSTextThemeData.dark(
      {this.largeTitle = const TextStyle(
        debugLabel: 'largeTitle',
        fontSize: 18,
        fontWeight: ui.FontWeight.w600,
        color: Colors.black,
      ),
      this.title1 = const TextStyle(
        debugLabel: 'title1',
        fontSize: 18,
        fontWeight: ui.FontWeight.w500,
        color: Colors.black,
      ),
      this.title2 = const TextStyle(
        debugLabel: 'title2',
        fontSize: 15,
        fontWeight: ui.FontWeight.w600,
        color: Colors.black,
      ),
      this.title3 = const TextStyle(
        debugLabel: 'title3',
        fontSize: 15,
        fontWeight: ui.FontWeight.w500,
        color: Colors.black,
      ),
      this.title4 = const TextStyle(
        debugLabel: 'title4',
        fontSize: 14,
        fontWeight: ui.FontWeight.w600,
        color: Colors.black,
      ),
      this.title5 = const TextStyle(
        debugLabel: 'title5',
        fontSize: 14,
        fontWeight: ui.FontWeight.w500,
        color: Colors.black,
      ),
      this.headline = const TextStyle(
        debugLabel: 'headline',
        fontSize: 13,
        fontWeight: ui.FontWeight.w600,
        color: Colors.black,
      ),
      this.body = const TextStyle(
        debugLabel: 'body',
        fontSize: 13,
        fontWeight: ui.FontWeight.w500,
        color: Colors.black,
      ),
      this.callout = const TextStyle(
        debugLabel: 'callout',
        fontSize: 12,
        fontWeight: ui.FontWeight.w600,
        color: Colors.black,
      ),
      this.subheadline = const TextStyle(
        debugLabel: 'subheadline',
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
      this.footnote = const TextStyle(
        debugLabel: 'footnote',
        fontSize: 11,
        fontWeight: ui.FontWeight.w600,
        color: Colors.black,
      ),
      this.caption1 = const TextStyle(
        debugLabel: 'caption1',
        fontSize: 11,
        fontWeight: ui.FontWeight.w500,
        color: Colors.black,
      ),
      this.caption2 = const TextStyle(
        debugLabel: 'caption2',
        fontSize: 10,
        fontWeight: ui.FontWeight.w500,
        color: Colors.black,
      ),
      this.largeNumberRed = const TextStyle(
        debugLabel: 'largeNumberRed',
        fontSize: 30,
        height: 42 / 30,
        fontWeight: ui.FontWeight.w700,
        color: Color(0xffFF6300),
      ),
      this.largeNumberBlue = const TextStyle(
        debugLabel: 'largeNumberBlue',
        fontSize: 30,
        height: 42 / 30,
        fontWeight: ui.FontWeight.w700,
        color: Color(0xff2E6DFF),
      )});

  /// Large Title 超大标题 Bold 18pt 24H 600
  final TextStyle? largeTitle;

  /// Title1 标题一 Medium 18pt 24H 500
  final TextStyle? title1;

  /// Title2 标题二 Bold 15pt 24H 600
  final TextStyle? title2;

  /// Title3 标题三 Medium 15pt 24H 500
  final TextStyle? title3;

  /// Title4 标题四 Bold 14pt 24H 600
  final TextStyle? title4;

  /// Title5 标题五 Medium 14pt 24H 500
  final TextStyle? title5;

  /// Headline Bold 13pt 22H 600
  final TextStyle? headline;

  /// Body Medium 13pt 22H 500
  final TextStyle? body;

  /// Callout Bold 12pt 20H 600
  final TextStyle? callout;

  /// Subheadline Medium 12pt 20H 500
  final TextStyle? subheadline;

  /// Footnote Bold 11pt 17H 600
  final TextStyle? footnote;

  /// Caption1 Medium 11pt 17H 500
  final TextStyle? caption1;

  /// Caption2 Medium 10pt 15H 500
  final TextStyle? caption2;

  /// largeNumberRed large 30pt 42H 700 red
  final TextStyle? largeNumberRed;

  /// largeNumberBlue large 30pt 42H 700 blue
  final TextStyle? largeNumberBlue;

  /// 拷贝
  DSTextThemeData copyWith({
    TextStyle? largeTitle,
    TextStyle? title1,
    TextStyle? title2,
    TextStyle? title3,
    TextStyle? title4,
    TextStyle? title5,
    TextStyle? headline,
    TextStyle? body,
    TextStyle? callout,
    TextStyle? subheadline,
    TextStyle? footnote,
    TextStyle? caption1,
    TextStyle? caption2,
    TextStyle? largeNumberRed,
    TextStyle? largeNumberBlue,
  }) {
    return DSTextThemeData(
        largeTitle: largeTitle ?? this.largeTitle,
        title1: title1 ?? this.title1,
        title2: title2 ?? this.title2,
        title3: title3 ?? this.title3,
        title4: title4 ?? this.title4,
        title5: title5 ?? this.title5,
        headline: headline ?? this.headline,
        body: body ?? this.body,
        callout: callout ?? this.callout,
        subheadline: subheadline ?? this.subheadline,
        footnote: footnote ?? this.footnote,
        caption1: caption1 ?? this.caption1,
        caption2: caption2 ?? this.caption2,
        largeNumberRed: largeNumberRed ?? this.largeNumberRed,
        largeNumberBlue: largeNumberBlue ?? this.largeNumberBlue);
  }

  /// 合并
  DSTextThemeData merge(DSTextThemeData? other) {
    return copyWith(
        largeTitle: other?.largeTitle,
        title1: other?.title1,
        title2: other?.title2,
        title3: other?.title3,
        title4: other?.title4,
        title5: other?.title5,
        headline: other?.headline,
        body: other?.body,
        callout: other?.callout,
        subheadline: other?.subheadline,
        footnote: other?.footnote,
        caption1: other?.caption1,
        caption2: other?.caption2,
        largeNumberRed: other?.largeNumberRed,
        largeNumberBlue: other?.largeNumberBlue);
  }

  /// 应用
  DSTextThemeData apply({
    String? fontFamily,
    double fontSizeFactor = 1.0,
    double fontSizeDelta = 0.0,
    Color? color,
    TextDecoration? decoration,
    Color? decorationColor,
    TextDecorationStyle? decorationStyle,
  }) {
    return DSTextThemeData(
        largeTitle: largeTitle?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        title1: title1?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        title2: title2?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        title3: title3?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        title4: title4?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        title5: title5?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        headline: headline?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        body: body?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        callout: callout?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        subheadline: subheadline?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        footnote: footnote?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        caption1: caption1?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        caption2: caption2?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        largeNumberRed: largeNumberRed?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ),
        largeNumberBlue: largeNumberBlue?.apply(
          color: color,
          decoration: decoration,
          decorationColor: decorationColor,
          decorationStyle: decorationStyle,
          fontFamily: fontFamily,
          fontSizeFactor: fontSizeFactor,
          fontSizeDelta: fontSizeDelta,
        ));
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSTextThemeData lerp(
      DSTextThemeData? a, DSTextThemeData? b, double t) {
    return DSTextThemeData(
      largeTitle: TextStyle.lerp(a?.largeTitle, b?.largeTitle, t),
      title1: TextStyle.lerp(a?.title1, b?.title1, t),
      title2: TextStyle.lerp(a?.title2, b?.title2, t),
      title3: TextStyle.lerp(a?.title3, b?.title3, t),
      title4: TextStyle.lerp(a?.title4, b?.title4, t),
      title5: TextStyle.lerp(a?.title5, b?.title5, t),
      headline: TextStyle.lerp(a?.headline, b?.headline, t),
      body: TextStyle.lerp(a?.body, b?.body, t),
      callout: TextStyle.lerp(a?.callout, b?.callout, t),
      subheadline: TextStyle.lerp(a?.subheadline, b?.subheadline, t),
      footnote: TextStyle.lerp(a?.footnote, b?.footnote, t),
      caption1: TextStyle.lerp(a?.caption1, b?.caption1, t),
      caption2: TextStyle.lerp(a?.caption2, b?.caption2, t),
      largeNumberRed: TextStyle.lerp(a?.largeNumberRed, b?.largeNumberRed, t),
      largeNumberBlue:
          TextStyle.lerp(a?.largeNumberBlue, b?.largeNumberBlue, t),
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
    return other is DSTextThemeData &&
        largeTitle == other.largeTitle &&
        title1 == other.title1 &&
        title2 == other.title2 &&
        title3 == other.title3 &&
        title4 == other.title4 &&
        title5 == other.title5 &&
        headline == other.headline &&
        body == other.body &&
        callout == other.callout &&
        subheadline == other.subheadline &&
        footnote == other.footnote &&
        caption1 == other.caption1 &&
        caption2 == other.caption2 &&
        largeNumberRed == other.largeNumberRed &&
        largeNumberBlue == other.largeNumberBlue;
  }

  @override
  int get hashCode {
    return hashValues(
        largeTitle,
        title1,
        title2,
        title3,
        title4,
        title5,
        headline,
        body,
        callout,
        subheadline,
        footnote,
        caption1,
        caption2,
        largeNumberRed,
        largeNumberBlue);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    const DSTextThemeData defaultTheme = DSTextThemeData.light();
    properties.add(DiagnosticsProperty<TextStyle>('largeTitle', largeTitle,
        defaultValue: defaultTheme.largeTitle));
    properties.add(DiagnosticsProperty<TextStyle>('title1', title1,
        defaultValue: defaultTheme.title1));
    properties.add(DiagnosticsProperty<TextStyle>('title2', title2,
        defaultValue: defaultTheme.title2));
    properties.add(DiagnosticsProperty<TextStyle>('title3', title3,
        defaultValue: defaultTheme.title3));
    properties.add(DiagnosticsProperty<TextStyle>('title4', title4,
        defaultValue: defaultTheme.title4));
    properties.add(DiagnosticsProperty<TextStyle>('title5', title5,
        defaultValue: defaultTheme.title5));
    properties.add(DiagnosticsProperty<TextStyle>('headline', headline,
        defaultValue: defaultTheme.headline));
    properties.add(DiagnosticsProperty<TextStyle>('body', body,
        defaultValue: defaultTheme.body));
    properties.add(DiagnosticsProperty<TextStyle>('callout', callout,
        defaultValue: defaultTheme.callout));
    properties.add(DiagnosticsProperty<TextStyle>('subheadline', subheadline,
        defaultValue: defaultTheme.subheadline));
    properties.add(DiagnosticsProperty<TextStyle>('footnote', footnote,
        defaultValue: defaultTheme.footnote));
    properties.add(DiagnosticsProperty<TextStyle>('caption1', caption1,
        defaultValue: defaultTheme.caption1));
    properties.add(DiagnosticsProperty<TextStyle>('caption2', caption2,
        defaultValue: defaultTheme.caption2));
    properties.add(DiagnosticsProperty<TextStyle>(
        'largeNumberRed', largeNumberRed,
        defaultValue: defaultTheme.largeNumberRed));
    properties.add(DiagnosticsProperty<TextStyle>(
        'largeNumberBlue', largeNumberBlue,
        defaultValue: defaultTheme.largeNumberBlue));
  }
}

/// 文本主题
class DSTextTheme extends InheritedTheme {
  /// 构造
  const DSTextTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 合并构建
  static Widget merge({
    Key? key,
    DSTextThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        final _data = DSTextTheme.of(context).merge(data);
        return DSTextTheme(key: key, data: _data, child: child);
      },
    );
  }

  /// 主题
  final DSTextThemeData data;

  /// 上下文搜索
  static DSTextThemeData of(BuildContext context) {
    final DSTextTheme? textTheme =
        context.dependOnInheritedWidgetOfExactType<DSTextTheme>();
    return textTheme?.data ?? DSTheme.of(context).textThemeData;
  }

  @override
  bool updateShouldNotify(DSTextTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSTextTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
