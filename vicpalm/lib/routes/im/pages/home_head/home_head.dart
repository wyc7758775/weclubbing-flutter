import 'package:com_weclubbing_vicpalm/routes/sys_message/constants/sys_message_keys.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

class IMHomeHeadWidget extends StatelessWidget {
  ///
  const IMHomeHeadWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        _itemBuilder('assets/images/im/session_chatIcon.png', '系统消息', 1),
        const Divider(height: 1),
        _itemBuilder('assets/images/im/IMPermissionNotice.png', '权限消息通知', 2),
        const Divider(height: 1),
        _itemBuilder('assets/images/im/icon_radar_full01.png', '雷达通知', 3),
        const Divider(height: 1),
        _itemBuilder('assets/images/im/session_chatIcon.png', '群聊', 4),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }

  Widget _getTitle(String title) {
    return Expanded(
      child: DSText(
        type: DSTextType.title3,
        softWrap: false,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        data: title,
      ),
    );
  }

  Widget _titleContent(String title, int count) {
    return Padding(
      padding: const EdgeInsets.only(left: CustomTheme.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _getTitle(title),
              const SizedBox(width: CustomTheme.space12),
              _notIfiCationsText(count),
            ],
          ),
          DSText(
            type: DSTextType.subheadline,
            softWrap: false,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            data: '您有*条未读信息',
            style: CustomTheme.subheadline.copyWith(color: CustomTheme.gray_1),
          ),
        ],
      ),
    );
  }

  Widget _notIfiCationsText(int count) {
    return Container(
      width: 20,
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: Colors.red),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          DSText(
            data: '$count',
            style: const TextStyle(color: Colors.white, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _imageLeft(String iconData) {
    return Container(
      width: 48,
      height: 60,
      decoration: BoxDecoration(
        // color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 4,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: DSImage.asset(
        iconData,
        width: 40,
        height: 40,
      ),
    );
  }

  Widget _itemBuilder(String iconData, String title, int index) {
    return DSCell(
      leftIconWidget: _imageLeft(iconData),
      titleWidget: _titleContent(title, index),
      onPress: () => onHandlePress(index),
    );
  }

  void onHandlePress(int index) {
    if (index == 1) {
      Get.toNamed<dynamic>(SysMessagePageKeys.sysMsglistPage);
    } else if (index == 2) {
    } else if (index == 3) {
    } else if (index == 4) {
      Get.toNamed<dynamic>(
        IMPageKeys.imChatGroupsList,
      );
    }
    print('onTapCancel' '$index');
  }
}
