import 'package:com_weclubbing_vicpalm/routes/check_in/constants/constants_keys.dart';
import 'package:flutter/cupertino.dart';

///
class ProcessImage extends StatelessWidget {

  /// 构造
  const ProcessImage(
      {Key? key,
        this.checkInType,
        })
      : super(key: key);

  /// 入驻类型
  final String? checkInType;

  @override
  Widget build(BuildContext context) {
    Image image = Image.asset('assets/images/merchant_check_in_process_bg.png', width: 359, height:176);
    if (checkInType == CheckInConstantsKeys.channelType) {
      image = Image.asset('assets/images/channel_check_in_process_bg.png', width: 359, height:176);
    }else if (checkInType == CheckInConstantsKeys.officeType) {
      image = Image.asset('assets/images/office_check_in_process_bg.png', width: 359, height:176);
    }else if (checkInType == CheckInConstantsKeys.ultimateType) {
      image = Image.asset('assets/images/ultimate_check_in_process_bg.png', width: 359, height:176);
    }else if (checkInType == CheckInConstantsKeys.mainStoreType || checkInType == CheckInConstantsKeys.branchStoreType) {
      image = Image.asset('assets/images/main_store_check_in_process_bg.png', width: 359, height:176);
    }

    return Padding(
        padding: const EdgeInsets.only(left: 8, top: 12),
        child: image,
    );
  }
}
