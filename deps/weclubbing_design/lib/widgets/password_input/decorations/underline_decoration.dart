part of '../password_input_decoration.dart';

/// The object determine the underline color etc.
class DSPasswordInputUnderlineDecoration extends DSPasswordInputDecoration
    with DSPasswordInputCursorPainterMixin
    implements DSPasswordInputSupportSpace, DSPasswordInputCursorPainter {
  ///
  const DSPasswordInputUnderlineDecoration({
    TextStyle? textStyle,
    DSPasswordInputMask? mask,
    String? errorText,
    TextStyle? errorTextStyle,
    String? hintText,
    TextStyle? hintTextStyle,
    required DSPasswordInputColorBuilder colorBuilder,
    required DSPasswordInputColorBuilder backgroundColorBuilder,
    this.lineHeight = 2.0,
    this.lineStrokeCap,
    this.space = 16.0,
    this.spaces,
  }) : super(
          textStyle: textStyle,
          mask: mask,
          errorText: errorText,
          errorTextStyle: errorTextStyle,
          hintText: hintText,
          hintTextStyle: hintTextStyle,
          colorBuilder: colorBuilder,
          backgroundColorBuilder: backgroundColorBuilder,
        );

  /// 构造
  DSPasswordInputUnderlineDecoration.fixedColor({
    TextStyle? textStyle,
    DSPasswordInputMask? mask,
    String? errorText,
    TextStyle? errorTextStyle,
    String? hintText,
    TextStyle? hintTextStyle,
    Color color = Colors.black,
    Color backgroundColor = Colors.white,
    this.lineHeight = 2.0,
    this.lineStrokeCap,
    this.space = 16.0,
    this.spaces,
  }) : super(
          textStyle: textStyle,
          mask: mask,
          errorText: errorText,
          errorTextStyle: errorTextStyle,
          hintText: hintText,
          hintTextStyle: hintTextStyle,
          colorBuilder: DSPasswordInputFixedColorBuilder(color),
          backgroundColorBuilder:
              DSPasswordInputFixedColorBuilder(backgroundColor),
        );

  /// 线高度
  final double lineHeight;

  /// 线类型
  final StrokeCap? lineStrokeCap;

  /// 线间距
  final double space;

  /// 线间距集合，以实现自定义某两个相邻线间隔
  final List<double>? spaces;

  /// 装饰类型
  @override
  DSPasswordInputDecorationType get decorationType =>
      DSPasswordInputDecorationType.underline;

  /// 拷贝
  @override
  DSPasswordInputDecoration copyWith({
    TextStyle? textStyle,
    DSPasswordInputMask? mask,
    String? errorText,
    TextStyle? errorTextStyle,
    String? hintText,
    TextStyle? hintTextStyle,
    DSPasswordInputColorBuilder? colorBuilder,
    DSPasswordInputColorBuilder? backgroundColorBuilder,
  }) {
    return DSPasswordInputUnderlineDecoration(
      textStyle: textStyle ?? this.textStyle,
      mask: mask ?? this.mask,
      errorText: errorText ?? this.errorText,
      errorTextStyle: errorTextStyle ?? this.errorTextStyle,
      hintText: hintText ?? this.hintText,
      hintTextStyle: hintTextStyle ?? this.hintTextStyle,
      colorBuilder: colorBuilder ?? this.colorBuilder,
      backgroundColorBuilder: this.backgroundColorBuilder,
      space: space,
      lineHeight: lineHeight,
      lineStrokeCap: lineStrokeCap,
      spaces: spaces,
    );
  }

  /// 通知更改
  @override
  void notifyChange(String? value) {
    colorBuilder.notifyChange(value!);
    backgroundColorBuilder.notifyChange(value);
  }

  /// 画图
  @override
  void draw(
    Canvas canvas,
    Size size,
    String text,
    int length,
    DSPasswordInputCursor? cursor,
  ) {
    double mainHeight;
    if (errorText != null && errorText!.isNotEmpty) {
      mainHeight = size.height - (errorTextStyle?.fontSize ?? 0 + 8.0);
    } else {
      mainHeight = size.height;
    }

    final Paint underlinePaint = Paint()
      ..strokeWidth = lineHeight
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    if (lineStrokeCap != null) {
      underlinePaint.strokeCap = lineStrokeCap!;
    }

    final Paint insidePaint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    var startX = 0.0;
    var startY = mainHeight - lineHeight;

    final double gapTotalLength =
        spaces?.reduce((a, b) => a + b) ?? (length - 1) * space;

    final List<double> actualGapSpaces =
        spaces ?? List.filled(length - 1, space);

    final double singleWidth = (size.width - gapTotalLength) / length;

    for (int i = 0; i < length; i++) {
      if (errorText != null && errorText!.isNotEmpty) {
        underlinePaint.color =
            errorTextStyle?.color ?? colorBuilder.indexProperty(i);
      } else {
        underlinePaint.color = colorBuilder.indexProperty(i);
      }
      canvas.drawLine(Offset(startX, startY),
          Offset(startX + singleWidth, startY), underlinePaint);
      canvas.drawRect(
          Rect.fromLTWH(startX, 0, singleWidth, startY - lineHeight / 2),
          insidePaint..color = backgroundColorBuilder.indexProperty(i));
      startX += singleWidth + (i == length - 1 ? 0 : actualGapSpaces[i]);
    }

    var index = 0;
    startX = 0.0;
    startY = 0.0;

    final bool obscureOn = mask != null && mask!.showMaskText;
    TextPainter textPainter;

    for (var rune in text.runes) {
      String code;
      if (obscureOn) {
        code = mask!.maskText;
      } else {
        code = String.fromCharCode(rune);
      }
      textPainter = TextPainter(
        text: TextSpan(
          style: textStyle,
          text: code,
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      if (startY == 0.0) {
        startY = mainHeight / 2 - textPainter.height / 2;
      }
      startX = singleWidth * index +
          singleWidth / 2 -
          textPainter.width / 2 +
          actualGapSpaces.take(index).sumList();
      textPainter.paint(canvas, Offset(startX, startY));
      index++;
    }

    if (cursor != null && cursor.enabled && index < length) {
      drawCursor(
        canvas,
        size,
        Rect.fromLTWH(
          singleWidth * index + actualGapSpaces.take(index).sumList(),
          0,
          singleWidth,
          size.height,
        ),
        cursor,
      );
    } else if (hintText != null) {
      hintText!.substring(index).runes.forEach((rune) {
        final String code = String.fromCharCode(rune);
        textPainter = TextPainter(
          text: TextSpan(
            style: hintTextStyle,
            text: code,
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
        );

        textPainter.layout();

        startY = mainHeight / 2 - textPainter.height / 2;
        startX = singleWidth * index +
            singleWidth / 2 -
            textPainter.width / 2 +
            actualGapSpaces.take(index).sumList();
        textPainter.paint(canvas, Offset(startX, startY));
        index++;
      });
    }
  }

  @override
  double get getSpace => space;

  @override
  List<double>? get getSpaces => spaces;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      super == other &&
          other is DSPasswordInputUnderlineDecoration &&
          runtimeType == other.runtimeType &&
          space == other.space &&
          spaces == other.spaces &&
          colorBuilder == other.colorBuilder &&
          lineHeight == other.lineHeight &&
          lineStrokeCap == other.lineStrokeCap &&
          backgroundColorBuilder == other.backgroundColorBuilder;

  @override
  int get hashCode =>
      super.hashCode ^
      space.hashCode ^
      spaces.hashCode ^
      colorBuilder.hashCode ^
      lineHeight.hashCode ^
      lineStrokeCap.hashCode ^
      backgroundColorBuilder.hashCode;

  @override
  String toString() {
    return 'UnderlineDecoration{gapSpace: $space, gapSpaces: $spaces, colorBuilder: $colorBuilder, lineHeight: $lineHeight, lineStrokeCap: $lineStrokeCap, backgroundColorBuilder: $backgroundColorBuilder}';
  }
}
