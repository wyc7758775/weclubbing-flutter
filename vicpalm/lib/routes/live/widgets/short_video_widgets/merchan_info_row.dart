import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 短视频-企业头部
class LiveShortVideoMerchantInfoRowWidget extends GetView<UserController> {
  /// 构造
  const LiveShortVideoMerchantInfoRowWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _info = controller.merchantInfo;
    if (_info.id == null) {
      return const SizedBox.shrink();
    }
    final _headImg =
        _info.headimg ?? _info.bgUrls?.firstWhereOrNull((e) => e.isNotEmpty);
    const _height = 60.0;
    return Container(
      height: _height,
      margin: const EdgeInsets.all(12),
      constraints: const BoxConstraints(
        maxHeight: _height,
        minHeight: _height,
      ),
      child: Row(
        children: [
          if (_headImg != null && _headImg.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: DSImage.network(
                  _headImg,
                  width: _height,
                  height: _height,
                  fit: BoxFit.fill,
                ),
              ),
            ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _info.name ?? '',
                  style: context.t14.color_white(context).fw600,
                  maxLines: 1,
                ),
                Text(
                  '${_info.userNickname ?? ' '} | 企业管理者',
                  style: context.t12.color_white(context),
                  maxLines: 1,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
