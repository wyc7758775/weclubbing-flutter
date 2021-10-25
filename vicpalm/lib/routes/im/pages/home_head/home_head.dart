import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';

class IMHomeHeadWidget extends StatelessWidget {
  ///
  const IMHomeHeadWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const <Widget>[
        _SettingItem(
          iconData: 'assets/images/im/system_informs.png',
          iconColor: Colors.blue,
          title: '系统消息',
          suffix: _NotificationsText(
            text: '2',
          ),
        ),
        Divider(height: 1),
        _SettingItem(
          iconData: 'assets/images/im/IMPermissionNotice.png',
          iconColor: Colors.blue,
          title: '权限消息通知',
          suffix: _NotificationsText(
            text: '5',
          ),
        ),
        Divider(height: 1),
        _SettingItem(
          iconData: 'assets/images/im/icon_radar_full01.png',
          iconColor: Colors.blue,
          title: '雷达通知',
          suffix: _NotificationsText(
            text: '99',
          ),
        ),
        Divider(height: 1),
        _SettingItem(
          iconData: 'assets/images/im/session_chatIcon.png',
          iconColor: Colors.blue,
          title: '群聊',
          suffix: _NotificationsText(
            text: '88',
          ),
        ),
        Divider(height: 1),
      ],
    );
  }
}

class _SettingItem extends StatelessWidget {
  const _SettingItem(
      {required this.iconData,
      required this.iconColor,
      required this.title,
      required this.suffix});

  final String iconData;
  final Color iconColor;
  final String title;
  final Widget suffix;

  @override
  Widget build(BuildContext context) {
    // return SizedBox(
    //   height: 80,
    //   child: Row(
    //     children: <Widget>[
    //       const SizedBox(
    //         width: 30,
    //       ),
    //       Icon(
    //         iconData,
    //         color: iconColor,
    //       ),
    //       const SizedBox(
    //         width: 30,
    //       ),
    //       Expanded(
    //         child: Text(title),
    //       ),
    //       suffix,
    //       const SizedBox(
    //         width: 15,
    //       ),
    //     ],
    //   ),
    // );
    return DSTouchable(
      onPress: () {
        print('onPressed111');
      },
      child: Center(
        child: SizedBox(
          height: 80,
          child: SizedBox(
            height: 80,
            child: Row(
              children: <Widget>[
                const SizedBox(
                  width: 16,
                ),
                DSImage.asset(
                  iconData,
                  width: 40,
                  height: 40,
                ),
                const SizedBox(
                  width: 16,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DSText(
                          data: title,
                          style: const TextStyle(
                              color: Colors.black, fontSize: 16)),
                      const SizedBox(
                        height: 4,
                      ),
                      DSText(
                          data: title,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                suffix,
                const SizedBox(
                  width: 15,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationsText extends StatelessWidget {
  final String text;

  const _NotificationsText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(50)),
          color: Colors.red),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

class _Suffix extends StatelessWidget {
  final String text;

  const _Suffix({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(color: Colors.grey.withOpacity(.5), fontSize: 12),
    );
  }
}
