import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/uploader/uploader.dart';

class UploaderGroup extends StatefulWidget {
  ///
  UploaderGroup({
    Key? key,
    this.direction = Axis.vertical,
    this.max = 6,
    this.size = 80,
    this.spacing = 12,
    this.runSpacing = 12,
    required this.uploaderList,
    this.onDelete,
    this.onTap,
    this.onUpload,
  }) : super(key: key);

  ///主轴方向
  Axis direction;

  /// 最大上传数量
  int? max;

  /// 尺寸
  double? size;

  /// 主轴方向控件的间隙
  double? spacing;

  /// 交叉轴方向控件的间隙
  double? runSpacing;

  /// 列表
  List<DSUploader> uploaderList;

  /// 删除
  Function(int)? onDelete;

  /// 点击事件
  Function(int)? onTap;

  /// 上传
  Function()? onUpload;

  @override
  _UploaderGroupState createState() => _UploaderGroupState();
}

class _UploaderGroupState extends State<UploaderGroup> {
  /// 无背景图时
  Widget noImage() {
    return GestureDetector(
      onTap: () {
        if (widget.onUpload != null) {
          widget.onUpload!();
        }
      },
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.broken_image_outlined,
              color: Color(0xFFABB1B8),
            ),
            SizedBox(
              height: 7,
            ),
            Text(
              "上传",
              style: TextStyle(
                color: Color(0xFFABB1B8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> list = [];
    for (var i = 0; i < widget.uploaderList.length; i++) {
      final DSUploader item = widget.uploaderList[i];
      list.add(
        DSUploader(
          bgImage: item.bgImage,
          type: item.type,
          schedule: item.schedule,
          size: widget.size,
          onDelete: () {
            if (widget.onDelete != null) {
              widget.onDelete!(i);
            }
          },
          onTap: () {
            if (widget.onTap != null) {
              widget.onTap!(i);
            }
          },
        ),
      );
    }

    List.generate(
      widget.max! - list.length,
      (index) {
        list.add(
          noImage(),
        );
      },
    );

    return Wrap(
      direction: widget.direction,
      spacing: widget.spacing!,
      runSpacing: widget.runSpacing!,
      children: list,
    );
  }
}
