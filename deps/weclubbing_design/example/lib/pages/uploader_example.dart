import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/uploader/uploader.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetUploaderExample)
class GridExample extends StatefulWidget {
  ///
  const GridExample({Key? key}) : super(key: key);

  @override
  _GridExampleState createState() => _GridExampleState();
}

class _GridExampleState extends State<GridExample> {
  double progress = 0;

  String bgImage = 'http://pic1.win4000.com/pic/c/cf/cdc983699c.jpg';

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<DSUploaderItem> _value = [
      DSUploaderItem(
        url: bgImage,
      ),
      DSUploaderItem(
        url: bgImage,
        isAudio: true,
      ),
      DSUploaderItem(
        url: bgImage,
        isVideo: true,
      ),
      DSUploaderItem(
        url: bgImage,
        status: DSUploaderStatus.uploading,
        progress: 0.5,
      ),
      DSUploaderItem(
        url: bgImage,
        status: DSUploaderStatus.uploading,
        progress: 0.8,
      ),
      DSUploaderItem(
        url: bgImage,
        status: DSUploaderStatus.failed,
        message: '上传失败',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Uploader 文件上传'),
      ),
      body: DSUploader(props: DSUploaderProps(value: _value)),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
