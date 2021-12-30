part of '../password_input_decoration.dart';

/// 分散边框
class DSPasswordInputBoxLooseDecoration extends DSPasswordInputDecoration
    with DSPasswordInputCursorPainterMixin
    implements DSPasswordInputSupportSpace {
  /// 构造
  const DSPasswordInputBoxLooseDecoration({
    TextStyle? textStyle,
    DSPasswordInputMask? mask,
    String? errorText,
    TextStyle? errorTextStyle,
    String? hintText,
    TextStyle? hintTextStyle,
    required DSPasswordInputColorBuilder colorBuilder,
    required DSPasswordInputColorBuilder backgroundColorBuilder,
    this.strokeWidth = 1.0,
    this.radius = const Radius.circular(8.0),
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
  DSPasswordInputBoxLooseDecoration.fixedColor({
    TextStyle? textStyle,
    DSPasswordInputMask? mask,
    String? errorText,
    TextStyle? errorTextStyle,
    String? hintText,
    TextStyle? hintTextStyle,
    Color color = Colors.black,
    Color backgroundColor = Colors.white,
    this.strokeWidth = 1.0,
    this.radius = const Radius.circular(8.0),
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

  /// 边框宽度
  final double strokeWidth;

  /// 边框圆角
  final Radius radius;

  /// 边框间距
  final double space;

  /// 边框间距集合，以实现自定义某两个相邻边框间隔
  final List<double>? spaces;

  /// 装饰类型
  @override
  DSPasswordInputDecorationType get decorationType =>
      DSPasswordInputDecorationType.boxLoose;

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
    return DSPasswordInputBoxLooseDecoration(
      textStyle: textStyle ?? this.textStyle,
      mask: mask ?? this.mask,
      errorText: errorText ?? this.errorText,
      errorTextStyle: errorTextStyle ?? this.errorTextStyle,
      hintText: hintText ?? this.hintText,
      hintTextStyle: hintTextStyle ?? this.hintTextStyle,
      colorBuilder: colorBuilder ?? this.colorBuilder,
      backgroundColorBuilder:
          backgroundColorBuilder ?? this.backgroundColorBuilder,
      strokeWidth: strokeWidth,
      radius: radius,
      space: space,
      spaces: spaces,
    );
  }

  /// 通知更改
  @override
  void notifyChange(String value) {
    colorBuilder.notifyChange(value);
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

    final Paint borderPaint = Paint()
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    final double gapTotalLength =
        spaces?.reduce((a, b) => a + b) ?? (length - 1) * space;

    final List<double> actualGapSpaces =
        spaces ?? List.filled(length - 1, space);

    final double singleWidth =
        (size.width - strokeWidth * 2 * length - gapTotalLength) / length;

    var startX = strokeWidth / 2;
    var startY = mainHeight - strokeWidth / 2;

    final Paint insidePaint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    for (int i = 0; i < length; i++) {
      if (errorText != null && errorText!.isNotEmpty) {
        borderPaint.color =
            errorTextStyle?.color ?? colorBuilder.indexProperty(i);
      } else {
        borderPaint.color = colorBuilder.indexProperty(i);
      }
      final RRect rRect = RRect.fromRectAndRadius(
          Rect.fromLTRB(
            startX,
            strokeWidth / 2,
            startX + singleWidth + strokeWidth,
            startY,
          ),
          radius);
      canvas.drawRRect(rRect, borderPaint);
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTRB(
                startX + strokeWidth / 2,
                strokeWidth,
                startX + singleWidth + strokeWidth / 2,
                startY - strokeWidth / 2,
              ),
              getInnerRadius(radius, strokeWidth)),
          insidePaint..color = backgroundColorBuilder.indexProperty(i));
      startX += singleWidth +
          strokeWidth * 2 +
          (i == length - 1 ? 0 : actualGapSpaces[i]);
    }

    var index = 0;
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
          actualGapSpaces.take(index).sumList() +
          strokeWidth * index * 2 +
          strokeWidth;
      textPainter.paint(canvas, Offset(startX, startY));
      index++;
    }

    if (cursor != null && cursor.enabled && index < length) {
      drawCursor(
        canvas,
        size,
        Rect.fromLTWH(
          singleWidth * index +
              actualGapSpaces.take(index).sumList() +
              strokeWidth * (index * 2 + 1),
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
            actualGapSpaces.take(index).sumList() +
            strokeWidth * index * 2 +
            strokeWidth;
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
          other is DSPasswordInputBoxLooseDecoration &&
          runtimeType == other.runtimeType &&
          radius == other.radius &&
          strokeWidth == other.strokeWidth &&
          space == other.space &&
          spaces == other.spaces &&
          colorBuilder == other.colorBuilder &&
          backgroundColorBuilder == other.backgroundColorBuilder;

  @override
  int get hashCode =>
      super.hashCode ^
      radius.hashCode ^
      strokeWidth.hashCode ^
      space.hashCode ^
      spaces.hashCode ^
      colorBuilder.hashCode ^
      backgroundColorBuilder.hashCode;

  @override
  String toString() {
    return 'DSPasswordInputBoxLooseDecoration{radius: $radius, strokeWidth: $strokeWidth, gapSpace: $space, gapSpaces: $spaces, colorBuilder: $colorBuilder, backgroundColorBuilder: $backgroundColorBuilder}';
  }
}
