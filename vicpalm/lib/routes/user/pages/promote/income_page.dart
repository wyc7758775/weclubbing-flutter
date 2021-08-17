import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/8/16 16:42
/// 说明: 收益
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
        horizontal: 16,
      ),
      child: Column(
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: Colors.lightBlue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const DSText(
                        data: "可提现推广收益(元)",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      Row(
                        children: const [
                          Icon(
                            Icons.help_outline,
                            color: Colors.white,
                            size: 20,
                          ),
                          DSText(
                            data: "金额问题",
                            style: TextStyle(
                              color: Colors.white,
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
                            fontSize: 180 / 4,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      DSButtonTheme(
                        data: DSButtonThemeData(
                          buttonLargeSizeHeight: 40,
                          buttonPrimaryTypeBackgroundColor: Colors.white,
                          buttonPrimaryTypeColor: Colors.blue,
                          buttonLargeSizePaddingHorizontal: 180 / 3,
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
              top: 20,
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
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.withAlpha(50),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: const DSText(
                            data: "未审核金额",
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
                              color: Colors.lightBlue,
                              fontSize: 20,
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
                  child: Container(
                    // color: Colors.orange,
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.withAlpha(50),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: DSText(
                            data: "待收入",
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 10,
                            left: 10,
                            right: 10,
                          ),
                          child: DSText(
                            data: "0.00",
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 20,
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
            height: 40,
            margin: EdgeInsets.only(top: 20),
            padding: EdgeInsets.symmetric(
              horizontal: 16,
            ),
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: DSText(
                    data: "企业银行卡",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
                Flexible(
                  child: DSText(
                    data: "12",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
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
    return DSTouchable(
      onPress: onPress,
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: isShowBorder
                ? BorderSide(
                    // width: 1,
                    color: Colors.grey.withAlpha(100),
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
                    color: Colors.grey,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Flexible(
                    child: DSText(
                      data: labelLeft,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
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
                  const Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: Colors.grey,
                    size: 20,
                  ),
                ],
              ),
            ),
          ],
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
      backgroundColor: const Color.fromARGB(255, 246, 246, 246),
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
              height: 20,
            ),
            itemDisplayAreaView(),
          ],
        ),
      ),
    );
  }
}
