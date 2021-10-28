import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/8/19 19:12
/// 说明: 企业银行卡
@GetXRouteGetPage(
  name: UserPageKeys.corporateBankCardPage,
)
class CorporateBankCardPage extends StatefulWidget {
  /// 构造函数
  const CorporateBankCardPage({Key? key}) : super(key: key);

  @override
  _CorporateBankCardState createState() => _CorporateBankCardState();
}

class _CorporateBankCardState extends State<CorporateBankCardPage> {
  /// 控制器
  final _promoteController = Get.find<PromoteController>();

  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    Future.delayed(Duration.zero, () {
      _promoteController.getMerchantBankCards();
    });
  }

  /// 条目item
  Widget entryItem({
    String label = '标签',
    String title = "值",
    bool isShowBorder = true,
  }) {
    return Container(
      color: Colors.white,
      child: Container(
        height: 45,
        margin: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        // color: Colors.red,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: isShowBorder
                ? BorderSide(
                    color: DSColors.color_E5,
                  )
                : const BorderSide(
                    color: Colors.transparent,
                  ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: DSText(
                data: label,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Flexible(
              child: DSText(
                data: title,
                overflow: TextOverflow.ellipsis,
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
      titleLabel: "企业银行卡",
      backgroundColor: DSColors.color_F8,
      body: DSLoader(
        request: () async {
          await _promoteController.getMerchantBankCards();
          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return SizedBox(
            // color: Colors.red,
            child: Obx(() {
              return Column(
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  entryItem(
                    label: "持卡人姓名",
                    title: _promoteController.merchantBankCard.name ?? "--",
                  ),
                  entryItem(
                    label: "身份证号码",
                    title: _promoteController.merchantBankCard.idCard ?? "--",
                    isShowBorder: false,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  entryItem(
                    label: "银行卡卡号",
                    title: _promoteController.merchantBankCard.bankCard ?? "--",
                  ),
                  entryItem(
                    label: "银行卡预留手机号",
                    title: _promoteController.merchantBankCard.phone ?? "--",
                    isShowBorder: false,
                  ),
                ],
              );
            }),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
