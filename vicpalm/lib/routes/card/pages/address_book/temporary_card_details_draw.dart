import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';

/// create by 韦斌 on 2021/9/30 16:18
/// 说明: 试验性界面
class TemporaryCardDetailsDraw extends StatefulWidget {
  /// 构造函数
  const TemporaryCardDetailsDraw({
    this.appBar,
    Key? key,
  }) : super(key: key);

  ///
  final Widget? appBar;

  @override
  _TemporaryCardDetailsDrawState createState() =>
      _TemporaryCardDetailsDrawState();
}

class _TemporaryCardDetailsDrawState extends State<TemporaryCardDetailsDraw> {
  @override
  Widget build(BuildContext context) {
    final height = kToolbarHeight + MediaQuery.of(context).padding.top;
    return Container(
      color: Colors.transparent,
      height: height * 2,
      child: ClipPath(
        clipper: Clipper(),
        child: Container(
          color: DSColors.primaryColor,
          height: height * 2,
          child: widget.appBar,
        ),
      ),
    );
  }
}

///
class Clipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, 0);
    path.lineTo(0, size.height / 2);
    path.lineTo(20, size.height / 2);
    var firstControlPoint = Offset(size.width / 2, size.height);
    var firstEndPoint = Offset(size.width - 20, size.height / 2);

    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );
    path.lineTo(size.width, size.height / 2);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
