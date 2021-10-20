import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/version_update_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/version_update_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/version_update_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 版本更新
@GetXRouteGetPage(
    name: UserPageKeys.versionUpdate, binding: VersionUpdateBinding)
class VersionUpdate extends GetView<VersionUpdateController> {
  ///
  VersionUpdate({Key? key}) : super(key: key);

  /// 索引
  final index = 0.obs;

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "版本更新",
        backgroundColor: DSColors.white,
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              AspectRatio(
                aspectRatio: 315 / 145,
                child: Image.network(
                  CardCommon.longImage,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: DSColors.color_E5)),
                ),
                child: DSText(
                  data: "请选择更新版本",
                  style: TextStyle(color: DSColors.primaryColor, fontSize: 16),
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              DSTouchable(
                onPress: () {
                  index(0);
                },
                child: Container(
                  padding: const EdgeInsets.only(bottom: 12),
                  margin: const EdgeInsets.symmetric(horizontal: 70),
                  decoration: BoxDecoration(
                    border:
                        Border(bottom: BorderSide(color: DSColors.color_E5)),
                  ),
                  child: Row(
                    children: [
                      DSIcon(
                        icon: Iconfont.iconSourseOfGoods,
                        size: 20,
                        color: DSColors.black3,
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      Expanded(
                        child: DSText(
                          data: "正式版本：3.0.30",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 12),
                        ),
                      ),
                      Obx(() {
                        return Icon(
                          Icons.check_circle,
                          color: index.value == 0
                              ? DSColors.primaryColor
                              : DSColors.black9,
                          size: 20,
                        );
                      }),
                    ],
                  ),
                ),
              ),
              DSTouchable(
                onPress: () {
                  index(1);
                },
                child: Container(
                  padding: const EdgeInsets.only(bottom: 12, top: 10),
                  // ignore: prefer_const_constructors
                  margin: EdgeInsets.symmetric(horizontal: 70),
                  decoration: BoxDecoration(
                    border:
                        Border(bottom: BorderSide(color: DSColors.color_E5)),
                  ),
                  child: Row(
                    children: [
                      DSIcon(
                        icon: Iconfont.iconSourseOfGoods,
                        size: 20,
                        color: DSColors.black3,
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      Expanded(
                        child: DSText(
                          data: "体验版本：3.0.30",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 12),
                        ),
                      ),
                      Obx(() {
                        return Icon(
                          Icons.check_circle,
                          color: index.value == 1
                              ? DSColors.primaryColor
                              : DSColors.black9,
                          size: 20,
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              DSText(
                data: "当前版本3.0.30",
                style: TextStyle(color: DSColors.black9, fontSize: 12),
              ),
              const SizedBox(
                height: 80,
              ),
              DSTouchable(
                  child: Container(
                height: 40,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: DSColors.primaryColor),
                child: Center(
                  child: DSText(
                    data: "确定",
                    style: TextStyle(color: DSColors.white, fontSize: 14),
                  ),
                ),
              ))
            ],
          ),
        ));
  }
}
