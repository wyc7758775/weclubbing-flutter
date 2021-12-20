import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

@GetXRouteGetPage(name: CardPageKeys.takeClerk)

///  拍名片
class BusinessTakeClerkPage extends StatefulWidget {
  ///
  const BusinessTakeClerkPage({Key? key}) : super(key: key);

  @override
  _BusinessTakeClerkPageState createState() => _BusinessTakeClerkPageState();
}

class _BusinessTakeClerkPageState extends State<BusinessTakeClerkPage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CameraPicker(
          enableRecording: true,
          onlyEnableRecording: true,
          textDelegate: DefaultCameraPickerTextDelegate(),
        ),
      ],
    );
  }
}
