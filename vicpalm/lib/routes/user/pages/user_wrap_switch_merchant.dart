import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_grid_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/grid_title.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';

/// 切换名片企业及其对应的客户数据
class SwitchMarchant extends StatelessWidget {
  /// 控制器
  final _userWrapController = Get.put(UserWrapController());

  ///
  SwitchMarchant({
    Key? key,
    this.onPressSwtichMerchant,
  }) : super(
          key: key,
        );

  /// 点击
  final Function? onPressSwtichMerchant;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16.0),
      child: Column(
        children: [buildMerchant(), buildClientData()],
      ),
    );
  }

  /// 名片切换信息
  Widget buildMerchant() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 16),
          buildMerchantTitle(),
          const SizedBox(
            height: 8,
          ),
          buildMerchantTepy()
        ],
      ),
    );
  }

  /// 当前企业名称和二维码
  Widget buildMerchantTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        DSTouchable(
            onPress: () {
              if (onPressSwtichMerchant != null) {
                onPressSwtichMerchant!();
              }
            },
            child: Row(
              children: [
                DSText(
                  data: '日鑫假日大酒店'.trim(),
                  type: DSTextType.title1,
                ),
                const SizedBox(width: 7),
                const Icon(Icons.arrow_drop_down_outlined, color: Colors.black),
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
    );
  }

  /// 企业类别和入住时间
  Widget buildMerchantTepy() {
    return Row(
      children: [
        DSText(data: '特色酒店'.trim(), type: DSTextType.subheadline),
        const SizedBox(
          width: 16,
        ),
        DSText(data: '入驻时间 2021年5月7号'.trim(), type: DSTextType.subheadline),
      ],
    );
  }

  /// 客户数据
  Widget buildClientData() {
    return GridHasTitle(
        title: '客户数据',
        subName: '查看所有数据',
        handlePressSubName: () {
          _userWrapController.handlePress('客户数据');
        },
        isShowMarginTop: false,
        isShowTopBorder: false,
        customChildren: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildClientItem(
                      titleData: '近七日新增客户(人)',
                      numberData: '30',
                      textTypeData: DSTextType.largeNumberRed),
                  buildClientItem(
                      titleData: '新增客户总数(人)',
                      numberData: '84',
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
                      numberData: '300000',
                      textTypeData: DSTextType.largeNumberRed),
                  buildClientItem(
                      titleData: '累计访问量（次）',
                      numberData: '20',
                      textTypeData: DSTextType.largeNumberBlue),
                ],
              ),
            ],
          ),
        ));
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
