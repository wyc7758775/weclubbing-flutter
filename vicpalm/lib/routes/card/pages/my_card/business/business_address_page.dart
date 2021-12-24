import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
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

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

@GetXRouteGetPage(name: CardPageKeys.colleagueAddress)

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
  final _businessController = Get.find<BusinessCardController>();

  final ItemScrollController itemScrollController = ItemScrollController();

  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: '企业同事', body: _getContent(context));
  }

  Widget _getContent(BuildContext context) {
    return Obx(() => SafeArea(
          child: Column(
            children: [
              Expanded(
                child: AzListView(
                  data: _businessController.dataList,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: _businessController.dataList.length,
                  itemBuilder: (BuildContext context, int index) {
                    Languages model = _businessController.dataList[index];
                    return _itemBuilder(model, index);
                  },
                  itemScrollController: itemScrollController,
                  susItemBuilder: (BuildContext context, int index) {
                    Languages model = _businessController.dataList[index];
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
                    indexHintTextStyle:
                        const TextStyle(fontSize: 24.0, color: Colors.black87),
                    indexHintOffset: const Offset(-30, 0),
                  ),
                ),
              ),
              _allSelectedButtom(),
            ],
          ),
        ));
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

  Widget getListItem(BuildContext context, Languages model,
      {double susHeight = 40}) {
    return ListTile(
      title: Text(model.name),
      onTap: () {
        // LogUtil.v("onItemClick : $model");
        // Utils.showSnackBar(context, "onItemClick : $model");
      },
    );
  }

  Widget _itemBuilder(Languages item, int index) {
    return Column(
      children: <Widget>[
        DSCell(
          leftIconWidget: _selectBox(item),
          titleWidget: _titleContent(item),
          onPress: () => _handlePress(item, index),
        ),
        Row(children: const <Widget>[
          Divider(height: 1),
        ]),
      ],
    );
  }

  Widget _selectBox(Languages item) {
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

  Widget _imageLeft(Languages item) {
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

  Widget _titleContent(Languages item) {
    return Padding(
      padding: const EdgeInsets.only(left: CustomTheme.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _imageLeft(item),
              const SizedBox(width: 12),
              _getTitle(item),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getTitle(Languages item) {
    return Expanded(
      child: DSText(
        type: DSTextType.title3,
        softWrap: false,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        data: item.name,
      ),
    );
  }

  Widget _allSelectedButtom() {
    return Container(
      height: 50,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              // Expanded(),
              const SizedBox(
                width: 12,
              ),
              const SizedBox(
                width: 12,
              ),
              // DSText(
              //   data: '共计' + _memberController.selectCount.toString() + '人',
              //   style: TextStyle(color: DSColors.black, fontSize: 14),
              //   textAlign: TextAlign.left,
              // ),
              Expanded(child: Container()),
              SizedBox(
                  height: 40,
                  width: 120,
                  child: DSButton(
                    // size: DSButtonSize.large,
                    // mainAxisSize: MainAxisSize.max,
                    type: DSButtonType.primary,
                    onPress: _sureAdd,
                    child: DSText(
                      data: '确认添加',
                      style: TextStyle(color: DSColors.white, fontSize: 14),
                      textAlign: TextAlign.left,
                    ),
                  )),
              const SizedBox(
                width: 12,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _sureAdd() {}

  void _handlePress(Languages item, int index) {
    if (item.id != null) {
      // item.selected = !item.selected;
      // _memberController.dataList[index] = item;
      // _memberController.dataList.refresh();
      // _memberController.selectCount(
      //     _memberController.selectCount.value + (item.selected ? 1 : -1));
    }
  }
}
