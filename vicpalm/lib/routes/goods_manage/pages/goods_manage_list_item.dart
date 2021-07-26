import 'package:com_weclubbing_vicpalm/widgets/tag_type_goods/tag_type_goods.dart';
import 'package:flutter/material.dart';

///  商品/货源管理的item
class GoodsManageItem extends StatelessWidget {
  /// 初始化
  const GoodsManageItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const TagTypeGoods(
        goodsPay: 'original', addressType: 'addressType', typeCode: 'virtual');
  }
  //  一共五个层级
  /// 1. 商家信息 跳转商家主页
  /// 2. 商品类型 实体商品/虚拟商品/定金商品
  /// 3. 商品信息主体
  /// 4. 当前商品状态说明：客服审核状态 - 客服下架原因说明
  /// 5. 功能按钮 编辑 - 更多 - 上下架 - 销售量
}
