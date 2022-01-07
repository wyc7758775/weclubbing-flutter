import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 这位兄弟的类型 addressType
class AddressTypeKeys {
  ///
  static String merchant = 'merchant';

  ///
  static String user = 'user';
}

/// 兄弟，你猜猜看这个是啥 typeCode
class TypeCodeKeys {
  ///
  static String virtual = 'virtual ';

  ///
  static String deposit = 'deposit ';

  ///
  static String logistics = 'logistics';

  ///
  static String service = 'service ';
}

/// discount 分享打折 reward 分享佣金 inreward 名片商城 original 原价 universalRebate 全民赚佣 inneraddrebate 多玩法活动
class GoodsPayKeys {
  ///
  static String discount = 'discount';

  ///
  static String reward = 'reward';

  ///
  static String inreward = 'inreward';

  ///
  static String original = 'original';

  ///
  static String universalRebate = 'universalRebate';

  ///
  static String inneraddrebate = 'inneraddrebate';
}

/// 商品tag：商品类型和商品玩法
class TagTypeGoods extends StatelessWidget {
  /// 商品类型 typeCode
  final String? typeCode;

  /// 是否是物流到店商品 addressType
  final String? addressType;

  /// 商品玩法类别 尼玛还是typeCode的命名，只是和上面的那个返回接口层级不同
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
        SizedBox(
          width: context.wbSize.s4,
        ),
        _buildGoodsPayStyles(),
        _buildReturnAble()
      ],
    );
  }

  /// 商品类型
  Widget _buildGoodsTypeStyles() {
    if (typeCode == null) {
      return const SizedBox.shrink();
    }

    var tempBadgeData = {
      TypeCodeKeys.virtual: <String, dynamic>{
        'fontColor': const Color(0xffFFB74D),
        'title': '虚拟商品',
        'bgColor': const Color.fromARGB(25, 255, 111, 0)
      },
      TypeCodeKeys.deposit: <String, dynamic>{
        'fontColor': const Color(0xffFFB74D),
        'title': '定金商品',
        'bgColor': const Color.fromARGB(25, 255, 51, 0)
      },
      TypeCodeKeys.logistics: <String, dynamic>{
        'fontColor': const Color(0xffFFB74D),
        'title': '物流商品',
        'bgColor': const Color.fromARGB(25, 255, 255, 111)
      },
      TypeCodeKeys.service: <String, dynamic>{
        'fontColor': const Color(0xff2E6DFF),
        'title': '到店商品',
        'bgColor': const Color(0x112E6DFF)
      },
    };

    /// 特殊类型：物流到店
    if (addressType == AddressTypeKeys.merchant) {
      tempBadgeData[TypeCodeKeys.logistics] = <String, dynamic>{
        'fontColor': const Color(0xff2E6DFF),
        'title': '物流商品',
        'bgColor': const Color(0x112E6DFF)
      };
    }

    Color fontColor = const Color(0xffE0EFFF);
    if (tempBadgeData[typeCode]?['fontColor'] != null) {
      fontColor = tempBadgeData[typeCode]?['fontColor'] as Color;
    }
    Color bgColor = const Color.fromARGB(25, 255, 111, 0);
    if (tempBadgeData[typeCode]?['bgColor'] != null) {
      bgColor = tempBadgeData[typeCode]?['bgColor'] as Color;
    }
    String title = '';
    if (tempBadgeData[typeCode]?['title'] != null) {
      title = tempBadgeData[typeCode]?['title'] as String;
    }

    if (title == '') return const SizedBox();
    return DSBadge(
      content: title,
      textStyle: TextStyle(fontSize: 11, color: fontColor),
      color: bgColor,
    );
  }

  /// 商品玩法
  Widget _buildGoodsPayStyles() {
    if (goodsPay == null) {
      return const SizedBox.shrink();
    }
    final Map<String, String> titleName = {
      GoodsPayKeys.discount: '分享打折',
      GoodsPayKeys.universalRebate: '全民赚佣',
      GoodsPayKeys.inreward: '名片商城',
      GoodsPayKeys.original: '原价商品'
    };
    Color fontColor = const Color.fromARGB(255, 117, 117, 117);
    Color bgColor = const Color.fromARGB(255, 247, 247, 247);

    if (goodsPay != GoodsPayKeys.original) {
      fontColor = const Color(0xffFF6F00);
      bgColor = const Color(0xffFFF8F2);
    }

    return DSBadge(
      content: titleName[goodsPay] ?? '',
      textStyle: TextStyle(color: fontColor, fontSize: 11),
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
          textStyle: TextStyle(color: fontColor, fontSize: 11),
          color: bgColor,
        )
      ],
    );
  }
}
