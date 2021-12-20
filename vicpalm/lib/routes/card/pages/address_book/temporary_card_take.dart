import 'package:com_weclubbing_vicpalm/routes/card/bindings/temporary_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/card/bindings/temporary_card_bindings.dart';

@GetXRouteGetPage(
  name: CardPageKeys.temporaryCardAdd,
  binding: TemporaryCardBinding,
)

/// 拍名片
class TemporaryCardTakePage extends StatefulWidget {
  ///
  const TemporaryCardTakePage({Key? key}) : super(key: key);

  @override
  _TemporaryCardTakePageState createState() => _TemporaryCardTakePageState();
}

class _TemporaryCardTakePageState extends State<TemporaryCardTakePage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '拍名片',
      body: Stack(
        children: [
          CameraPicker(
            enableRecording: true,
            onlyEnableRecording: true,
            textDelegate: DefaultCameraPickerTextDelegate(),
          ),
        ],
      ),
    );
  }
}
