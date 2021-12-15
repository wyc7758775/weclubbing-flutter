import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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
  }

  // void init() async {
  //   Future.delayed(Duration.zero, () {
  //     _promoteController.getMerchantBankCards();
  //   });
  // }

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
                    color: DSColors.borderColor,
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

  /// 显示的窗口
  Widget showWindow() {
    final name = _promoteController.merchantBankCard.name;
    final idCard = _promoteController.merchantBankCard.idCard;
    final bankCard = _promoteController.merchantBankCard.bankCard;
    final phone = _promoteController.merchantBankCard.phone;

    return SizedBox(
      child: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          entryItem(
            label: "持卡人姓名",
            title: name ?? "--",
          ),
          entryItem(
            label: "身份证号码",
            title: idCard ?? "--",
            isShowBorder: false,
          ),
          const SizedBox(
            height: 10,
          ),
          entryItem(
            label: "银行卡卡号",
            title: bankCard ?? "--",
          ),
          entryItem(
            label: "银行卡预留手机号",
            title: phone ?? "--",
            isShowBorder: false,
          ),
        ],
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
          final _result = await _promoteController.getMerchantBankCards();
          if (_result) {
            return const DSLoaderEvent.done();
          }
          return const DSLoaderEvent.empty();
        },
        emptyWidget: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          margin:
              EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          // color: Colors.red,
          child: Container(
            color: Colors.transparent,
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DSImage.asset(
                  "assets/images/loader_empty.png",
                  width: 180,
                  height: 180,
                  package: 'weclubbing_design',
                ),
                const SizedBox(height: 88),
                Text("没有完成资质认证，暂无企业银行卡",
                    style: TextStyle(
                      color: context.color_primary,
                    )),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    Get.toNamed<dynamic>(
                      UserPageKeys.certificationPage,
                    )!
                        .then((dynamic value) async {
                      if (value != null) {
                        await _promoteController.getMerchantBankCards();
                      }
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 2,
                      horizontal: DSCommonStyles.spacingSm,
                    ),
                    decoration: BoxDecoration(
                      color: context.color_primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "资质认证",
                      style: TextStyle(
                        color: DSColors.white,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        builder: (BuildContext context) {
          return Obx(() {
            return showWindow();
          });
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
