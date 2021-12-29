import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/associate_search_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/search/associate_search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/search/get_clerk_merchant_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/associate_search_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/11/17 19:08
/// 说明: 关联企业
@GetXRouteGetPage(
  name: CardPageKeys.associateSearch,
  binding: AssociateSearchBinding,
)
class AssociateSearch extends StatefulWidget {
  /// 关联企业
  const AssociateSearch({Key? key}) : super(key: key);

  @override
  _AssociateSearchState createState() => _AssociateSearchState();
}

class _AssociateSearchState extends State<AssociateSearch> {
  /// 控制器
  final _associateSearchController = Get.find<AssociateSearchController>();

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
        value: _associateSearchController.keyword,
        showClear: false,
        onChange: (value) {
          _associateSearchController.keyword = value;
        },
        onSubmitted: (value) {
          FocusScope.of(context).requestFocus(FocusNode());
          _associateSearchController.refreshController.refresh();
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
      ),
    );
  }

  /// item视图
  Widget itemView({
    required GetClerkMerchantDataList item,
    required Function(int isLike) callBack,
  }) {
    return DSTouchable(
      onPress: () {
        if ((item.merchantCode ?? "").isEmpty) {
          return;
        }

        DSDialog.show(
          titleText: (item.type ?? "").isNotEmpty ? "取消关联" : "关联企业",
          messageText: (item.type ?? "").isNotEmpty
              ? "是否取消与企业 ${item.merchantName} 进行关联"
              : "是否与企业 ${item.merchantName} 进行关联",
          labelText:
              (item.type ?? "").isNotEmpty ? "取消关联后仍可重新关联" : "关联后可手动取消关联",
          onConfirm: () {
            if ((item.type ?? "").isNotEmpty) {
              _associateSearchController
                  .delMerchantClerkResult(
                merchantCodes: item.merchantCode!,
              )
                  .then((value) {
                if (value) {
                  callBack(0);
                }
              });
            } else {
              _associateSearchController
                  .addMerchantClerkResult(
                merchantCodes: item.merchantCode!,
              )
                  .then((value) {
                if (value) {
                  callBack(1);
                }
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
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.merchantName ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.t16.fw600,
                  ),
                ),
                (item.type ?? "").isNotEmpty
                    ? Container(
                        color: context.color_f1f2f5,
                        padding: EdgeInsets.all(context.wbSize.s2),
                        child: Text(
                          "已关联",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.t12.color_858c96(context),
                        ),
                      )
                    : Container(),
              ],
            ),
            SizedBox(
              height: context.wbSize.s6,
            ),
            Text(
              item.position ?? "经理",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.t15,
            ),
            SizedBox(
              height: context.wbSize.s6,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.pin_drop,
                  size: context.wbSize.iconSize16,
                  color: context.color_black,
                ),
                Expanded(
                  child: Text(
                    item.merchantAddr ?? "地址",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.t12,
                  ),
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
                  _associateSearchController.refreshController.refresh();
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
        color: context.color_ffffff,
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
                  Text("我的名片"),
                ],
              ),
            ),
            Expanded(
              child: DSList<GetClerkMerchantDataList>.list(
                listController: _associateSearchController.refreshController,
                requestNetworkData:
                    _associateSearchController.getClerkMerchantResult,
                itemBuilder: (GetClerkMerchantDataList item, int index) {
                  return itemView(
                    item: item,
                    callBack: (int isLike) {
                      if (isLike == 0) {
                        item.type = "";
                      } else if (isLike == 1) {
                        item.type = "common";
                      }
                      _associateSearchController.refreshController
                          .updateAt(index, item);
                    },
                  );
                },
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).padding.bottom,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
