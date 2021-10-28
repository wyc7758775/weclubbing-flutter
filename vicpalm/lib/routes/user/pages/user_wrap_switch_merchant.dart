import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_grid_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/user_wrap_switch_merchant_list.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/grid_title.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 切换名片企业及其对应的客户数据
class SwitchMerchant extends StatelessWidget {
  ///
  final _userBaseController = Get.put(UserController());

  ///
  final _userGripController = Get.put(UserGripController());

  ///
  SwitchMerchant({
    Key? key,
    this.onPressSwtichMerchant,
  }) : super(
          key: key,
        );

  /// 点击
  final Function? onPressSwtichMerchant;

  @override
  Widget build(BuildContext context) {
    _userBaseController.initWidgetBinding();
    return Column(
      children: [buildMerchant(context), buildClientData()],
    );
  }

  /// 名片切换信息
  Widget buildMerchant(BuildContext context) {
    return Column(
      children: [_buildDropdownMenuButton(context), buildMerchantType()],
    );
  }

  /// DSDropdownMenuButton
  Widget _buildDropdownMenuButton(BuildContext context) {
    return DSDropdownMenuTheme.merge(
        data: DSDropdownMenuThemeData(
            dropdownMenuBackgroundColor: Colors.transparent),
        child: DSDropdownMenuButton(
            dropdownMenuBuilder: (_, show) => _buildScreen(show),
            builder: (_, show) => buildMerchantTitle(show),
            activeBuilder: (_, show) => _buildTitle(show, context)));
  }

  /// 下面企业的列表
  Widget _buildScreen(void Function() show) {
    return SwitchMerchantList(
      show: show,
    );
  }

  /// 当前企业名称和二维码
  Widget buildMerchantTitle(void Function() show) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DSTouchable(
              onPress: () async {
                if (onPressSwtichMerchant != null) {
                  await onPressSwtichMerchant!(show);
                  // show();
                }
              },
              child: Row(
                children: [
                  Obx(() {
                    return DSText(
                        data: _userBaseController.currentMerchantInfo.name,
                        style: const TextStyle(fontWeight: FontWeight.w500));
                  }),
                  // const SizedBox(width: 7),
                  const Icon(Icons.arrow_drop_down_outlined,
                      color: Colors.black),
                  const SizedBox(width: 7),
                ],
              )),
          DSTouchable(
              onPress: () {},
              child: const DSIcon(
                  size: 20,
                  color: Color(0xffA2A2A2),
                  icon: Iconfont.iconWriteOff))
        ],
      ),
    );
  }

  /// 点击了切换企业之后的按钮
  Widget _buildTitle(void Function() show, BuildContext context) {
    return Column(
      children: [
        DSTouchable(
            onPress: show,
            child: Container(
              padding: const EdgeInsets.fromLTRB(32, 32, 16, 16),
              width: MediaQuery.of(context).size.width,
              color: DSColors.white,
              child: Row(
                children: [
                  Obx(() => DSText(
                      data: _userBaseController.currentMerchantInfo.name,
                      style: const TextStyle(fontWeight: FontWeight.w500))),
                  const SizedBox(width: 7),
                  const Icon(Icons.arrow_drop_down_outlined,
                      color: Colors.black),
                  const SizedBox(width: 16),
                ],
              ),
            ))
      ],
    );
  }

  /// 企业类别和入住时间
  Widget buildMerchantType() {
    return Container(
      color: DSColors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Obx(() => DSText(
              data: _userBaseController.currentMerchantInfo.tagName
                  .toString()
                  .trim(),
              type: DSTextType.subheadline)),
          const SizedBox(
            width: 16,
          ),
          Obx(
            () => DSText(
                data: _userBaseController.checkInETTime.trim(),
                type: DSTextType.subheadline),
          )
        ],
      ),
    );
  }

  /// 客户数据
  Widget buildClientData() {
    return GridHasTitle(
        title: '客户数据',
        subName: '查看所有数据',
        handlePressSubName: () {
          _userGripController.handlePress('客户数据');
        },
        isShowMarginTop: false,
        isShowTopBorder: false,
        customChildren: Obx(() => Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildClientItem(
                          titleData: '近七日新增客户(人)',
                          numberData: _userBaseController
                              .overviewData.customercount7
                              .toString(),
                          textTypeData: DSTextType.largeNumberRed),
                      buildClientItem(
                          titleData: '新增客户总数(人)',
                          numberData: _userBaseController
                              .overviewData.customernumToday
                              .toString(),
                          textTypeData: DSTextType.largeNumberBlue),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildClientItem(
                          titleData: '新增收益（元）',
                          numberData: _userBaseController
                              .overviewData.todayIncome
                              .toString(),
                          textTypeData: DSTextType.largeNumberRed),
                      buildClientItem(
                          titleData: '累计访问量（次）',
                          numberData:
                              _userBaseController.overviewData.views.toString(),
                          textTypeData: DSTextType.largeNumberBlue),
                    ],
                  ),
                ],
              ),
            )));
  }

  /// 客户数据iterm
  Widget buildClientItem(
      {required String titleData,
      required String numberData,
      required DSTextType textTypeData}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DSText(
          data: titleData.trim(),
          style: const TextStyle(
              fontSize: 13, height: 18 / 13, color: CustomTheme.black2),
        ),
        DSText(
          data: numberData.trim(),
          type: textTypeData,
        )
      ],
    );
  }
}
