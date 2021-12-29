import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/goods_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/product_manage_controler.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_agent_tag_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_type_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///商品/货源分类
///商品管理的自卖列表/代理列表，货源管理的都写在这里
class ListTypeBar extends StatelessWidget {
  /// 列表类型:自卖列表 代理列表 货源管理
  late GoodsListType goodsListType;

  /// 滚动控制
  final ScrollController _scrollController = ScrollController();

  ///
  ListTypeBar({Key? key, required this.goodsListType}) : super(key: key);

  ///选择分类
  void selectTagItem(String code) {
    if (goodsListType == GoodsListType.shelf) {
      GoodsManageController goodsManageController = Get.find<GoodsManageController>();
      goodsManageController.selfTabCategoryCode = code;
      goodsManageController.getTestGoodsList(key:goodsManageController.shelfGoodsType);
    }else if (goodsListType == GoodsListType.agent) {
      GoodsManageController goodsManageController = Get.find<GoodsManageController>();
      //代理商品tab页分类
      String agentGoodsType = goodsManageController.agentGoodsType;
      if (goodsManageController.agentGoodsTypeList.contains(agentGoodsType)) {
        //商品分类列表
        goodsManageController.agentTabEventCategoryCode = code;
      }else {
        //行业代理分类
        goodsManageController.agentTabTagTagCodes = code;
      }
      goodsManageController.getTestGoodsList(key:goodsManageController.agentGoodsType);
    }else {
      ProductManageController productManageController = Get.find<ProductManageController>();
      productManageController.categoryCode = code;
      productManageController.getProductList(key:productManageController.productType);
    }

    // //返回到顶部时执行动画
    // final double offset = index * (72 + 12);
    // _scrollController.animateTo(offset,
    //     duration: const Duration(milliseconds: 200), curve: Curves.ease);
  }

  @override
  Widget build(BuildContext context) {
    /// 控制器
    late GoodsManageController goodsManageController;

    /// 控制器
    late ProductManageController productManageController;

    if (goodsListType == GoodsListType.shelf || goodsListType == GoodsListType.agent) {
      goodsManageController = Get.find<GoodsManageController>();
    }else {
      productManageController = Get.find<ProductManageController>();
    }

    return Obx(() {
      List tabList = <dynamic>[];
      String curTabType = "";
      if (goodsListType == GoodsListType.shelf) {
        //自卖商品tab页分类
        tabList = goodsManageController.selfGoodsTypeListData;
        curTabType = "event";
      }else if (goodsListType == GoodsListType.agent) {
        //代理商品tab页分类
        String agentGoodsType = goodsManageController.agentGoodsType;
        if (goodsManageController.agentGoodsTypeList.contains(agentGoodsType)) {
          //商品分类列表
          tabList = goodsManageController.agentGoodsTypeListData;
          curTabType = "event";
        }else {
          //行业代理分类
          tabList = goodsManageController.agentTagListData;
          curTabType = "agent";
        }
      }else {
        tabList = productManageController.productTypeListData;
        curTabType = "product";
      }

      final childrenTab = <Widget>[];
      if (tabList.length < 2) {
        return Container();
      } else {
        for (var i = 0; i < tabList.length; i++) {
          if (curTabType == 'event') {
            EventTypesTypeList item = tabList[i] as EventTypesTypeList;
            if (item.name != null && item.code != null) {
              childrenTab
                  .add(_buildTagItem(context, item.name!, item.code!, i));
            }
          } else if (curTabType == 'agent') {
            ProductAgentTagListEntity item =
                tabList[i] as ProductAgentTagListEntity;
            if (item.name != null && item.code != null) {
              childrenTab
                  .add(_buildTagItem(context, item.name!, item.code!, i));
            }
          } else if (curTabType == 'product') {
            ProductTypeTypeList item = tabList[i] as ProductTypeTypeList;
            if (item.name != null && item.code != null) {
              childrenTab
                  .add(_buildTagItem(context, item.name!, item.code!, i));
            }
          }
        }
      }
      return Container(
        width: 343,
        height: 28,
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          controller: _scrollController,
          child: Row(
            children: childrenTab,
          ),
        ),
      );
    });
  }

  Widget _buildTagItem(BuildContext context, String text, String code, int index) {
    return Obx(() {
      bool isSelect = false;
      if (goodsListType == GoodsListType.shelf) {
        GoodsManageController goodsManageController = Get.find<GoodsManageController>();
        isSelect = goodsManageController.selfTabCategoryCode == code;
      }else if (goodsListType == GoodsListType.agent) {
        GoodsManageController goodsManageController = Get.find<GoodsManageController>();
        //代理商品tab页分类
        String agentGoodsType = goodsManageController.agentGoodsType;
        if (goodsManageController.agentGoodsTypeList.contains(agentGoodsType)) {
          //商品分类列表
          isSelect = goodsManageController.agentTabEventCategoryCode == code;
        }else {
          //行业代理分类
          isSelect = goodsManageController.agentTabTagTagCodes == code;
        }
      }else {
        ProductManageController productManageController = Get.find<ProductManageController>();
        isSelect = productManageController.categoryCode == code;
      }

      return DSTouchable(
        onPress: () {
          selectTagItem(code);
        },
        child: Container(
          alignment: Alignment.center,
          constraints: const BoxConstraints(minWidth: 72),
          padding: const EdgeInsets.symmetric(
              horizontal: 10),
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
              color: isSelect ? context.color_2e6dff : context.color_white,
              borderRadius: const BorderRadius.all(Radius.circular(22))),
          child: Text(
            text,
            style: isSelect ? context.t12.color_white(context) : context.t12.color_27292b(context),
          ),
        ),
      );
    });
  }
}
