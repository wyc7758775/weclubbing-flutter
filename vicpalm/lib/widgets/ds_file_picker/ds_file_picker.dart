import 'dart:math';
import 'dart:ui';

import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_thumbnail/video_thumbnail.dart' as thumbnail;
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'ds_photo_view.dart';

/// 选择器文件类型
enum FileType {
  /// 这个文件类型说明打开选图时，可以选择一个视频或者多个图片,如果初始值给出的路径为了判断是否是视频，只能识别常用的mp4,3gp,avi,mov,rmvb,rm,flv,mov,mepg,wmv,mkv,mkv格式
  media,

  /// 图片
  image,

  /// 视频
  video,

  /// 录音
  sound,

  /// 其他
  file
}

/// 组件类型
enum WidgetType {
  /// 选择后不上传
  loc,

  /// 选择后上传阿里云
  net,
}

/// 上传类型
enum PickerType {
  /// 拍照
  camera,

  /// 相册
  gallery,

  /// 全部
  all,
}

/// 文件选择组件
class DSFilePicker extends StatefulWidget {
  ///
  const DSFilePicker({
    Key? key,
    this.type = WidgetType.net,
    this.fileList = const <String>[],
    this.fileType = FileType.image,
    this.max = 1,
    this.column = 3,
    this.cellRatio = 1,
    this.cellHeight,
    this.cellWidth,
    this.rowSpacing = 10,
    this.columnSpacing = 10,
    this.showAddView = true,
    this.pickerType = PickerType.all,
    this.itemBuilder,
    this.callBack,
    this.delBack,
    this.addBuilder,
    this.itemClick,
  }) : super(key: key);

  /// 初始化文件列表(可本地，可网络，只能同时一种)
  final List<String> fileList;

  /// 组件类型，loc，选择后不上传，net，选择后上传阿里云
  final WidgetType type;

  /// 文件类型
  final FileType fileType;

  /// 上传最大数量
  final int max;

  /// 列
  final int column;

  /// item宽
  final double? cellWidth;

  /// item高
  final double? cellHeight;

  /// 行间距
  final double rowSpacing;

  /// 列间距
  final double columnSpacing;

  /// 方块横纵比
  final double cellRatio;

  /// 是否能添加图片
  final bool showAddView;

  /// 选择渠道(只有文件类型为图片或者视频时生效)
  final PickerType pickerType;

  /// 自定义选择后UI
  final Widget Function(
      BuildContext context, int index, FileInfo info, Size size)? itemBuilder;

  /// 自定义添加按钮
  final Widget Function(BuildContext context, Size size, Function action)?
      addBuilder;

  /// 选择回调，若组件类型type
  final Function(List<FileInfo> fileList)? callBack;

  /// 点击选择Item回调
  final Function(int index, FileInfo info)? itemClick;

  /// 删除回调
  final Function(int index, String path)? delBack;

  @override
  _DSFilePickerState createState() => _DSFilePickerState();
}

class _DSFilePickerState extends State<DSFilePicker> {
  double cellWidth = 0;
  double cellHeight = 0;

  final fileList = <FileInfo>[].obs;

  void initFile() async {
    for (final item in widget.fileList) {
      String? url;
      String? path;
      if (item.startsWith("http")) {
        url = item;
      } else {
        path = item;
      }
      final fileInfo = FileInfo(state: 0, url: url, path: path);
      fileList.add(fileInfo);

      String? thumbnail;
      if (checkVideo(item)) {
        thumbnail = Util.getVideoShotImg(item, 1);
        // thumbnail = await getThumbnail(item);
        fileInfo.thumbnailImage = thumbnail;
      } else {}
    }
  }

  @override
  Widget build(BuildContext context) {
    fileList.clear();

    initFile();

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (widget.cellWidth != null) {
          cellWidth = widget.cellWidth!;
        } else {
          cellWidth = (constraints.maxWidth -
                  (widget.column - 1) * widget.columnSpacing) /
              widget.column;
        }
        if (widget.cellHeight != null) {
          cellHeight = widget.cellHeight!;
        } else {
          cellHeight = cellWidth * widget.cellRatio;
        }

        return Row(
          children: [
            Expanded(
              child: getContent(),
            )
          ],
        );

        // return getGridView();
      },
    );
  }

  Widget getGridView() {
    return Obx(() {
      int count =
          fileList.length < widget.max ? fileList.length + 1 : fileList.length;
      return GridView.builder(
        itemCount: count,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: widget.columnSpacing,
          crossAxisSpacing: widget.rowSpacing,
          crossAxisCount: widget.column,
          childAspectRatio: widget.cellRatio,
        ),
        itemBuilder: (BuildContext context, int index) {
          if (fileList.length < widget.max && index == fileList.length) {
            if (widget.showAddView) {
              return getAddView();
            }else{
              return Container();
            }
          } else {
            final item = fileList[index];
            return Container(
              width: cellWidth,
              height: cellHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: DSColors.white,
              ),
              child: Stack(
                children: [
                  if (widget.itemBuilder != null)
                    widget.itemBuilder!(
                        context, index, item, Size(cellWidth, cellHeight))
                  else
                    getFileView(index, item),
                  if (item.state != 0) getItemMask(item),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: DSTouchable(
                      child: Container(
                        width: 25,
                        height: 25,
                        decoration: BoxDecoration(
                            color: DSColors.black.withOpacity(0.3),
                            borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(8),
                                bottomLeft: Radius.circular(8))),
                        child: Center(
                          child: Icon(
                            Icons.close,
                            size: 15,
                            color: DSColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        },
      );
    });
  }

  Widget getContent() {
    return Obx(() {
      List<Widget> list = [];
      for (int i = 0; i < fileList.length; i++) {
        list.add(Obx(() {
          final item = fileList[i];
          return Container(
            width: cellWidth,
            height: cellHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: DSColors.white,
            ),
            child: Stack(
              children: [
                if (widget.itemBuilder != null)
                  widget.itemBuilder!(
                      context, i, item, Size(cellWidth, cellHeight))
                else
                  getFileView(i, item),
                if (item.state != 0) getItemMask(item),
                Positioned(
                  top: 0,
                  right: 0,
                  child: DSTouchable(
                    onPress: () {
                      if (widget.delBack != null) {
                        widget.delBack!(i, item.url ?? item.path ?? "");
                      }
                      fileList.remove(item);
                      if (item.uploadId != null) {
                        AliyunController().cancel(item.uploadId!);
                      }
                    },
                    child: Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                          color: DSColors.black.withOpacity(0.3),
                          borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(8),
                              bottomLeft: Radius.circular(8))),
                      child: Center(
                        child: Icon(
                          Icons.close,
                          size: 15,
                          color: DSColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }));
      }

      if (fileList.length < widget.max) {
        if (fileList.isNotEmpty && fileList[0].type == "video") {
        } else if (widget.showAddView) {
          list.add(getAddView());
        }
      }

      return Wrap(
        spacing: widget.columnSpacing,
        runSpacing: widget.rowSpacing,
        children: list,
      );
    });
  }

  Widget getFileView(int index, FileInfo item) {
    if (widget.fileType == FileType.image ||
        widget.fileType == FileType.video ||
        widget.fileType == FileType.media) {
      return DSTouchable(
        onPress: () {
          if (widget.itemClick != null) {
            widget.itemClick!(index, item);
            return;
          }

          if (item.thumbnailImage == null) {
            List<String> imageList = [];
            for (final info in fileList) {
              imageList.add(info.path ?? info.url!);
            }
            Get.dialog<dynamic>(
              DSPhotoView(index: index, images: imageList),
            );
          }
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            width: cellWidth,
            height: cellHeight,
            child: Stack(
              children: [
                item.thumbnailImage != null
                    ? item.thumbnailImage!.startsWith("http")
                        ? Image.network(
                            item.thumbnailImage!,
                            width: cellWidth,
                            height: cellHeight,
                            fit: BoxFit.cover,
                          )
                        : Image.file(
                            File(item.thumbnailImage!),
                            width: cellWidth,
                            height: cellHeight,
                            fit: BoxFit.cover,
                          )
                    : item.url != null
                        ? Image.network(
                            item.url!,
                            width: cellWidth,
                            height: cellHeight,
                            fit: BoxFit.cover,
                          )
                        : Image.file(
                            File(item.path!),
                            width: cellWidth,
                            height: cellHeight,
                            fit: BoxFit.cover,
                          ),
                if (item.thumbnailImage != null && item.state == 0)
                  Center(
                    child: Icon(
                      Icons.play_circle_outline,
                      size: min(cellWidth, cellHeight) / 4,
                      color: DSColors.white,
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    } else {
      return Icon(
        Icons.file_copy_outlined,
        size: min(cellWidth, cellHeight) / 4,
        color: DSColors.black9,
      );
    }
  }

  Widget getItemMask(FileInfo item) {
    return DSTouchable(
      onPress: () {
        if (item.state == 2) {
          upload(item, item.path!);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: DSColors.black.withOpacity(0.2),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (item.state == 1)
                CircularProgressIndicator(
                  value: (item.progress ?? 0) / 100,
                  valueColor: AlwaysStoppedAnimation<Color>(DSColors.white),
                  backgroundColor: DSColors.black.withOpacity(0.2),
                  strokeWidth: 2,
                ),
              if (item.state == 1)
                Text(
                  "${(item.progress ?? 0).toStringAsFixed(2)}%",
                  style: TextStyle(color: DSColors.white, fontSize: 12),
                ),
              if (item.state == 2)
                Icon(
                  Icons.error_outline,
                  size: min(cellWidth, cellHeight) / 4,
                  color: DSColors.white,
                ),
              if (item.state == 2)
                Text(
                  "上传失败",
                  style: TextStyle(color: DSColors.white, fontSize: 12),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getAddView() {
    if (widget.addBuilder != null) {
      return widget.addBuilder!(
        context,
        Size(cellWidth, cellHeight),
        _action,
      );
    }
    String title = widget.fileType == FileType.image
        ? "上传图片"
        : widget.fileType == FileType.video
            ? "上传视频"
            : widget.fileType == FileType.sound
                ? "上传录音"
                : "上传文件";
    return DSTouchable(
      onPress: _action,
      child: Container(
        width: cellWidth,
        height: cellHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: DSColors.white,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.image_outlined,
                size: min(cellWidth, cellHeight) / 4,
                color: DSColors.black9,
              ),
              const SizedBox(height: 5),
              Text(title,
                  style: TextStyle(fontSize: 14, color: DSColors.black9)),
            ],
          ),
        ),
      ),
    );
  }

  void _action() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      Permission.storage,
    ].request();

    if (statuses[Permission.camera] == PermissionStatus.granted &&
        statuses[Permission.storage] == PermissionStatus.granted) {
      if (widget.fileType == FileType.sound) {
        _pickAudio();
      } else if (widget.fileType == FileType.file) {
        _pickFile();
      } else {
        Get.bottomSheet<dynamic>(Container(
          height: (widget.pickerType == PickerType.all ? 45 * 3 : 45 * 2) +
              MediaQueryData.fromWindow(window).padding.bottom,
          padding: EdgeInsets.only(
              bottom: MediaQueryData.fromWindow(window).padding.bottom),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            color: DSColors.white,
          ),
          child: Column(
            children: [
              if (widget.pickerType == PickerType.camera ||
                  widget.pickerType == PickerType.all)
                DSTouchable(
                    onPress: _pickerCamera,
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(color: DSColors.color_E5))),
                      child: Center(
                        child: Text(
                          "拍摄",
                          style: TextStyle(color: DSColors.black3),
                        ),
                      ),
                    )),
              if (widget.pickerType == PickerType.gallery ||
                  widget.pickerType == PickerType.all)
                DSTouchable(
                    onPress: _pickerGallery,
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(color: DSColors.color_E5))),
                      child: Center(
                        child: Text("相册",
                            style: TextStyle(color: DSColors.black3)),
                      ),
                    )),
              DSTouchable(
                  onPress: () {
                    Navigator.pop(context);
                  },
                  child: SizedBox(
                    height: 45,
                    child: Center(
                      child:
                          Text("取消", style: TextStyle(color: DSColors.black3)),
                    ),
                  )),
            ],
          ),
        ));
      }
    }
  }

  ///
  void _pickAudio() async {
    final List<AssetEntity>? assets = await AssetPicker.pickAssets(
      context,
      maxAssets: widget.max - fileList.length,
      requestType: RequestType.audio,
    );

    uploadFile(assets ?? <AssetEntity>[]);
  }

  ///
  void _pickFile() async {
    final List<AssetEntity>? assets = await AssetPicker.pickAssets(
      context,
      maxAssets: widget.max - fileList.length,
      requestType: RequestType.all,
    );

    uploadFile(assets ?? <AssetEntity>[]);
  }

  ///
  void _pickerCamera() async {
    Navigator.pop(context);
    AssetEntity? entity;
    if (widget.fileType == FileType.video) {
      entity = await CameraPicker.pickFromCamera(
        context,
        enableRecording: true,
        onlyEnableRecording: true,
      );
      if (entity?.type != AssetType.video) {
        DSToast.show(text: "请拍摄视频");
        return;
      }
    } else {
      entity = await CameraPicker.pickFromCamera(context);
    }

    if (entity != null) {
      uploadFile([entity]);
    }
  }

  ///
  void _pickerGallery() async {
    Navigator.pop(context);
    var type = RequestType.all;
    if (widget.fileType == FileType.media) {
      for (final temp in fileList) {
        if (temp.type == "image") {
          type = RequestType.image;
        }
      }
    } else if (widget.fileType == FileType.image) {
      type = RequestType.image;
    } else if (widget.fileType == FileType.video) {
      type = RequestType.video;
    }
    final List<AssetEntity>? assets = await AssetPicker.pickAssets(
      context,
      maxAssets: widget.max - fileList.length,
      requestType: type,
      // specialPickerType: widget.fileType != FileType.image
      //     ? SpecialPickerType.wechatMoment
      //     : SpecialPickerType.noPreview,
    );

    uploadFile(assets ?? <AssetEntity>[]);
  }

  void uploadFile(List<AssetEntity> assets) async {
    for (final element in assets) {
      final file = await element.file;
      if (file != null) {
        /*
        await AliyunController.initBase();
        AliyunController.uploadFile(
            file: file,
            callback: (CancelToken url) {},
            onSendProgress: (int count, int data) {});

         */

        final info = FileInfo(state: 0);
        if ((element.mimeType ?? "").startsWith("video") ||
            checkVideo(file.path) ||
            element.type == AssetType.video) {
          info.thumbnailImage = await getThumbnail(file.path);
          info.type = "video";
        } else if ((element.mimeType ?? "").startsWith("image") ||
            checkImage(file.path) ||
            element.type == AssetType.image) {
          info.type = "image";
        }
        if (widget.type == WidgetType.net) {
          upload(info, file.path);
        }
        info.path = file.path;
        fileList.add(info);
        if (widget.callBack != null) {
          widget.callBack!(fileList);
        }
      }
    }
  }

  void upload(FileInfo info, String path) {
    AliyunController().upload(
        path,
        AliyunListener(onCreate: (String taskId) {
          info.uploadId = taskId;
        }, onProgress: (String uploadId, int done, int total) {
          for (final temp in fileList) {
            if (temp.uploadId == uploadId) {
              temp.state = 1;
              temp.progress = done.toDouble() / total.toDouble() * 100;
              fileList.refresh();
              // if (widget.callBack != null) {
              //   widget.callBack!(fileList);
              // }
            }
          }
        }, onSuccess: (String uploadId, String url, String objectKey) {
          for (final temp in fileList) {
            if (temp.uploadId == uploadId) {
              temp.state = 0;
              temp.url = url;
              fileList.refresh();
              if (widget.callBack != null) {
                widget.callBack!(fileList);
              }
            }
          }
        }, onError: (String uploadId, String error) {
          for (final temp in fileList) {
            if (temp.uploadId == uploadId) {
              temp.state = 2;
              fileList.refresh();
              if (widget.callBack != null) {
                widget.callBack!(fileList);
              }
            }
          }
        }));
  }

  Future<String?> getThumbnail(String path) async {
    final thumbnailImage = await thumbnail.VideoThumbnail.thumbnailFile(
      video: path,
      thumbnailPath: (await getTemporaryDirectory()).path,
      imageFormat: thumbnail.ImageFormat.PNG,
      quality: 100,
    );

    return thumbnailImage;
  }

  bool checkVideo(String path) {
    String temp = path.split(".")[path.split(".").length - 1];
    bool result = false;
    if (temp == "mp4" ||
        temp == "MP4" ||
        temp == "3gp" ||
        temp == "3GP" ||
        temp == "avi" ||
        temp == "AVI" ||
        temp == "mov" ||
        temp == "Mov" ||
        temp == "MOV" ||
        temp == "RMVB" ||
        temp == "rmvb" ||
        temp == "rm" ||
        temp == "RM" ||
        temp == "flv" ||
        temp == "FLV" ||
        temp == "mov" ||
        temp == "MEPG" ||
        temp == "mepg" ||
        temp == "wmv" ||
        temp == "WMV" ||
        temp == "mkv" ||
        temp == "MKV") {
      result = true;
    }
    return result;
  }

  bool checkImage(String path) {
    String temp = path.split(".")[path.split(".").length - 1];
    bool result = false;
    if (temp == "png" ||
        temp == "PNG" ||
        temp == "jpg" ||
        temp == "JPG" ||
        temp == "jpeg" ||
        temp == "JPEG" ||
        temp == "bmp" ||
        temp == "BMP" ||
        temp == "gif" ||
        temp == "GIF") {
      result = true;
    }
    return result;
  }
}

/// 文件模型
class FileInfo {
  /// 本地路径
  String? path;

  /// 视频缩略图
  String? thumbnailImage;

  /// 网络路径
  String? url;

  /// 状态，0，正常显示，1，上传中，2，上传失败
  int state;

  /// 上传进度
  double? progress;

  /// 上传ID
  String? uploadId;

  /// 文件类型 video,image
  String? type;

  ///
  FileInfo({
    required this.state,
    this.path,
    this.thumbnailImage,
    this.url,
    this.uploadId,
    this.progress,
  });
}
