import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/member_card_list_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/member_card_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/member_card_list_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

/// 会员卡列表
@GetXRouteGetPage(
  name: MemberCardManagerKeys.memberCardListManager,
  binding: MemberCardListPageBinding,
)
class MemberCardListPage extends GetView<MemberCardListController> {
  /// 构造
  const MemberCardListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.color_bg,
      appBar: DSNavBar(
        titleText: '会员卡',
        centerTitle: false,
        actions: [
          Container(
            width: MediaQuery.of(context).size.width - 200,
            height: 30,
            margin: EdgeInsets.only(right: context.wbSize.s12),
            alignment: Alignment.centerLeft,
            child: TextField(
              controller: controller.searchTextController,
              style: context.t14,
              maxLength: 20,
              scrollPadding: EdgeInsets.zero,
              textAlignVertical: TextAlignVertical.center,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                hintText: '搜索公司名寻找会员卡',
                enabledBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: context.color_grey4, width: 0.5),
                  borderRadius: const BorderRadius.all(Radius.circular(15)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: context.color_grey4, width: 0.5),
                  borderRadius: const BorderRadius.all(Radius.circular(15)),
                ),
              ),
              buildCounter: (
                BuildContext context, {
                required int currentLength,
                required int? maxLength,
                required bool isFocused,
              }) =>
                  null,
              onSubmitted: controller.search,
            ),
          )
        ],
      ),
      body: DSList<MemberCardListItem>.list(
        listController: controller.listController,
        requestNetworkData: controller.getMemberCardList,
        itemBuilder: _itemBuilder,
      ),
    );
  }

  Widget _itemBuilder(MemberCardListItem? item, int index) {
    if (item == null) {
      return const SizedBox.shrink();
    }
    return Builder(
      builder: (BuildContext context) {
        Color _textColor = context.color_white;
        switch (item.remarks) {
          case 'blue':
          case 'lavender':
          case 'black':
            _textColor = context.color_white;
            break;
          case 'blackGold':
            _textColor = const Color(0xffEDDBB9);
            break;
          case 'golden':
            _textColor = const Color(0xff37424D);
            break;
        }
        return GestureDetector(
          onTap: () {
            Get.toNamed<void>(
              MemberCardManagerKeys.memberCardDetailsManager,
              arguments: item,
            );
          },
          child: Container(
            height: 88,
            margin: EdgeInsets.only(
              top: context.wbSize.s12,
              left: context.wbSize.s12,
              right: context.wbSize.s12,
            ),
            decoration: BoxDecoration(
              color: context.color_white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                if (item.mainImg != null && item.mainImg!.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: DSImage.network(
                      item.mainImg!,
                      fit: BoxFit.fill,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: context.wbSize.s12),
                    if (item.headImg != null && item.headImg!.isNotEmpty)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: DSImage.network(
                          item.headImg!,
                          width: 48,
                          height: 48,
                        ),
                      ),
                    SizedBox(width: context.wbSize.s10),
                    Expanded(
                      child: DSText(
                        data: item.name,
                        style: context.t14.copyWith(color: _textColor),
                      ),
                    ),
                    SizedBox(width: context.wbSize.s12),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
