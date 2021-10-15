import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/dashed_decoration.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/coupon_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/coupon_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 优惠券列表
@GetXRouteGetPage(name: UserPageKeys.couponList, binding: CouponBinding)
class CouponList extends StatefulWidget {
  ///
  const CouponList({Key? key}) : super(key: key);

  @override
  _CouponListState createState() => _CouponListState();
}

class _CouponListState extends State<CouponList>
    with SingleTickerProviderStateMixin {
  /// tab控制器
  TabController? tabController;

  /// 刷新控制器
  final easyRefreshController = EasyRefreshController();

  @override
  void initState() {
    super.initState();

    getData();
  }

  Future<bool> refresh() async {
    await getData();
    return true;
  }

  Future<void> getData({bool isRefresh = false}) async {}

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "优惠券",
      body: SafeArea(
        child: Column(
          children: [
            getTabBar(),
            getCouponList(),
          ],
        ),
      ),
    );
  }

  Widget getTabBar() {
    tabController ??= TabController(length: 2, vsync: this);
    return Container(
      color: DSColors.white,
      height: 45,
      child: TabBar(
        controller: tabController,
        labelColor: DSColors.primaryColor,
        unselectedLabelColor: DSColors.black9,
        indicatorSize: TabBarIndicatorSize.label,
        onTap: (value) {},
        tabs: const [
          Tab(
            text: "未使用",
          ),
          Tab(
            text: "已使用",
          ),
        ],
      ),
    );
  }

  Widget getCouponList() {
    return Expanded(
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: Container(
          padding: const EdgeInsets.all(12),
          child: EasyRefresh(
            controller: easyRefreshController,
            onRefresh: refresh,
            onLoad: getData,
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: DSColors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: DSText(
                              data: "个人代理品牌厂家入驻券",
                              style: TextStyle(
                                  fontSize: 17, color: DSColors.black),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          DSText(
                            data: "未使用",
                            style: TextStyle(
                                color: DSColors.primaryColor, fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Row(
                        children: [
                          DSText(
                            data: "CEOSIIVZ9BNP",
                            style:
                                TextStyle(color: DSColors.black, fontSize: 14),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          DSTouchable(
                            onPress: () {
                              Clipboard.setData(
                                  const ClipboardData(text: "CEOSIIVZ9BNP"));
                              DSToast.show(text: "已复制");
                            },
                            child: Container(
                              height: 20,
                              width: 35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: DSColors.primaryColor,
                                ),
                              ),
                              child: Center(
                                child: DSText(
                                  data: "复制",
                                  style: TextStyle(
                                    color: DSColors.primaryColor,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 22,
                      ),
                      Container(
                        decoration: DashedDecoration(
                          border:
                              Border(top: BorderSide(color: DSColors.black9)),
                        ),
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            DSText(
                              data: "品牌厂家入驻",
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.black9),
                            ),
                            DSText(
                              data: "邀请码：623061",
                              style: TextStyle(
                                  fontSize: 12, color: DSColors.black9),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
