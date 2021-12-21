import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/shopping_panel_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 支付密码弹窗
class CardMallPopup {
  ///
  static void show() {
    final BuildContext context = Get.context!;
    showMaterialModalBottomSheet<dynamic>(
      context: context,
      enableDrag: false,
      backgroundColor: DSColors.black.withOpacity(0.3),
      builder: (BuildContext context) {
        return const ShoppingPanelPage();
      },
    );
  }
}

/// create by 韦斌 on 2021/7/26 19:59
/// 说明: 购物面板
class ShoppingPanelPage extends StatefulWidget {
  /// 构造函数
  const ShoppingPanelPage({
    this.itemData,
    this.companyCallBack,
    this.goodsCallBack,
    Key? key,
  }) : super(key: key);

  /// item 数据项
  final CardInfoResponseData? itemData;

  /// 企业回调
  final Function()? companyCallBack;

  /// 商品点击回调
  final Function(GetCardMallGoodsListResponseDataList item)? goodsCallBack;

  @override
  _ShoppingPanelPageState createState() => _ShoppingPanelPageState();
}

class _ShoppingPanelPageState extends State<ShoppingPanelPage> {
  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 头部视图
  Widget headView() {
    return Container(
      height: 60,
      // color: Colors.orange,
      padding: const EdgeInsets.only(left: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              (_shoppingPanelController.cardMallGoodsList.isNotEmpty
                      ? _shoppingPanelController
                          .cardMallGoodsList[0].merchant?.name
                      : "") ??
                  "",
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: DSColors.blue,
                fontSize: 16,
              ),
            ),
          ),
          DSTouchable(
            onPress: widget.companyCallBack,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(.6),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(120),
                  bottomLeft: Radius.circular(120),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    offset: Offset(0.0, 5.0), //阴影xy轴偏移量
                    blurRadius: 5.0, //阴影模糊程度
                    // spreadRadius: 1.0 //阴影扩散程度
                  )
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.all(
                        Radius.circular(120),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Container(
                        padding: EdgeInsets.all(1),
                        decoration: BoxDecoration(
                          // color: Colors.deepOrangeAccent,
                          border: Border.all(
                            color: DSColors.white,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: const Icon(
                          Icons.arrow_forward_ios_outlined,
                          size: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      "进入店铺",
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.color_ffffff,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        children: [
          headView(),
          Expanded(
            child: DSList<GetCardMallGoodsListResponseDataList>.list(
              listController: _shoppingPanelController.refreshController,
              requestNetworkData: _shoppingPanelController.getCardMallList,
              itemBuilder: (
                GetCardMallGoodsListResponseDataList item,
                int index,
              ) {
                var isMine = false;
                if (widget.itemData?.userId == _userController.userId) {
                  isMine = true;
                }

                dynamic parentUserId;
                var isParent = false;

                if (widget.itemData?.parentUserId != null) {
                  parentUserId = widget.itemData?.parentUserId;

                  if (_userController.userId == widget.itemData?.parentUserId) {
                    isParent = true;
                  }
                }

                String clerkNode = '';
                if (widget.itemData?.userCode != null) {
                  clerkNode = widget.itemData!.userCode!;
                }
                int role = 0;
                if (widget.itemData?.role != null) {
                  role = widget.itemData!.role!;
                }

                return Container(
                  margin: const EdgeInsets.only(
                    top: 12,
                    left: 16,
                    right: 16,
                  ),
                  child: ShoppingPanelItemPage(
                    clerkNode: clerkNode,
                    isParent: isParent,
                    isMineClerk: isMine,
                    parentUserId: parentUserId,
                    role: role,
                    item: _shoppingPanelController.cardMallGoodsList[index],
                    onItem: widget.goodsCallBack,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
