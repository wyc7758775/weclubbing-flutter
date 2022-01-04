import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/card_search_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/search/card_search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/card_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/scan/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/scan/page/scan.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/card_search_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/11/17 19:09
/// 说明: 名片搜索
@GetXRouteGetPage(
  name: CardPageKeys.cardSearch,
  binding: CardSearchBinding,
)
class CardSearch extends StatefulWidget {
  /// 名片搜索
  const CardSearch({Key? key}) : super(key: key);

  @override
  _CardSearchState createState() => _CardSearchState();
}

class _CardSearchState extends State<CardSearch> {
  ///
  final _homeSearchController = Get.put(HomeSearchController());

  /// 控制器
  final _myCardController = Get.put(MyCardController());

  /// 名片搜索控制器
  final _cardSearchController = Get.find<CardSearchController>();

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
      child: Obx(() {
        return DSSearch(
          placeholder: "搜索",
          value: _cardSearchController.keyword,
          showClear: false,
          onChange: (value) {
            _cardSearchController.keyword = value;
          },
          onSubmitted: (value) {
            FocusScope.of(context).requestFocus(FocusNode());
            _cardSearchController.getMyCardDsListController.refresh();
          },
          rightIcon: DSTouchable(
            onPress: () {
              Scan.show();
            },
            child: Icon(
              Icons.crop_free,
              color: context.color_000000,
            ),
          ),
          showIcon: true,
        );
      }),
    );
  }

  Widget _itemBuilder(CardInfoResponseData? item) {
    return Container(
      margin: const EdgeInsets.only(
        top: 12,
        left: 16,
        right: 16,
      ),
      child: CardItemPage(
        item: item,
        shareList: List.generate(
          4,
          (index) {
            return shareListType(
              icon: Icon(
                Icons.access_time,
                color: DSColors.white,
              ),
              text: "微信",
            );
          },
        ),
        isIntelligentControl: true,
        isVerify: item?.merchantCode != "temporary" && item?.status == 2,
        onShareItem: (index) {
          // print('print 10:57:点击了第 $index分享名片');
        },
        onFail: () {
          DSDialog.show(
            titleText: '提示',
            messageText: '是否要删除该名片',
          );
          // print('print 10:57: 删除名片}');
        },
        onItem: (value) {
          // print('print 10:55: 点击了名片}');
          if (value != null) {
            _cardSearchController.jumpCardDetails(item: value);
          }
        },
        onDataAnalysis: (index) {
          // print('print 10:59: 点击了数据分析}');
          // _myCardController.jumpDataAnalysis();
          Get.toNamed<dynamic>(CardPageKeys.cardDetails);
        },
        onOperatingPoint: () {
          // print('print 10:59: 点击了经营点}');
          // _myCardController.jumpOperatingPoint(item: item);
        },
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
                  _cardSearchController.getMyCardDsListController.refresh();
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
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        // color: Colors.orange,
        child: Column(
          children: [
            Expanded(
              child: DSList<CardInfoResponseData>.list(
                listController: _cardSearchController.getMyCardDsListController,
                requestNetworkData: _cardSearchController.getMyCardNew,
                itemBuilder: (CardInfoResponseData item, int index) {
                  return _itemBuilder(item);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
