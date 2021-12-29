import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/img_and_video_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/12/28 17:14
/// 说明: 视频介绍
class VideoBasicPage extends StatefulWidget {
  /// 视频介绍
  const VideoBasicPage({
    this.title = "视频介绍",
    Key? key,
  }) : super(key: key);

  /// 标题
  final String title;

  @override
  _VideoBasicPageState createState() => _VideoBasicPageState();
}

class _VideoBasicPageState extends State<VideoBasicPage>
    with KeepAliveParentDataMixin {
  final _editCardController = Get.find<EditCardController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleView(
          text: widget.title,
        ),
        Text(
          "视频长度不能小于5秒或者大于5分钟",
          style: context.t13,
        ),
        Obx(() {
          return Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),
            child: DSFilePicker(
              fileType: FileType.video,
              cellWidth: 100,
              addBuilder: (BuildContext context, Size size, Function action) {
                return DSTouchable(
                  onPress: () {
                    action();
                  },
                  child: const ImgAndVideoPage(type: "video"),
                );
              },
              fileList: _editCardController.videoUrl.isEmpty
                  ? []
                  : [_editCardController.videoUrl],
              callBack: (value) {
                _editCardController.videoUploadList = value;

                if ((value[0].url ?? "").isNotEmpty) {
                  _editCardController.videoUrl = value[0].url!;
                }
                // _editCardController.videoUrl = value[0];
              },
              delBack: (index, path) {
                _editCardController.videoUrl = "";
                _editCardController.videoUploadList = [];
              },
            ),
          );
        }),
      ],
    );
  }

  @override
  void detach() {}

  @override
  bool get keptAlive => true;
}
