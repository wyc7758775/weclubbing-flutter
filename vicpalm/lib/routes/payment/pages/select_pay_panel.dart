import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/10/18 14:32
/// 说明: 选择支付面板
class SelectPayPanel extends StatefulWidget {
  /// 构造函数
  SelectPayPanel({
    this.cancel,
    Key? key,
  }) : super(key: key);

  /// 关闭弹窗
  DSOverlayFutureFunc? cancel;

  @override
  _SelectPayPanelState createState() => _SelectPayPanelState();
}

class _SelectPayPanelState extends State<SelectPayPanel> {
  /// 控制器
  final _payController = Get.put(PayController());

  @override
  void initState() {
    super.initState();
    // _payController.getTradingChannels();
  }

  /// 银行卡列表item
  Widget bankItem({
    /// 方式下标
    required int typeIndex,

    /// 数组下标
    required int arrayIndex,
    String? leftIcon,
    String? text,
    IconData rightIcon = Icons.add,
    Widget? rightIconView,
  }) {
    final isShow = _payController.currentIndex == typeIndex &&
        (_payController.methodList[typeIndex]["index"] as int) == arrayIndex;

    return InkWell(
      onTap: () async {
        if (typeIndex == 1 && arrayIndex == -1) {
          Get.toNamed<dynamic>(UserPageKeys.editBankCard);
        } else {
          _payController.handleSwitchIndex(
            typeIndex: typeIndex,
            arrayIndex: arrayIndex,
          );
        }
        // if (index != -1) {
        //   _payController.currentIndex = index;
        // } else {
        //   Get.toNamed<dynamic>(UserPageKeys.inviteCardPage);
        // }
        if (widget.cancel != null) {
          await widget.cancel!();
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        // color: Colors.red,
        padding: EdgeInsets.symmetric(vertical: DSCommonStyles.spacingXs),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  if (leftIcon != null)
                    DSImage.asset(
                      leftIcon,
                      width: 20,
                    ),
                  SizedBox(
                    width: DSCommonStyles.spacingXs,
                  ),
                  Flexible(
                    child: Text(
                      text ?? "--",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            rightIconView ??
                Icon(
                  isShow
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked_outlined,
                  color: isShow ? Colors.blue : Colors.grey,
                ),
          ],
        ),
      ),
    );
  }

  /// 处理第三方支付显示
  List<Widget> handleThirdView() {
    final viewList = <Widget>[];

    final isShowThirdView = _payController.methodList[0]["isShow"] as bool;

    /// 判断是否显示第三方支付
    if (!isShowThirdView) {
      return viewList;
    }

    if (_payController.methodList[0] != null) {
      final dataList =
          _payController.methodList[0]["dataList"] as List<Map<String, String>>;
      for (int i = 0; i < dataList.length; i++) {
        viewList.add(bankItem(
          typeIndex: 0,
          arrayIndex: i,
          leftIcon: dataList[i]["icon"],
          text: dataList[i]["value"],
        ));
      }
    }

    return viewList;
  }

  /// 处理银行卡显示
  // List<Widget> handleBankcardList() {
  //   final viewList = <Widget>[];
  //   _payController.bankcardList.asMap().keys.map((index) {
  //     final item = _payController.bankcardList[index];
  //
  //     /// 银行卡后四位
  //     var bankCard = "";
  //
  //     if ((item.bankCard ?? "").length > 4) {
  //       bankCard = "(${item.bankCard!.substring(item.bankCard!.length - 4)})";
  //     }
  //
  //     viewList.add(bankItem(
  //       index: index + 1,
  //       leftIcon: "assets/images/wallet/bankCard/icon/default.png",
  //       text: "${item.bank ?? ""}$bankCard",
  //       rightIcon: Icons.radio_button_unchecked_outlined,
  //     ));
  //   }).toList();
  //
  //   viewList.add(bankItem(
  //     index: -1,
  //     leftIcon: "assets/images/wallet/addCards.png",
  //     text: "添加银行卡",
  //     rightIconView: const Icon(
  //       Icons.add,
  //       color: Colors.blue,
  //     ),
  //   ));
  //
  //   return viewList;
  // }

  /// 银行卡头部
  Widget bankcardTitleView() {
    return SizedBox(
      height: 45,
      child: Row(
        children: [
          DSImage.asset(
            "assets/images/wallet/cardPay.png",
            width: 20,
          ),
          SizedBox(
            width: DSCommonStyles.spacingXs,
          ),
          const Text("银行卡支付"),
        ],
      ),
    );
  }

  /// 处理银行卡显示--新版
  Widget handleBankcardLists() {
    final viewList = <Widget>[];

    final isShowBankcardView = _payController.methodList[1]["isShow"] as bool;

    /// 判断是否显示第三方支付
    if (!isShowBankcardView) {
      return Column(
        children: viewList,
      );
    }

    if (_payController.methodList[1] != null) {
      final dataList = _payController.methodList[1]["dataList"]
          as List<Map<String, dynamic>>;
      for (int i = 0; i < dataList.length; i++) {
        viewList.add(bankItem(
          typeIndex: 1,
          arrayIndex: i,
          leftIcon: (dataList[i]["icon"] ?? "").toString(),
          text: (dataList[i]["value"] ?? "").toString(),
        ));
      }
    }

    viewList.add(bankItem(
      typeIndex: 1,
      arrayIndex: -1,
      leftIcon: "assets/images/wallet/addCards.png",
      text: "添加银行卡",
      rightIconView: const Icon(
        Icons.add,
        color: Colors.blue,
      ),
    ));

    return Column(
      children: [
        bankcardTitleView(),
        Container(
          padding: EdgeInsets.only(
            left: DSCommonStyles.spcingLg,
          ),
          child: Column(
            children: viewList,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: DSColors.white,
        padding: EdgeInsets.only(
          left: DSCommonStyles.spacingSm,
          right: DSCommonStyles.spacingSm,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            Container(
              height: 45,
              alignment: Alignment.center,
              child: const Text("请选择支付方式"),
            ),
            Obx(() {
              return _payController.currentIndex == -1
                  ? const Text("暂无可用支付方式")
                  : Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Column(
                              children: handleThirdView(),
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 1,
                              color: DSColors.color_E5,
                            ),
                            handleBankcardLists(),
                          ],
                        ),
                      ),
                    );
            }),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
