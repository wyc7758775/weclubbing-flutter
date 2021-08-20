import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/8/16 16:42
/// 说明: 收益提现
class IncomePage extends StatefulWidget {
  /// 构造函数
  const IncomePage({Key? key}) : super(key: key);

  @override
  _IncomePageState createState() => _IncomePageState();
}

class _IncomePageState extends State<IncomePage> {
  final _promoteController = Get.find<PromoteController>();

  /// 金额显示区
  Widget amountDisplayAreaView() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 12,
      ),
      child: Column(
        children: [
          Container(
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  DSColors.color_5ABDFF,
                  DSColors.main_color_blue,
                ],
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const DSText(
                        data: "可提现推广收益(元)",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      Row(
                        children: const [
                          Icon(
                            Icons.help_outline,
                            color: Colors.white,
                            size: 15,
                          ),
                          DSText(
                            data: "金额问题",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  height: 1,
                  color: Colors.white,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: DSText(
                          data: "0.00",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 160 / 4,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      DSButtonTheme(
                        data: DSButtonThemeData(
                          buttonLargeSizeHeight: 32,
                          buttonPrimaryTypeBackgroundColor: Colors.white,
                          buttonPrimaryTypeColor: Colors.blue,
                          buttonLargeSizePaddingHorizontal: 29,
                        ),
                        child: DSButton(
                          type: DSButtonType.primary,
                          size: DSButtonSize.large,
                          text: "结算提现",
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 29,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    // color: Colors.red,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.withAlpha(50),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: const DSText(
                            data: "未审核金额",
                            style: TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(
                            top: 10,
                            left: 10,
                            right: 10,
                          ),
                          child: DSText(
                            data: "0.00",
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Color(0xFF2E6DFF),
                              fontSize: 18,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.grey,
                ),
                Expanded(
                  child: SizedBox(
                    // color: Colors.orange,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.withAlpha(50),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: const DSText(
                            data: "待收入",
                            style: TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(
                            top: 10,
                            left: 10,
                            right: 10,
                          ),
                          child: DSText(
                            data: "0.00",
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 18,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 35,
            margin: const EdgeInsets.only(
              top: 16,
            ),
            padding: const EdgeInsets.only(
              right: 16,
            ),
            decoration: BoxDecoration(
              color: DSColors.color_F8,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ClipPath(
                  clipper: Tailoring(),
                  child: Container(
                    height: 35,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(5),
                        bottomLeft: Radius.circular(5),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFFFFCF58),
                          Color(0xFFFFE194),
                        ],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const DSText(
                      data: "我的银行卡",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const Flexible(
                  child: DSText(
                    data: "12",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 条目-item
  Widget itemView({
    IconData? icon = Icons.help_outline,
    String? labelLeft = "标签",
    Widget? labelRight,
    bool isShowBorder = true,
    Function()? onPress,
  }) {
    return Container(
      color: DSColors.white,
      child: DSTouchable(
        onPress: onPress,
        child: Container(
          height: 45,
          margin: const EdgeInsets.symmetric(
            horizontal: 12,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: isShowBorder
                  ? BorderSide(
                      // width: 1,
                      color: DSColors.color_E5,
                    )
                  : BorderSide.none,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      icon,
                      color: const Color(0xFF2E6DFF),
                      size: 20,
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Flexible(
                      child: DSText(
                        data: labelLeft,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                        ),
                        // color: Colors.red,
                        alignment: Alignment.centerRight,
                        child: labelRight ?? Container(),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_outlined,
                      color: DSColors.black9,
                      size: 15,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 条目显示区
  Widget itemDisplayAreaView() {
    return Column(
      children: [
        itemView(labelLeft: "提现记录"),
        itemView(labelLeft: "奖励金"),
        itemView(labelLeft: "实名认证"),
        itemView(
            labelLeft: "资质认证",
            isShowBorder: false,
            onPress: () {
              Get.toNamed<dynamic>(
                UserPageKeys.certificationPage,
              );
            }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(
          color: Colors.black, //修改颜色
        ),
        title: DSText(
          data: "收益提现",
          style: TextStyle(
            color: DSColors.black,
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            amountDisplayAreaView(),
            const SizedBox(
              height: 12,
            ),
            itemDisplayAreaView(),
          ],
        ),
      ),
    );
  }
}

/// 剪裁类
class Tailoring extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width - 10, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
