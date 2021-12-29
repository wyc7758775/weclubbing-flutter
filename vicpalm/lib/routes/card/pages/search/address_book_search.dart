import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/address_book_search_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/search/address_book_search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/search/card_search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/search/get_address_book_search_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_search_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/address_book_search_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/11/17 19:09
/// 说明: 名片搜索
@GetXRouteGetPage(
  name: CardPageKeys.addressBookSearch,
  binding: AddressBookSearchBinding,
)
class AddressBookSearch extends StatefulWidget {
  /// 名片搜索
  const AddressBookSearch({Key? key}) : super(key: key);

  @override
  _AddressBookSearchState createState() => _AddressBookSearchState();
}

class _AddressBookSearchState extends State<AddressBookSearch> {
  ///
  final _homeSearchController = Get.put(HomeSearchController());

  /// 控制器
  final _myCardController = Get.put(MyCardController());

  /// 名片搜索控制器
  final _searchController = Get.find<AddressBookSearchController>();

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
          placeholder: "输入已收藏的姓名或企业名",
          value: _searchController.keyword,
          showClear: false,
          onChange: (value) {
            _searchController.keyword = value;
          },
          onSubmitted: (value) {
            FocusScope.of(context).requestFocus(FocusNode());
            _searchController.getSearchController.callRefresh();
          },
          // rightIcon: DSTouchable(
          //   onPress: () {
          //     Get.toNamed<dynamic>(CardPageKeys.partnerSearch);
          //   },
          //   child: const Icon(
          //     Icons.crop_free,
          //     color: Colors.black,
          //   ),
          // ),
          showIcon: true,
        );
      }),
    );
  }

  /// item视图
  Widget itemView({
    required GetAddressBookSearchData item,
  }) {
    var isTemporary = item.merchantCode == 'temporary';
    return DSTouchable(
      onPress: () {
        if (item.id != null) {
          final cardInfoResponseData = CardInfoResponseData();
          cardInfoResponseData.id = item.id;
          cardInfoResponseData.styleType = item.styleType;
          _myCardController.jumpCardDetails(
            item: cardInfoResponseData,
            type: CardJumpType.addressBook,
          );
        }
      },
      child: Container(
        margin: EdgeInsets.only(
          left: context.wbSize.s12,
          top: context.wbSize.s12,
          right: context.wbSize.s12,
        ),
        padding: EdgeInsets.symmetric(
          vertical: context.wbSize.s12,
          horizontal: context.wbSize.s12,
        ),
        decoration: BoxDecoration(
          color: context.color_white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: DSImage.network(
                item.headimg ?? "",
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(
              width: context.wbSize.s10,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name ?? "",
                    overflow: TextOverflow.ellipsis,
                    style: context.t16,
                  ),
                  Text(
                    item.position ?? "",
                    overflow: TextOverflow.ellipsis,
                    style: context.t12,
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 2,
                          horizontal: 4,
                        ),
                        decoration: BoxDecoration(
                          color: context.color_f8f8f8,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          item.role == 0 ? "共享合伙人" : "事业合伙人",
                          overflow: TextOverflow.ellipsis,
                          style: context.t12,
                        ),
                      ),
                      const Text(
                        "｜",
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 4,
                        ),
                        decoration: BoxDecoration(
                          color: context.color_f8f8f8,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          "团队人数: ${item.memberCount ?? 0}",
                          overflow: TextOverflow.ellipsis,
                          style: context.t12,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    isTemporary ? item.company ?? "" : item.merchantName ?? "",
                    overflow: TextOverflow.ellipsis,
                    style: context.t12,
                  ),
                ],
              ),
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
                  _searchController.getSearchController.callRefresh();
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
        // color: Colors.orange,
        child: DSLoader.withRefresher(
          refreshController: _searchController.getSearchController,
          request: () async {
            await _searchController.getAddressBookSearchResult();
            return const DSLoaderEvent.done();
          },
          onRefresh: _searchController.getAddressBookSearchResult,
          builder: (BuildContext context) {
            return Obx(() {
              return Column(
                children: List.generate(
                  _searchController.searchList.length,
                  (index) {
                    final item = _searchController.searchList[index];
                    return itemView(item: item);
                  },
                ),
              );
            });
          },
        ),
      ),
    );
  }
}
