part of '../password_input_decoration.dart';

///
class DSPasswordInputCirclePinDecoration extends DSPasswordInputDecoration
    with DSPasswordInputCursorPainterMixin
    implements DSPasswordInputSupportSpace {
  /// 构造
  const DSPasswordInputCirclePinDecoration({
    TextStyle? textStyle,
    DSPasswordInputMask? mask,
    String? errorText,
    TextStyle? errorTextStyle,
    String? hintText,
    TextStyle? hintTextStyle,
    required DSPasswordInputColorBuilder colorBuilder,
    required DSPasswordInputColorBuilder backgroundColorBuilder,
    this.strokeWidth = 1,
    this.space = 16,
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
  DSPasswordInputCirclePinDecoration.fixedColor({
    TextStyle? textStyle,
    DSPasswordInputMask? mask,
    String? errorText,
    TextStyle? errorTextStyle,
    String? hintText,
    TextStyle? hintTextStyle,
    Color color = Colors.black,
    Color backgroundColor = Colors.white,
    this.strokeWidth = 1.0,
    this.space = 16,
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

  /// 边框间距
  final double space;

  /// 边框间距集合，以实现自定义某两个相邻边框间隔
  final List<double>? spaces;

  /// 装饰类型
  @override
  DSPasswordInputDecorationType get decorationType =>
      DSPasswordInputDecorationType.circle;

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
    return DSPasswordInputCirclePinDecoration(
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
      space: space,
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

    final Paint borderPaint = Paint()
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    final Paint insidePaint;
    insidePaint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final double gapTotalLength = spaces?.sumList() ?? (length - 1) * space;

    final double singleWidth =
        (size.width - strokeWidth - gapTotalLength) / length;

    double radius; // include strokeWidth
    List<double> actualGapSpaces;
    if (singleWidth / 2 < mainHeight / 2 - strokeWidth / 2) {
      radius = singleWidth / 2;
      actualGapSpaces =
          spaces == null ? List.filled(length - 1, space) : spaces!;
    } else {
      radius = mainHeight / 2 - strokeWidth / 2;
      actualGapSpaces = List.filled(length - 1,
          (size.width - strokeWidth - radius * 2 * length) / (length - 1));
    }

    double startX = strokeWidth / 2;
    double startY = mainHeight / 2;

    final List<double> centerPoints = List.filled(length, 0.0);

    for (int i = 0; i < length; i++) {
      if (errorText != null && errorText!.isNotEmpty) {
        borderPaint.color =
            errorTextStyle?.color ?? colorBuilder.indexProperty(i);
      } else {
        borderPaint.color = colorBuilder.indexProperty(i);
      }
      centerPoints[i] = startX + radius;
      canvas.drawCircle(
        Offset(centerPoints[i], startY),
        radius,
        borderPaint,
      );
      canvas.drawCircle(
        Offset(startX + radius, startY),
        radius - strokeWidth / 2,
        insidePaint..color = backgroundColorBuilder.indexProperty(i),
      );
      startX += radius * 2 + (i == length - 1 ? 0 : actualGapSpaces[i]);
    }

    var index = 0;
    startY = 0.0;

    final bool obscureOn = mask?.showMaskText == true;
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
      textPainter.paint(
          canvas,
          Offset(
            centerPoints[index] - textPainter.width / 2,
            startY,
          ));
      index++;
    }

    if (cursor != null && cursor.enabled && index < length) {
      drawCursor(
        canvas,
        size,
        Rect.fromLTWH(
          radius * index * 2 + actualGapSpaces.take(index).sumList(),
          0,
          radius * 2,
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
        textPainter.paint(canvas,
            Offset(centerPoints[index] - textPainter.width / 2, startY));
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
          other is DSPasswordInputCirclePinDecoration &&
          runtimeType == other.runtimeType &&
          strokeWidth == other.strokeWidth &&
          space == other.space &&
          spaces == other.spaces &&
          colorBuilder == other.colorBuilder &&
          backgroundColorBuilder == other.backgroundColorBuilder;

  @override
  int get hashCode =>
      super.hashCode ^
      strokeWidth.hashCode ^
      space.hashCode ^
      spaces.hashCode ^
      colorBuilder.hashCode ^
      backgroundColorBuilder.hashCode;

  @override
  String toString() {
    return 'CirclePinDecoration{strokeWidth: $strokeWidth, gapSpace: $space, gapSpaces: $spaces, colorBuilder: $colorBuilder, backgroundColorBuilder: $backgroundColorBuilder}';
  }
}
