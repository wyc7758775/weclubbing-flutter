import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/uploader/uploader.dart';
import 'package:weclubbing_design/widgets/uploader/uploader_group.dart';

import 'package:weclubbing_design_example/constants/page_keys.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetUploaderExample)
class GridExample extends StatefulWidget {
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
    List<DSUploader> list = [
      DSUploader(
        bgImage: bgImage,
        type: DSUploaderType.uploading,
        schedule: "90%",
      ),
      DSUploader(
        bgImage: bgImage,
        type: DSUploaderType.failed,
      ),
      DSUploader(
        bgImage: bgImage,
        type: DSUploaderType.image,
      ),
      DSUploader(
        bgImage: bgImage,
        type: DSUploaderType.video,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Uploader 文件上传'),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width - 100,
          // color: Colors.orange,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DSUploader(
                bgImage: bgImage,
                type: DSUploaderType.uploading,
                schedule: "90%",
                size: 68,
              ),
              UploaderGroup(
                direction: Axis.horizontal,
                // max: 6,
                onTap: (index) {
                  print('print 16:29: ${list[index].bgImage}');
                },
                uploaderList: list,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
