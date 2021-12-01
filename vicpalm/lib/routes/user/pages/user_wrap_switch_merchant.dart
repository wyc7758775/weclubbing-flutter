import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_grid_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/user_wrap_switch_merchant_list.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/grid_title.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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
    return Container(
      decoration: BoxDecoration(
          color: context.color_white, borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.hardEdge,
      margin: EdgeInsets.only(
          left: context.wbSize.s16,
          right: context.wbSize.s16,
          top: context.wbSize.s16),
      child: Column(
        children: [
          buildMerchant(context),
          Obx(() {
            if (_userBaseController.isShowUserTabPermission()) {
              return buildPermissionEnter(context);
            }
            return Container();
          }),
          Obx(() {
            if (_userBaseController.isShowUserTabClientData()) {
              return buildClientData(context);
            }
            return Container(
              width: MediaQuery.of(context).size.width - 32,
              height: context.wbSize.s12,
              decoration: BoxDecoration(
                color: context.color_white,
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(16)),
              ),
            );
          }),
        ],
      ),
    );
  }

  ///权限入口
  Widget buildPermissionEnter(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width - 32,
      color: context.color_white,
      padding: EdgeInsets.only(top: context.wbSize.s12),
      child: DSTouchable(
        child: Stack(
          children: [
            DSImage.asset(
                'assets/images/user/user_tab_page/permission_enter.png',
                width: 335,
                height: 44),
            const SizedBox(height: 12),
            Positioned(
              left: 68,
              child: Container(
                height: 44,
                alignment: Alignment.centerLeft,
                child: Text("该企业的分管权限",
                    style: context.t14.fw600.color_white(context)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 升级企业
  Widget buildUpgradeMerchant(BuildContext context) {
    return Obx(() {
      if (_userBaseController.isShowUserTabMerchantUpgrade()) {
        return Container(
          width: MediaQuery.of(context).size.width - 32,
          color: context.color_white,
          padding: EdgeInsets.symmetric(vertical: context.wbSize.s12),
          child: DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(SettlePageKeys.settleInUpgrade,
                  parameters: {});
            },
            child: Column(
              children: [
                DSImage.asset(
                    'assets/images/user/user_tab_page/icon_locking.png',
                    width: 24,
                    height: 24),
                const SizedBox(height: 10),
                Text("升级您的店铺，解锁更多新功能哦~",
                    style: context.t14.color_27292b(context)),
              ],
            ),
          ),
        );
      }

      return Container();
    });
  }

  /// 名片切换信息
  Widget buildMerchant(BuildContext context) {
    return Column(
      children: [
        _buildDropdownMenuButton(context),
        buildMerchantType(context),
        buildUpgradeMerchant(context)
      ],
    );
  }

  /// DSDropdownMenuButton
  Widget _buildDropdownMenuButton(BuildContext context) {
    return DSDropdownMenuTheme.merge(
        data: DSDropdownMenuThemeData(
            dropdownMenuBackgroundColor: Colors.transparent),
        child: DSDropdownMenuButton(
            dropdownMenuBuilder: (_, show) => _buildScreen(show),
            builder: (_, show) => buildMerchantTitle(context, show),
            activeBuilder: (_, show) => _buildTitle(show, context)));
  }

  /// 下面企业的列表
  Widget _buildScreen(void Function() show) {
    return SwitchMerchantList(
      show: show,
    );
  }

  /// 当前企业名称
  Widget buildMerchantTitle(BuildContext context, void Function() show) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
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
                        return Text(
                            _userBaseController.currentMerchantInfo.name ?? "",
                            style: context.t14.color_27292b(context));
                      }),
                      // const SizedBox(width: 7),
                      const Icon(Icons.arrow_drop_down_outlined,
                          color: Colors.black),
                      const SizedBox(width: 7),
                    ],
                  )),
              // if (_userBaseController.currentMerchantInfo.role != null &&
              //     (_userBaseController.currentMerchantInfo.role ==
              //             'clerk_normal' ||
              //         _userBaseController.currentMerchantInfo.role ==
              //             'clerk_manager'))
              //   Positioned(
              //     right: 0,
              //     top: 0,
              //     child: DSImage.network(
              //       "https://weclubbing.oss-cn-shenzhen.aliyuncs.com/upload/temp/2021/11/15/20/11/56/99_5G1375.png",
              //       height: 18,
              //     ),
              //   )
            ],
          ),
        ),
        //右上角企业类型/合伙人类型图标
        Obx(() {
          if (_userBaseController.currentMerchantInfo.status != null &&
              _userBaseController.currentMerchantInfo.status == 2) {
            return Container();
          }
          if (_userBaseController.isMine() &&
              _userBaseController.currentMerchantInfo.merchantType != null) {
            return Positioned(
              right: 0,
              top: 0,
              child: DSImage.network(
                "https://oss.vicpalm.com/static/weclubbing/checkin/img/${_userBaseController.currentMerchantInfo.merchantType}/icon.png",
                height: 18,
              ),
            );
          }
          return Container();
        }),
      ],
    );
  }

  /// 点击了切换企业之后的按钮
  Widget _buildTitle(void Function() show, BuildContext context) {
    return Column(
      children: [
        DSTouchable(
            onPress: show,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 0, 0),
              width: MediaQuery.of(context).size.width,
              color: DSColors.white,
              child: Row(
                children: [
                  Obx(() => Text(
                      _userBaseController.currentMerchantInfo.name ?? "",
                      style: context.t14.color_27292b(context))),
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

  /// 企业类别和入住时间和二维码
  Widget buildMerchantType(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Obx(() {
            if (!_userBaseController.isShowUserTabMerchantType()) {
              return Container();
            }
            String checkInETTime = "";
            if (_userBaseController.currentMerchantInfo.checkInET != null ||
                _userBaseController.currentMerchantInfo.checkInST != null) {
              int? checkInET =
                  _userBaseController.currentMerchantInfo.checkInET;
              int? checkInST =
                  _userBaseController.currentMerchantInfo.checkInST;

              final String timerTypeText =
                  checkInET != null ? '到期时间：' : '入驻时间：';

              String finalText = '${timerTypeText}xxx年x月x日';
              final int? noEmptyTime = checkInET ?? checkInST;
              final DateTime timeText =
                  DateTime.fromMillisecondsSinceEpoch(noEmptyTime!);
              finalText =
                  '$timerTypeText${'${timeText.year.toString()}年${timeText.month.toString().padLeft(2, '0')}月${timeText.day.toString().padLeft(2, '0')}日'}';
              checkInETTime = finalText;
            }
            return Expanded(
              child: Row(
                children: [
                  Text(_userBaseController.currentMerchantInfo.tagName ?? "",
                      style: context.t12.color_abb1b8(context)),
                  const SizedBox(
                    width: 8,
                  ),
                  Container(
                    color: context.color_abb1b8,
                    width: 1,
                    height: 8,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Text(checkInETTime, style: context.t12.color_abb1b8(context))
                ],
              ),
            );
          }),
          Obx(() {
            if (!_userBaseController.isShowUserTabQrCode()) {
              return Container();
            }
            return DSTouchable(
                onPress: () {},
                child: const DSIcon(
                    size: 16,
                    color: Color(0xffA2A2A2),
                    icon: Iconfont.iconWriteOff));
          }),
        ],
      ),
    );
  }

  /// 客户数据
  Widget buildClientData(BuildContext context) {
    return GridHasTitle(
        title: '客户数据',
        subName: '查看所有数据',
        handlePressSubName: () {
          _userGripController.handlePress('客户数据');
        },
        isShowMarginTop: false,
        isShowTopBorder: false,
        customChildren: Obx(() => Container(
              padding: EdgeInsets.only(
                  left: context.wbSize.s16,
                  right: context.wbSize.s16,
                  top: context.wbSize.s12),
              child: Column(
                children: [
                  Row(
                    children: [
                      buildClientItem(
                          titleData: '近七日新增客户(人)',
                          numberData:
                              "${_userBaseController.overviewData.customercount7 ?? 0}",
                          textTypeData: DSTextType.largeNumberRed),
                      buildClientItem(
                          titleData: '新增客户总数(人)',
                          numberData:
                              "${_userBaseController.overviewData.customernumToday ?? 0}",
                          textTypeData: DSTextType.largeNumberBlue),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      buildClientItem(
                          titleData: '新增收益（元）',
                          numberData:
                              "${_userBaseController.overviewData.todayIncome ?? 0}",
                          textTypeData: DSTextType.largeNumberRed),
                      buildClientItem(
                          titleData: '累计访问量（次）',
                          numberData:
                              "${_userBaseController.overviewData.views ?? 0}",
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
    return Expanded(
      child: Column(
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
      ),
    );
  }
}
