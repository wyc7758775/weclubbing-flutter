import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/partner_search_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/search/partner_search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/apply/apply_request.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/partner_search_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/11/17 19:09
/// 说明: 成为合伙人
@GetXRouteGetPage(
  name: CardPageKeys.partnerSearch,
  binding: PartnerSearchBinding,
)
class PartnerSearch extends StatefulWidget {
  /// 成为合伙人
  const PartnerSearch({Key? key}) : super(key: key);

  @override
  _PartnerSearchState createState() => _PartnerSearchState();
}

class _PartnerSearchState extends State<PartnerSearch> {
  /// 控制器
  final _partnerSearchController = Get.find<PartnerSearchController>();

  /// 搜索栏
  Widget getSearch() {
    return DSSearchTheme(
      data: DSSearchThemeData(
        iconColor: DSColors.black9,
        padding: 0,
        actionPadding: 5,
        // color: DSColors.color_F8,
        backgroundColor: DSColors.color_EE,
      ),
      child: DSSearch(
        placeholder: "请输入搜索关键字...",
        value: _partnerSearchController.keyword,
        showClear: false,
        onChange: (value) {
          _partnerSearchController.keyword = value;
        },
        onSubmitted: (value) {
          FocusScope.of(context).requestFocus(FocusNode());
          _partnerSearchController.refreshController.refresh();
        },
        // rightIcon: DSTouchable(
        //   onPress: () {
        //     Get.toNamed<dynamic>(CardPageKeys.partnerSearch);
        //   },
        //   child: const Icon(
        //     Icons.crop_free,
        //   ),
        // ),
        showIcon: true,
      ),
    );
  }

  /// item视图
  Widget itemView({required CorporateRankResponseEntity item}) {
    return DSTouchable(
      onPress: () {
        DSDialog.show(
          titleText: '提示',
          messageText: '申请为 ${item.name} 的企业合伙人?',
          onConfirm: () {
            if ((item.code ?? "").isNotEmpty && (item.name ?? "").isNotEmpty) {
              Get.toNamed<dynamic>(
                CardPageKeys.applyCard,
                arguments: {
                  "item": ApplyRequest(
                    merchantCode: item.code!,
                    // headimg: _myCardController.userInfo.headimg,
                    // nickname: _myCardController.userInfo.nickname,
                    company: item.name!,
                    // phone: _myCardController.userInfo.phone,
                    wx: "",
                    address: "",
                    isManage: true,
                  ),
                },
              )!
                  .then((dynamic value) {
                if (value != null) {}
              });
            }
          },
        );
      },
      child: Container(
        margin: EdgeInsets.only(
          left: context.wbSize.s12,
          right: context.wbSize.s12,
        ),
        padding: EdgeInsets.symmetric(
          vertical: context.wbSize.s12,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: context.color_f1f2f5,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.name ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.t16.fw600,
            ),
            SizedBox(
              height: context.wbSize.s6,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.addr ?? "地址",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.t12,
                  ),
                ),
                Icon(
                  Icons.pin_drop,
                  size: context.wbSize.iconSize12,
                  color: context.color_black,
                ),
                Text(
                  "未定位",
                  style: context.t12,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      // titleLabel: "名片搜索",
      title: getSearch(),
      titleSpacing: 0,
      // showAppBar: false,
      action: [
        // Icon(Icons.add),
        SizedBox(
          width: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              DSTouchable(
                onPress: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                  _partnerSearchController.refreshController.refresh();
                },
                child: const Text(
                  "搜索",
                  style: TextStyle(
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
      body: Container(
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        // width: 100,
        // height: 100,
        // color: Colors.orange,
        child: Column(
          children: [
            Container(
              height: 48,
              // color: Colors.red,
              margin: EdgeInsets.only(
                left: context.wbSize.s12,
                right: context.wbSize.s12,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: context.color_f1f2f5,
                  ),
                ),
              ),
              child: Row(
                children: const [
                  Text("搜索企业并添加名片"),
                ],
              ),
            ),
            Expanded(
              child: DSList<CorporateRankResponseEntity>.list(
                listController: _partnerSearchController.refreshController,
                requestNetworkData:
                    _partnerSearchController.getMerchantListResult,
                itemBuilder: (CorporateRankResponseEntity item, int index) {
                  return itemView(item: item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
