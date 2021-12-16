import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/avatar_preview/avatar_preview.dart';
import 'package:flutter/material.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

/// 切换企业的列表
class SwitchMerchantList extends StatefulWidget {
  /// 关闭切换企业列表
  late void Function() show;

  /// 初始化
  SwitchMerchantList({Key? key, required this.show}) : super(key: key);

  @override
  _SwitchMerchantListState createState() => _SwitchMerchantListState();
}

class _SwitchMerchantListState extends State<SwitchMerchantList> {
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
    return Obx(() => SizedBox(
          child: Row(
            children: [
              const SizedBox(
                width: 16,
              ),
              DSTagTheme(
                data: DSTagThemeData(
                    color: _userController.currentMerchantLevel == '高级管理'
                        ? const Color(0xffE0EFFF)
                        : DSColors.black12,
                    titleStyle: TextStyle(
                        color: _userController.currentMerchantLevel == '高级管理'
                            ? DSColors.primaryColor
                            : DSColors.color_27292B)),
                child: DSTag(
                  title: '高级管理',
                  isFold: false,
                  click: () {
                    _userController.changeCurrentMerchantLevel('高级管理');
                  },
                ),
              ),
              const SizedBox(
                width: 16,
              ),
              DSTagTheme(
                  data: DSTagThemeData(
                      color: _userController.currentMerchantLevel == '普通管理'
                          ? const Color(0xffE0EFFF)
                          : DSColors.black12,
                      titleStyle: TextStyle(
                          color: _userController.currentMerchantLevel == '普通管理'
                              ? DSColors.primaryColor
                              : DSColors.color_27292B)),
                  child: DSTag(
                      title: '普通管理',
                      isFold: false,
                      click: () {
                        _userController.changeCurrentMerchantLevel('普通管理');
                      })),
            ],
          ),
        ));
  }

  /// 企业列表
  Widget _buildMerchantList() {
    return Obx(() => Expanded(
            child: SizeCacheWidget(
                child: ListView.separated(
          itemBuilder: (item, index) => FrameSeparateWidget(
            index: index,
            placeHolder: Container(
              color: DSColors.white,
              height: 72.0,
            ),
            child: _buildMerchantItem(index),
          ),
          itemCount: _userController
                  .filterMerchantList[_userController.currentMerchantLevel]
                  ?.length ??
              0,
          separatorBuilder: (BuildContext context, int index) {
            return const Divider();
          },
        ))));
  }

  /// 企业展示iterm∆
  Widget _buildMerchantItem(int index) {
    UserInfoResponseDataMerchants? item;
    if (_userController.filterMerchantList[_userController.currentMerchantLevel]
            ?[index] !=
        null) {
      item = _userController
              .filterMerchantList[_userController.currentMerchantLevel]?[index]
          as UserInfoResponseDataMerchants;
    }
    return DSTouchable(
        onPress: () {
          _userController.changeMerchant(item);
          widget.show();
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              AvatarPreview(
                src: item?.headimg,
                width: 40,
                height: 40,
              ),
              const SizedBox(
                width: 8,
              ),
              SizedBox(
                height: 40,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DSText(
                      data: item?.name ?? '**',
                    ),
                    if (item?.permission != 0)
                      DSText(
                        style: TextStyle(color: DSColors.black9),
                        data: '拥有该企业${item?.permission}项权限',
                      )
                    else
                      const SizedBox()
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
