part of 'floating_port.dart';

/// 主页模式切换按钮
class HomeFloatingPortBackground extends StatefulWidget {
  /// 构造
  const HomeFloatingPortBackground({
    Key? key,
    this.delayedDuration = const Duration(seconds: 2),
    required this.offsetNotifier,
    required this.animation,
    required this.animationController,
  }) : super(key: key);

  ///
  final Duration delayedDuration;

  ///
  final FloatingPortNotifier offsetNotifier;

  ///
  final Animation<double> animation;

  ///
  final AnimationController animationController;

  @override
  _HomeFloatingPortBackgroundState createState() =>
      _HomeFloatingPortBackgroundState();
}

class _HomeFloatingPortBackgroundState extends State<HomeFloatingPortBackground>
    with SingleTickerProviderStateMixin {
  final _userController = Get.find<UserController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.offsetNotifier,
      builder: (context, value, child) {
        final _offset = widget.offsetNotifier.value;
        final size = MediaQuery.of(context).size;
        final _modeImage = _userController.isMerchantMode
            ? 'assets/images/home/shopping_mode.png'
            : 'assets/images/home/business_mode.png';
        final _modeText =
            _userController.isMerchantMode ? '正在进入购物模式' : '正在进入经营模式';
        return AnimatedBuilder(
          animation: widget.animation,
          builder: (context, child) => ClipOval(
            clipper: HomeFloatingPortClipper(
              percentage: widget.animation.value,
              offset: _offset + const Offset(45, 23),
            ),
            child: Container(
              width: size.width,
              height: size.height,
              color: Color.lerp(const Color(0xe6ffffff), Colors.white,
                  widget.animation.value),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DSImage.asset(
                    _modeImage,
                    width: 250,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 35),
                  DSText(
                    data: '掌创无限 精彩人生',
                    style: CustomTheme.title1
                        .copyWith(fontSize: 30, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  DSText(
                    data: _modeText,
                    style: CustomTheme.title2
                        .copyWith(color: const Color(0xffabb1b8)),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

///
class HomeFloatingPortClipper extends CustomClipper<Rect> {
  /// 百分比, 0-> 1,1 => 全部显示
  final double percentage;

  /// 初始点
  final Offset offset;

  /// 构造
  const HomeFloatingPortClipper(
      {this.percentage = 0, this.offset = Offset.zero});

  @override
  Rect getClip(Size size) {
    // 计算触摸初始点到边缘四个角的最大距离,也就是我们剪裁圆的半径
    double maxValue = maxLength(size, offset) * percentage;
    return Rect.fromLTRB(-maxValue + offset.dx, -maxValue + offset.dy,
        maxValue + offset.dx, maxValue + offset.dy);
  }

  @override
  bool shouldReclip(HomeFloatingPortClipper oldClipper) {
    return percentage != oldClipper.percentage || offset != oldClipper.offset;
  }

  ///     |
  ///   1 |  2
  /// ---------
  ///   3 |  4
  ///     |
  /// 计算矩形内点到边缘的最大距离,这里我们把矩形分成四块,
  /// 点在那一块,最大的距离就是这个点到对角矩形最远那个点的距离
  double maxLength(Size size, Offset offset) {
    double centerX = size.width / 2;
    double centerY = size.height / 2;
    if (offset.dx < centerX && offset.dy < centerY) {
      /// 1
      return _getEdge(size.width - offset.dx, size.height - offset.dy);
    } else if (offset.dx > centerX && offset.dy < centerY) {
      /// 2
      return _getEdge(offset.dx, size.height - offset.dy);
    } else if (offset.dx < centerX && offset.dy > centerY) {
      /// 3
      return _getEdge(size.width - offset.dx, offset.dy);
    } else {
      /// 4
      return _getEdge(offset.dx, offset.dy);
    }
  }

  double _getEdge(double width, double height) {
    return sqrt(pow(width, 2) + pow(height, 2));
  }
}
