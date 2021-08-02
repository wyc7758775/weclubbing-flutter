import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/profile_image.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

/// 切换企业的列表
class SwitchMerchantList extends StatelessWidget {
  /// 初始化
  SwitchMerchantList({
    Key? key,
  }) : super(key: key);

  ///
  final _userController = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 400, minHeight: 100),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
      child: Column(
        children: [
          const SizedBox(
            height: 8,
          ),
          _buildMerchantTypeByShelf(),
          _buildMerchantList()
        ],
      ),
    );
  }

  /// 高级管理 - 普通管理
  Widget _buildMerchantTypeByShelf() {
    return Container(
      child: Row(
        children: [
          const SizedBox(
            width: 16,
          ),
          DSTagTheme(
              data: DSTagThemeData(
                  color: const Color(0xffE0EFFF),
                  titleStyle: TextStyle(color: DSColors.primaryColor)),
              child: DSTag(title: '高级管理', isFold: false)),
          const SizedBox(
            width: 16,
          ),
          DSTagTheme(
              data: DSTagThemeData(
                  color: DSColors.black12,
                  titleStyle: TextStyle(color: DSColors.color_27292B)),
              child: DSTag(title: '普通管理', isFold: false)),
        ],
      ),
    );
  }

  /// 企业列表
  Widget _buildMerchantList() {
    return Expanded(
        child: ListView.separated(
      itemBuilder: (BuildContext context, int index) {
        return _buildMerchantItem();
      },
      itemCount: 50,
      separatorBuilder: (BuildContext context, int index) {
        return const Divider();
      },
    ));
  }

  /// 企业展示iterm∆
  Widget _buildMerchantItem() {
    return DSTouchable(
        onPress: () {},
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const ProfileImage(
                'https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg',
                // _userController.currentMerchantInfo.headimg,
                width: 40,
                height: 40,
              ),
              const SizedBox(
                width: 8,
              ),
              Container(
                height: 40,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DSText(
                      data: _userController.currentMerchantInfo.name,
                    ),
                    DSText(
                      style: TextStyle(color: DSColors.black9),
                      data: '拥有该企业5项权限',
                    )
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
