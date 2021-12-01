import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/card_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/business_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/festival_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/placard/placard_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/shopping_panel_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/video/video_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/customize_pop_ups_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/card_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/21 14:29
/// 说明: 名片详情界面
@GetXRouteGetPage(
  name: CardPageKeys.cardDetails,
  binding: CardDetailsBinding,
)
class CardDetailsPage extends StatefulWidget {
  /// 构造函数
  const CardDetailsPage({Key? key}) : super(key: key);

  @override
  State<CardDetailsPage> createState() => _CardDetailsPageState();
}

class _CardDetailsPageState extends State<CardDetailsPage> {
  /// 控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  ///  页面类型,card,名片详情,edit,编辑
  final type = CardJumpType.card.obs;

  /// 名片展示数据
  final _allCardData = CardInfoResponseData().obs;

  @override
  void initState() {
    super.initState();

    type(Get.arguments["type"]! as CardJumpType);

    // if (type.value == CardJumpType.card) {
    //   Future.delayed(Duration.zero, loadData);
    // } else {
    //   _allCardData.value = Get.arguments["params"] as CardInfoResponseData;
    // }
  }

  /// 请求数据
  Future<void> loadData() async {
    final id = Get.arguments["params"].id.toString();
    final storeCode = Get.arguments["params"].merchantCode.toString();
    if (id.isEmpty) {
      DSToast.show(text: "id为空!");
      return;
    }

    if (storeCode.isEmpty) {
      DSToast.show(text: "商家code为空");
      return;
    }

    final result = await _otherCardDetailsController.getCardInfo(
      id: id,
      loading: false,
    );

    _shoppingPanelController.getCardMallList(1);

    // _shoppingPanelController.refreshController.refresh();

    if (result != null) {
      _allCardData(result);
      _otherCardDetailsController.cardDetails = result;
      if (result.styleType == 'business') {
        _otherCardDetailsController.initDate();
        _otherCardDetailsController.initService();
      }
    }

    // _otherCardDetailsController.getCardInfo(id: id).then(
    //   (value) {
    //     if (value != null) {
    //       _allCardData(value);
    //       _otherCardDetailsController.cardDetails = value;
    //     }
    //   },
    // );

    // _otherCardDetailsController.getCardDetails().then((value) {
    //   if (value != null) {
    //     _allCardData(value);
    //   }
    // });
  }

  /// 处理编辑
  void handleEdit() async {
    Get.toNamed<dynamic>(CardPageKeys.chooseCardTemplate)!
        .then((dynamic value) {
      if (value == "refresh") {
        loadData();
      }
    });
  }

  /// 处理删除名片操作
  void handleDel() {
    DSDialog.show(
      titleText: '提示',
      messageText: '是否要删除该名片',
      onConfirm: () {
        if ((_allCardData.value.id ?? "").isNotEmpty &&
            (_allCardData.value.merchantCode ?? "").isNotEmpty) {
          _otherCardDetailsController
              .delClerk(
            id: _allCardData.value.id!,
            merchantCode: _allCardData.value.merchantCode!,
            showLoading: true,
          )
              .then((value) {
            if (value) {
              Get.back(result: "refresh");
            }
          });
        }
      },
    );
  }

  /// 处理商品弹出
  void handleMallGoods() {
    if (_shoppingPanelController.cardMallGoodsList.isEmpty) {
      DSToast.show(text: "该商家没有发布商品!");
      return;
    }
    CustomizePopUpsPage.popUps(
      builder: (DSOverlayFutureFunc cancel) {
        return SafeArea(
          bottom: false,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            child: SizedBox(
              height: MediaQuery.of(context).size.height / 1.5,
              child: const ShoppingPanelPage(),
            ),
          ),
        );
      },
    );
  }

  /// 处理界面显示
  Widget handleInterfaceShow({String? styleType}) {
    switch (styleType) {
      case "business":
        return BusinessPage(
          type: type.value,
          item: _allCardData.value,
          editCallBack: handleEdit,
          delCallBack: handleDel,
          clerkMallCallBack: handleMallGoods,
        );
      case "festival":
        return FestivalPage(
          type: type.value,
          item: _allCardData.value,
          editCallBack: handleEdit,
          delCallBack: handleDel,
          clerkMallCallBack: handleMallGoods,
        );
      case "video":
        return VideoPage(
          item: _allCardData.value,
          editCallBack: handleEdit,
          delCallBack: handleDel,
          clerkMallCallBack: handleMallGoods,
        );
      case "placard":
        return PlacardPage(
          item: _allCardData.value,
          editCallBack: handleEdit,
          delCallBack: handleDel,
          clerkMallCallBack: handleMallGoods,
        );
      default:
        // return Container(
        //   color: Colors.white,
        // );
        return BusinessPage(
          type: type.value,
          item: _allCardData.value,
          editCallBack: handleEdit,
          delCallBack: handleDel,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      body: DSLoader(
        request: () async {
          if (type.value == CardJumpType.card ||
              type.value == CardJumpType.addressBook) {
            await loadData();
          } else {
            _allCardData.value =
                Get.arguments["params"] as CardInfoResponseData;
          }

          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return Obx(() {
            final styleType = _allCardData.value.styleType;
            final temp = _allCardData.value;
            if ((temp.id ?? "").isEmpty) {
              return Container();
            }
            return handleInterfaceShow(
              styleType: styleType,
            );
          });
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
