import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商品tag：商品类型和商品玩法
class TagTypeGoods extends StatelessWidget {
  /// 商品类型 typeCode
  final String? typeCode;

  /// 是否是物流到店商品 addressType
  final String? addressType;

  /// 商品玩法类别 尼玛还是typeCode的命名，只是和上面的那个返回接口层级不同
  /// discount 分享打折 reward 分享佣金 inreward 名片商城 original 原价 universalRebate 全民赚佣 inneraddrebate 多玩法活动
  final String? goodsPay;

  /// 是否退货
  final int? returnAble;

  /// 初始化
  const TagTypeGoods(
      {Key? key,
      this.goodsPay,
      this.addressType,
      this.typeCode,
      this.returnAble})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildGoodsTypeStyles(),
        const SizedBox(
          width: 4,
        ),
        _buildGoodsPayStyles(),
        _buildReturnAble()
      ],
    );
  }

  /// 商品类型
  Widget _buildGoodsTypeStyles() {
    Color fontColor = const Color(0xffE0EFFF);
    Color bgColor = const Color.fromARGB(25, 255, 111, 0);
    String title = '';

    if (typeCode == null) {
      return const SizedBox.shrink();
    }

    switch (typeCode) {
      case 'virtual':
        fontColor = const Color(0xffFFB74D);
        title = '虚拟商品';
        bgColor = const Color.fromARGB(25, 255, 111, 0);
        break;
      case 'deposit':
        fontColor = const Color(0xffFFB74D);
        title = '定金商品';
        bgColor = const Color.fromARGB(25, 255, 51, 0);
        break;
      case 'logistics':
        if (addressType == 'merchant') {
          fontColor = const Color(0xff2E6DFF);
          title = '到店商品';
          bgColor = const Color(0x112E6DFF);
        } else {
          fontColor = const Color(0xffFFB74D);
          title = '物流商品';
          bgColor = const Color.fromARGB(25, 255, 255, 111);
        }
        break;
      case 'service':
        fontColor = const Color(0xff2E6DFF);
        title = '到店商品';
        bgColor = const Color(0x112E6DFF);
        break;
      default:
    }
    if (title == '') return const SizedBox();
    return DSBadge(
      content: title,
      textStyle: TextStyle(color: fontColor),
      color: bgColor,
    );
  }

  /// 商品玩法
  Widget _buildGoodsPayStyles() {
    if (goodsPay == null) {
      return const SizedBox.shrink();
    }
    final Map<String, String> titleName = {
      'discount': '分享打折',
      'universalRebate': '全民赚佣',
      'inreward': '名片商城',
      'original': '原价商品'
    };
    Color fontColor = const Color.fromARGB(255, 117, 117, 117);
    Color bgColor = const Color.fromARGB(255, 247, 247, 247);

    if (goodsPay != 'original') {
      fontColor = const Color(0xffFF6F00);
      bgColor = const Color(0xffFFF8F2);
    }

    return DSBadge(
      content: titleName[goodsPay] ?? '',
      textStyle: TextStyle(color: fontColor),
      color: bgColor,
    );
  }

  /// 是否可以退款
  Widget _buildReturnAble() {
    if (returnAble == null) {
      return const SizedBox.shrink();
    }

    final String title = returnAble == 1 ? '支持售后' : '不支持售后';
    final Color fontColor =
        returnAble == 1 ? const Color(0xFF37424D) : const Color(0xFFA0A0A0);
    const Color bgColor = Color(0xFFF6F6F6);

    return Column(
      children: [
        const SizedBox(
          width: 4,
        ),
        DSBadge(
          content: title,
          textStyle: TextStyle(color: fontColor),
          color: bgColor,
        )
      ],
    );
  }
}
