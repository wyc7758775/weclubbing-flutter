part of '../password_input_decoration.dart';

/// 紧密边框
class DSPasswordInputBoxTightDecoration extends DSPasswordInputDecoration
    with DSPasswordInputCursorPainterMixin {
  /// 构造
  const DSPasswordInputBoxTightDecoration({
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
  DSPasswordInputBoxTightDecoration.fixedColor({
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

  /// 装饰类型
  @override
  DSPasswordInputDecorationType get decorationType =>
      DSPasswordInputDecorationType.boxTight;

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
    return DSPasswordInputBoxTightDecoration(
      textStyle: textStyle ?? this.textStyle,
      mask: mask ?? this.mask,
      errorText: errorText ?? this.errorText,
      errorTextStyle: errorTextStyle ?? this.errorTextStyle,
      hintText: hintText ?? this.hintText,
      hintTextStyle: hintTextStyle ?? this.hintTextStyle,
      colorBuilder: colorBuilder ?? this.colorBuilder,
      backgroundColorBuilder: this.backgroundColorBuilder,
      strokeWidth: strokeWidth,
      radius: radius,
    );
  }

  /// 通知变更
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
      ..color = colorBuilder.indexProperty(0)
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    final Paint insidePaint = Paint()
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final Rect rect = Rect.fromLTRB(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth / 2,
      mainHeight - strokeWidth / 2,
    );

    canvas.drawRRect(RRect.fromRectAndRadius(rect, radius), borderPaint);

    final double singleWidth =
        (size.width - strokeWidth * (length + 1)) / length;

    for (int i = 0; i < length; i++) {
      final corners = _getCorner(i, length);
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(
            singleWidth * i + strokeWidth * (i + 1),
            strokeWidth,
            singleWidth,
            mainHeight - strokeWidth * 2,
          ),
          topLeft: corners[0],
          topRight: corners[1],
          bottomRight: corners[2],
          bottomLeft: corners[3],
        ),
        insidePaint..color = backgroundColorBuilder.indexProperty(i),
      );
      if (i == 0) continue;
      final double offsetX = singleWidth +
          strokeWidth * i +
          strokeWidth / 2 +
          singleWidth * (i - 1);
      canvas.drawLine(Offset(offsetX, strokeWidth),
          Offset(offsetX, mainHeight - strokeWidth), borderPaint);
    }

    var index = 0;
    var startY = 0.0;
    var startX = 0.0;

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
      startX = strokeWidth * (index + 1) +
          singleWidth * index +
          singleWidth / 2 -
          textPainter.width / 2;
      textPainter.paint(canvas, Offset(startX, startY));
      index++;
    }

    if (cursor != null && cursor.enabled && index < length) {
      drawCursor(
        canvas,
        size,
        Rect.fromLTWH(
          singleWidth * index + strokeWidth * index,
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
        startX = strokeWidth * (index + 1) +
            singleWidth * index +
            singleWidth / 2 -
            textPainter.width / 2;
        textPainter.paint(canvas, Offset(startX, startY));
        index++;
      });
    }
  }

  List<Radius> _getCorner(int index, int length) {
    if (index == 0) {
      final innerRadius = getInnerRadius(radius, strokeWidth);
      return [innerRadius, Radius.zero, Radius.zero, innerRadius];
    } else if (index == length - 1) {
      final innerRadius = getInnerRadius(radius, strokeWidth);
      return [Radius.zero, innerRadius, innerRadius, Radius.zero];
    } else {
      return List.filled(4, Radius.zero);
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      super == other &&
          other is DSPasswordInputBoxTightDecoration &&
          runtimeType == other.runtimeType &&
          strokeWidth == other.strokeWidth &&
          radius == other.radius &&
          colorBuilder == other.colorBuilder &&
          backgroundColorBuilder == other.backgroundColorBuilder;

  @override
  int get hashCode =>
      super.hashCode ^
      strokeWidth.hashCode ^
      radius.hashCode ^
      colorBuilder.hashCode ^
      backgroundColorBuilder.hashCode;

  @override
  String toString() {
    return 'DSPasswordInputBoxTightDecoration{strokeWidth: $strokeWidth, radius: $radius, colorBuilder: $colorBuilder, backgroundColorBuilder: $backgroundColorBuilder}';
  }
}
