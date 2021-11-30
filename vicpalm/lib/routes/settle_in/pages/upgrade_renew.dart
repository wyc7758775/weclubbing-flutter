import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/upgrade_renew_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

///
@GetXRouteGetPage(
    name: SettlePageKeys.settleInUpgrade,
    binding: SettleInBinding,
    middlewares: [MustSignIn])

///续费升级
class UpgradeRenew extends StatefulWidget {
  ///
  const UpgradeRenew({Key? key}) : super(key: key);

  @override
  _UpgradeRenewState createState() => _UpgradeRenewState();
}

class _UpgradeRenewState extends State<UpgradeRenew> {
  ///
  final _controller = Get.find<UpgradeRenewController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "升级",
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        getTitleImage(),
                        merchantTypeSelect(context),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  ///企业续费选择页面
  Widget merchantTypeSelect(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

      ///margin: const EdgeInsets.only(top: -50, bottom: 12, right: 16, left: 16),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: const BorderRadius.all(
            Radius.circular(12),
          )),
      child: Column(
        children: [
          chooseTypeList(context),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("获得服务功能", style: context.t12.black),
              const Expanded(
                  child: SizedBox(
                height: 40,
              )),
              Text("全部专享功能", style: context.t11.light),
            ],
          ),
          showTypeList(context),
        ],
      ),
    );
  }

  ///类型选择列表
  Widget chooseTypeList(BuildContext context) {
    return Obx(() {
      final list = _controller.feeRenewList;
      String merchantType = "";
      final widgets = <Widget>[];
      if (_controller.chooseMerchantType.value == "") {
        if (list.isNotEmpty) {
          merchantType = list[0].merchantType!;
        }
      } else {
        merchantType = _controller.chooseMerchantType.value;
      }

      for (int i = 0; i < list.length; i++) {
        final item = list[i];
        final title = item.title ?? "";
        if (merchantType == item.merchantType) {
          widgets.add(DSTouchable(
            onPress: () {
              _controller.getResidentInfo(item.merchantType);
            },
            child: Column(
              children: [
                Row(
                  children: [
                    Text(title, style: context.t14.bold),
                    const SizedBox(width: 20, height: 30),
                  ],
                )
              ],
            ),
          ));
        } else {
          widgets.add(DSTouchable(
            onPress: () {
              _controller.getResidentInfo(item.merchantType);
            },
            child: Column(
              children: [
                Row(
                  children: [
                    Text(title, style: context.t12.normal),
                    const SizedBox(width: 20, height: 30),
                  ],
                )
              ],
            ),
          ));
        }
      }
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: widgets,
        ),
      );
    });
  }

  ///类型展示列表
  Widget showTypeList(BuildContext context) {
    return Obx(() {
      final list = _controller.feeRenewList;
      final resident = _controller.residentFunctionFilter;
      String merchantType = "";
      final widgets = <Widget>[];
      if (_controller.chooseMerchantType.value == "") {
        if (list.isNotEmpty) {
          merchantType = list[0].merchantType!;
        }
      } else {
        merchantType = _controller.chooseMerchantType.value;
      }
      final obj = resident[merchantType];
      if (obj != null) {
        final listShow = obj.xList ?? [];
        final length = listShow.length;
        int num = 0;
        for (int i = 0; i < listShow.length; i++) {
          final item = listShow[i];
          final title = item.title ?? "";
          final image = item.icon ?? "";
          final count = item.countCate ?? 0;
          final isNew = item.isNew ?? false;
          if (length > 4 && i > 2) {
            num++;
          } else {
            widgets.add(Row(
              children: [
                DSImage.network(image, width: 16, height: 16),
                const SizedBox(width: 8),
                Text(title, style: context.t12.normal),
                if (isNew == true)
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        color: context.color_red,
                        borderRadius: BorderRadius.circular(8.0)),
                    child: Text(
                      "New",
                      style: context.t11.color_ffffff(context),
                    ),
                  ),
                const Expanded(
                    child: SizedBox(
                  height: 30,
                )),
                Text("$count项新功能", style: context.t11.light),
              ],
            ));
          }
        }
        if (num > 0) {
          widgets.add(Row(
            children: [
              DSImage.asset("assets/images/settlein/more.png",
                  width: 16, height: 16),
              const SizedBox(width: 8),
              Text("其他功能", style: context.t12.normal),
              const Expanded(
                  child: SizedBox(
                height: 30,
              )),
              Text("$num项新功能", style: context.t11.light),
            ],
          ));
        }
      }

      return SingleChildScrollView(
        child: Column(
          children: widgets,
        ),
      );
    });
  }

  ///背景图
  Widget getTitleImage() {
    return Obx(() {
      final merchantType = _controller.chooseMerchantType.value;
      return Container(
          padding: EdgeInsets.zero,
          child: Row(
            children: [
              if (merchantType != "")
                DSImage.network(
                    "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                        merchantType +
                        "/upgrade_header.png",
                    width: 375,
                    height: 240),
              if (merchantType == "") const SizedBox(width: 375, height: 240)
            ],
          ));
    });
  }
}
