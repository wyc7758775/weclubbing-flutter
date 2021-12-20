import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_images.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/temporary_card_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/edit_temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/temporary_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/address_book/get_temporary_clerk_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/temporary_card_details_draw.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/avatar_preview/avatar_preview.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/temporary_card_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/11/11 20:23
/// 说明: 临时名片详情
@GetXRouteGetPage(
  name: CardPageKeys.temporaryCardDetails,
  binding: TemporaryCardDetailsBinding,
)
class TemporaryCardDetails extends StatefulWidget {
  /// 临时名片详情
  const TemporaryCardDetails({Key? key}) : super(key: key);

  @override
  _TemporaryCardDetailsState createState() => _TemporaryCardDetailsState();
}

class _TemporaryCardDetailsState extends State<TemporaryCardDetails> {
  /// 控制器
  final _detailsController = Get.find<TemporaryCardDetailsController>();

  /// 路由参数
  final info = (Get.arguments as Map<String, dynamic>).obs;

  @override
  void initState() {
    super.initState();
    if (info.isNotEmpty) {
      if (info["item"] != null) {
        _detailsController.detailsInfo =
            info["item"] as GetTemporaryClerkResponseDataList;
      }
    }
  }

  /// item
  Widget itemView() {
    final headImg = _detailsController.detailsInfo.headimg ?? "";
    final name = _detailsController.detailsInfo.name ?? "";
    final phone = _detailsController.detailsInfo.phone ?? "";
    final wx = _detailsController.detailsInfo.wx ?? "---";
    final company = _detailsController.detailsInfo.company ?? "";
    final addr = _detailsController.detailsInfo.addr ?? "";
    final position = _detailsController.detailsInfo.position ?? "";

    return Container(
      padding: EdgeInsets.all(context.wbSize.s12),
      margin: EdgeInsets.symmetric(
        horizontal: context.wbSize.s12,
      ),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: BorderRadius.circular(context.wbSize.radius12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AvatarPreview(
                width: 68,
                height: 68,
                src: headImg,
                isPreview: true,
              ),
              SizedBox(
                width: DSCommonStyles.spacingSm,
              ),
              Expanded(
                child: Container(
                  height: 68,
                  color: Colors.transparent,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          color: DSColors.black,
                        ),
                      ),
                      Text(
                        "电话: $phone",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: DSColors.black,
                        ),
                      ),
                      Text(
                        "微信: $wx",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: DSColors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: DSCommonStyles.spacingMd,
            ),
            child: Text(
              position,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
              ),
            ),
          ),
          Text(
            "公司: $company",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
          Text(
            "地址: $addr",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  /// 按钮item
  Widget btnItemView({
    String img = "assets/images/card/iconEdit.png",
    String title = "",
    Function()? onTap,
  }) {
    return Expanded(
      child: DSTouchable(
        onPress: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: Get.context!.wbSize.s12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DSImage.asset(
                img,
                width: Get.context!.wbSize.iconSize24,
                height: Get.context!.wbSize.iconSize24,
              ),
              SizedBox(
                width: Get.context!.wbSize.s8,
              ),
              Text(
                title,
                style: Get.context!.t13.fw400.color_27292b(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 按钮视图
  Widget btnView() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
      ),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: BorderRadius.circular(Get.context!.wbSize.radius12),
      ),
      child: Row(
        children: [
          btnItemView(
            img: "assets/images/card/tempCard/iconEdit.png",
            title: "编辑名片",
            onTap: () {
              Get.toNamed<dynamic>(
                CardPageKeys.editTemporaryCard,
                arguments: EditTemporaryCardProps(
                  type: tempPageType.edit,
                  item: _detailsController.detailsInfo,
                ),
              )!
                  .then((dynamic value) {
                if (value != null) {
                  _detailsController.detailsInfo =
                      value as GetTemporaryClerkResponseDataList;
                }
              });
            },
          ),
          btnItemView(
            img: "assets/images/card/tempCard/iconShare.png",
            title: "分享名片",
            onTap: () {},
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      titleLabel: _detailsController.detailsInfo.name ?? "",
      body: Stack(
        children: [
          const TemporaryCardDetailsDraw(),
          Column(
            children: [
              AppBar(
                title: Obx(() {
                  return Text(
                    _detailsController.detailsInfo.name ?? "",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 17,
                      color: DSColors.white,
                    ),
                  );
                }),
                backgroundColor: context.color_primary,
                elevation: 0,
              ),
              // SizedBox(
              //   height: DSCommonStyles.spacingSm,
              // ),
              Obx(() {
                return itemView();
              }),
              SizedBox(
                height: DSCommonStyles.spacingSm,
              ),
              btnView(),
            ],
          ),
        ],
      ),
    );
  }
}
