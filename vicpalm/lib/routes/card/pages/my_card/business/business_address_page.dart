import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/invite_partners/invite_partners_request.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:azlistview/azlistview.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_member_list_entity.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import '../card_details_common_page.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

@GetXRouteGetPage(
    name: CardPageKeys.colleagueAddress, binding: AllDetailsBinding)

/// 企业同事/旗下精英
class BusinessColleagueAddressPage extends StatefulWidget {
  ///
  const BusinessColleagueAddressPage({Key? key}) : super(key: key);

  @override
  _BusinessColleagueAddressPageState createState() =>
      _BusinessColleagueAddressPageState();
}

class _BusinessColleagueAddressPageState
    extends State<BusinessColleagueAddressPage> {
  ///
  final _businessController = Get.find<BusinessCardController>();

  final ItemScrollController itemScrollController = ItemScrollController();

  @override
  void initState() {
    super.initState();
    initData();
  }

  void initData() async {}

  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: '企业同事', body: _getContent(context));
  }

  Widget _getContent(BuildContext context) {
    return DSCellTheme.merge(
      data: DSCellThemeData(
        padding: DSCellTheme.of(context).padding!.copyWith(right: 36),
      ),
      child: Obx(() => SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: AzListView(
                    data: _businessController.dataList,
                    physics: const AlwaysScrollableScrollPhysics(),
                    indexBarData: SuspensionUtil.getTagIndexList(
                        _businessController.dataList),
                    itemCount: _businessController.dataList.length,
                    itemBuilder: (BuildContext context, int index) {
                      LanguagesItsElite model =
                          _businessController.dataList[index];
                      if (index == 0) {
                        return Container(
                          child: Column(
                            children: [
                              if (_businessController.showListHead)
                                getHeader(context),
                              getSusItem(context, model.getSuspensionTag()),
                              _itemBuilder(model, index)
                            ],
                          ),
                        );
                      }
                      return _itemBuilder(model, index);
                    },
                    itemScrollController: itemScrollController,
                    susItemBuilder: (BuildContext context, int index) {
                      LanguagesItsElite model =
                          _businessController.dataList[index];
                      if (index == 0) {
                        return Container();
                      }
                      return getSusItem(context, model.getSuspensionTag());
                    },
                    indexBarOptions: IndexBarOptions(
                      needRebuild: true,
                      selectTextStyle: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w500),
                      selectItemDecoration: const BoxDecoration(
                          shape: BoxShape.circle, color: Color(0xFF333333)),
                      indexHintWidth: 96,
                      indexHintHeight: 97,
                      indexHintDecoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              Utils.getImgPath('ic_index_bar_bubble_white')),
                          fit: BoxFit.contain,
                        ),
                      ),
                      indexHintAlignment: Alignment.centerRight,
                      indexHintTextStyle: const TextStyle(
                          fontSize: 24.0, color: Colors.black87),
                      indexHintOffset: const Offset(-30, 0),
                    ),
                  ),
                ),
              ],
            ),
          )),
    );
  }

  Widget getSusItem(BuildContext context, String tag, {double susHeight = 40}) {
    return Container(
      height: susHeight,
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.only(left: 16.0),
      color: const Color(0xFFF3F4F5),
      alignment: Alignment.centerLeft,
      child: Text(
        '$tag',
        softWrap: false,
        style: const TextStyle(
          fontSize: 14.0,
          color: Color(0xFF666666),
        ),
      ),
    );
  }

  Widget getHeader(BuildContext context) {
    return Container(
      child: Column(
        children: [
          const SizedBox(height: 10),
          DSCell(
            title: "允许合伙人互看名片",
            rightIconWidget: DSSwitch(
              value: _businessController.switchAllowSeeValue,
              onChange: ({required bool value}) {
                _businessController.switchAllowSeeValue = value;
              },
            ),
          ),
          DSCell(
            title: "允许申请名片不需要审核",
            rightIconWidget: DSSwitch(
              value: _businessController.switchAllowAuditValue,
              onChange: ({required bool value}) {
                _businessController.switchAllowAuditValue = value;
              },
            ),
          ),
          DSCell(
            title: "允许合伙人修改职位名称",
            rightIconWidget: DSSwitch(
              value: _businessController.switchAllowModifyValue,
              onChange: ({required bool value}) {
                _businessController.switchAllowModifyValue = value;
              },
            ),
          ),
          DSCell(
            onPress: () {},
            title: "申请列表",
          ),
          DSCell(
            onPress: _businessController.handleCardDetailsCommon,
            title: "邀请合伙人",
          ),
        ],
      ),
    );
  }

  Widget getListItem(BuildContext context, LanguagesItsElite model,
      {double susHeight = 40}) {
    return ListTile(
      title: Text(model.name),
      onTap: () {
        // LogUtil.v("onItemClick : $model");
        // Utils.showSnackBar(context, "onItemClick : $model");
      },
    );
  }

  Widget _itemBuilder(LanguagesItsElite item, int index) {
    return Column(
      children: <Widget>[
        DSCell(
          leftIconWidget: _imageLeft(item),
          titleWidget: _titleContent(item),
          rightIconWidget: _rightIconQrcode(item),
          onPress: () => _handlePress(item, index),
        ),
        Row(children: const <Widget>[
          Divider(height: 1),
        ]),
      ],
    );
  }

  Widget _selectBox(LanguagesItsElite item) {
    var imageAsset = 'assets/images/im/im_selector_default.png';
    if (item.selected) {
      imageAsset = 'assets/images/im/im_selector.png';
    }
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        // color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 10,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: DSImage.asset(
        imageAsset,
        width: 20,
        height: 20,
      ),
    );
  }

  Widget _imageLeft(LanguagesItsElite item) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 4,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: item.headimg != null
          ? DSImage.network(
              item.headimg ?? '',
              width: 20,
              height: 20,
            )
          : null,
    );
  }

  Widget _titleContent(LanguagesItsElite item) {
    return Padding(
      padding: const EdgeInsets.only(left: CustomTheme.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _getTitle(item),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getTitle(LanguagesItsElite item) {
    return Expanded(
      child: Text(
        item.name,
        softWrap: false,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _rightIconQrcode(LanguagesItsElite item) {
    return DSTouchable(
      onPress: () {
        print('二维码');
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            child: DSImage.asset(
              'assets/images/live/qr_code.png',
              width: 24,
              height: 24,
            ),
          )
        ],
      ),
    );
  }

  void _handlePress(LanguagesItsElite item, int index) {
    if (item.id != null) {
      // item.selected = !item.selected;
      // _memberController.dataList[index] = item;
      // _memberController.dataList.refresh();
      // _memberController.selectCount(
      //     _memberController.selectCount.value + (item.selected ? 1 : -1));
    }
  }
}
