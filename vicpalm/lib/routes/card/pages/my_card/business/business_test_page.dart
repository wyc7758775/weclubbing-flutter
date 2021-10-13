import 'package:flutter/material.dart';

/// create by 韦斌 on 2021/9/30 16:18
/// 说明: 试验性界面
class BusinessTestPage extends StatefulWidget {
  /// 构造函数
  const BusinessTestPage({
    this.appBar,
    Key? key,
  }) : super(key: key);

  ///
  final Widget? appBar;

  @override
  _BusinessTestPageState createState() => _BusinessTestPageState();
}

class _BusinessTestPageState extends State<BusinessTestPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.green,
      child: ClipPath(
        clipper: Clipper(),
        child: Container(
          color: Colors.orange.withOpacity(0.9),
          height: 263,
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
    path.lineTo(0, size.height - 50);
    var firstControlPoint = Offset(size.width / 2, size.height);
    var firstEndPoint = Offset(size.width, size.height - 100);

    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );
    path.lineTo(size.width, size.height - 50);
    path.lineTo(size.width, 0);
    path.close();
    return path;

    // //波浪曲线路径
    // path.lineTo(0, 0); //第1个点
    // path.lineTo(0, size.height - 40.0); //第2个点
    // var firstControlPoint = Offset(size.width / 4, size.height); //第一段曲线控制点
    // var firstEndPoint = Offset(size.width / 2.25, size.height - 30); //第一段曲线结束点
    // path.quadraticBezierTo(
    //   //形成曲线
    //   firstControlPoint.dx,
    //   firstControlPoint.dy,
    //   firstEndPoint.dx,
    //   firstEndPoint.dy,
    // );
    //
    // var secondControlPoint =
    //     Offset(size.width / 4 * 3, size.height - 90); //第二段曲线控制点
    // var secondEndPoint = Offset(size.width, size.height - 40); //第二段曲线结束点
    // path.quadraticBezierTo(
    //     //形成曲线
    //     secondControlPoint.dx,
    //     secondControlPoint.dy,
    //     secondEndPoint.dx,
    //     secondEndPoint.dy);
    //
    // path.lineTo(size.width, size.height - 40);
    // path.lineTo(size.width, 0);
    //
    // return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
