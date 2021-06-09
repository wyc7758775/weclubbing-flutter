part of 'widget.dart';

/// 文本提示的Widget
class DSOverlayText extends StatefulWidget {
  ///
  final String text;

  ///
  final EdgeInsetsGeometry? contentPadding;

  ///
  final Color? contentColor;

  ///
  final BorderRadiusGeometry? borderRadius;

  ///
  final TextStyle? textStyle;

  ///
  const DSOverlayText({
    Key? key,
    required this.text,
    this.contentPadding,
    this.contentColor,
    this.borderRadius,
    this.textStyle,
  }) : super(key: key);

  @override
  _DSOverlayTextState createState() => _DSOverlayTextState();
}

///
class _DSOverlayTextState extends State<DSOverlayText> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Container(
          constraints:
              constraints.copyWith(maxWidth: constraints.biggest.width * 0.6),
          padding: widget.contentPadding,
          decoration: BoxDecoration(
            color: widget.contentColor,
            borderRadius: widget.borderRadius,
          ),
          child: Text(
            widget.text,
            style: widget.textStyle,
            textAlign: TextAlign.center,
          ),
        );
      },
    );
  }
}
