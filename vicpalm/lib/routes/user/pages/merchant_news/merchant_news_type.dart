import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/alert_dialogs.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/merchant_news_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 动态分类
@GetXRouteGetPage(
    name: UserPageKeys.merchantNewsType, binding: MerchantNewsBinding)
class MerchantNewsType extends StatefulWidget {
  ///
  const MerchantNewsType({Key? key}) : super(key: key);

  @override
  _MerchantNewsTypeState createState() => _MerchantNewsTypeState();
}

class _MerchantNewsTypeState extends State<MerchantNewsType> {
  final dataList = <TagResponse>[].obs;
  final defaultList = <TagResponse>[].obs;
  final movingValue = TagResponse().obs;
  final isEdit = false.obs;
  final text = "".obs;
  final _controller = Get.put(MerchantNewsController());
  final _userController = Get.find<UserController>();
  @override
  void initState() {
    super.initState();
    getList();
  }

  void getList() async {
    final result = await _controller.getTypeList(
        code: _userController.merchantInfo.code ?? "");
    dataList.clear();
    defaultList.clear();
    for (final list in result) {
      if (list.sort! >= 0) {
        dataList.add(list);
      } else {
        defaultList.add(list);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "动态分类",
        backgroundColor: DSColors.white,
        action: [
          DSTouchable(
            onPress: () {
              isEdit(!isEdit.value);
            },
            child: Obx(() {
              return DSText(
                data: isEdit.value ? "完成" : "编辑",
                style: TextStyle(color: DSColors.primaryColor, fontSize: 12),
              );
            }),
          ),
        ],
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [getCustomType(), getDefault()],
          ),
        ));
  }

  Widget getDefault() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Row(
          children: [
            DSText(
              data: "平台默认分类",
              style: TextStyle(color: DSColors.black3, fontSize: 16),
            ),
            const SizedBox(width: 6),
            DSText(
              data: "不可编辑",
              style: TextStyle(color: DSColors.black9, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        Obx(() {
          return Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: defaultList
                      .map(
                        (data) => DSTagTheme(
                          data: DSTagThemeData(
                              minWidth: 70,
                              minHeight: 25,
                              color: DSColors.color_F5,
                              titleStyle: TextStyle(color: DSColors.black3)),
                          child: DSTag(
                            title: data.tagName ?? '',
                            isFold: false,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          );
        })
      ],
    );
  }

  Widget getCustomType() {
    return Container(
      constraints: const BoxConstraints(minHeight: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Obx(() {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DSText(
                  data: "自定义分类${isEdit.value ? "(长按可拖动排序)" : ""}",
                  style: TextStyle(fontSize: 16, color: DSColors.black3),
                ),
                DSTouchable(
                  onPress: showAdd,
                  child: DSText(
                    data: "新增",
                    style:
                        TextStyle(fontSize: 12, color: DSColors.primaryColor),
                  ),
                ),
              ],
            );
          }),
          const SizedBox(height: 12),
          Obx(() {
            return Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children:
                        dataList.map((data) => draggableItem(data)).toList(),
                  ),
                ),
              ],
            );
          })
        ],
      ),
    );
  }

  Widget draggableItem(TagResponse data) {
    return Draggable(
      data: data,
      feedback: getBaseItem(data: data, isDrag: true),
      onDragStarted: () {
        movingValue(data);
      },
      onDraggableCanceled: (Velocity velocity, Offset offset) {
        movingValue(TagResponse());
      },
      onDragCompleted: () {
        movingValue(TagResponse());
      },
      child: DragTarget(
        builder: (BuildContext context, List<Object?> candidateData,
            List<dynamic> rejectedData) {
          return getBaseItem(data: data);
        },
        onWillAccept: (moveData) {
          final accept = moveData != null;
          if (accept) {
            exchangeItem(moveData as TagResponse, data);
          }
          return accept;
        },
        onAccept: (moveData) {
          exchangeItem(moveData as TagResponse, data, onAccept: true);
        },
        onLeave: (moveData) {},
      ),
    );
  }

  // 重新排序
  void exchangeItem(TagResponse moveData, TagResponse toData,
      {bool onAccept = false}) {
    final toIndex = dataList.indexOf(toData);

    dataList.remove(moveData);
    dataList.insert(toIndex, moveData);

    if (onAccept) {
      movingValue(null);
    }
  }

  Widget getBaseItem({required TagResponse data, bool isDrag = false}) {
    if (movingValue.value == data) {
      return Container();
    }
    return Obx(() {
      return DSTagTheme(
        data: DSTagThemeData(
            minWidth: 70,
            color: isDrag ? DSColors.primaryColor : DSColors.color_F5,
            titleStyle:
                TextStyle(color: isDrag ? DSColors.white : DSColors.black3)),
        child: DSTag(
          showDel: isEdit.value,
          delClick: () {
            dataList.remove(data);
          },
          isFold: false,
          title: data.typeName ?? "",
        ),
      );
    });
  }

  void showAdd() {
    // DSDialog.show(
    //     titleText: "分类名称",
    //     contentWidget: Container(
    //       width: 200,
    //       height: 50,
    //       color: Colors.blue[100],
    //       child: Scaffold(
    //         body: TextField(
    //           controller: editController,
    //           decoration: const InputDecoration(border: InputBorder.none),
    //         ),
    //       ),
    //     ));
    if (dataList.length < 30) {
      Alert.show(
          title: "新增",
          view: Container(
            height: 45,
            width: 250,
            padding: const EdgeInsets.fromLTRB(5, 0, 15, 0),
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                border: Border.all(width: 1, color: DSColors.black12)),
            child: Row(
              children: [
                Flexible(
                  child: TextField(
                    maxLength: 4,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: '填写分类名称',
                        hintStyle: TextStyle(color: DSColors.black12),
                        counterText: ''),
                    onChanged: (val) {
                      text(val);
                    },
                  ),
                ),
                Obx(() => DSText(
                      data: "${text.value.length}/4",
                      style: TextStyle(color: DSColors.black12),
                    ))
              ],
            ),
          ),
          rightAction: () async {
            if (text.value.isNotEmpty) {
              final result = await _controller.addType(text.value);
              Navigator.pop(context);
              if (result.typeName != null) {
                DSToast.show(text: '添加标签成功');
                getList();
              } else {
                DSToast.show(text: '添加标签失败');
              }
            }
          });
    } else {
      DSToast.show(text: '自定义最多30个分类');
    }
  }
}
