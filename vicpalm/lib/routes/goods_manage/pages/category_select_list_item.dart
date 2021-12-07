import 'package:com_weclubbing_vicpalm/routes/goods_manage/bindings/goods_manage_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/controllers/category_select_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/category_list_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 商品分类列表
class CategorySelectListItem extends StatelessWidget {
  /// 表单控制器
  final _categorySelectController = Get.find<CategorySelectController>();

  ///item数据
  final CategoryListItemEntity item;

  /// 构造
  CategorySelectListItem({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final BuildContext context = Get.context!;
    return Container(
      margin: EdgeInsets.only(top: context.wbSize.s12),
      child: Obx((){
        bool isSelect = false;
        for (var selectItem in _categorySelectController.selectList) {
          if (item.code == selectItem.code) {
            isSelect = true;
            break;
          }
        }
        return DSTouchable(
          onPress: () {
            List<CategoryListItemEntity> selectCategoryList = [];
            var have = false;
            for (var selectItem in _categorySelectController.selectList) {
              if (selectItem.
              code == item.code) {
                have = true;
                continue;
              } else {
                selectCategoryList.add(selectItem);
              }
            }
            if (!have) {
              selectCategoryList.add(item);
            }
            _categorySelectController.selectList = selectCategoryList;
          },
          child: Row(
            children: [
              if (_categorySelectController.isSelects)
                Container(
                  margin: EdgeInsets.only(
                      left: context.wbSize.s16, right: context.wbSize.s8),
                  height: 45,
                  alignment: Alignment.center,
                  child: Icon(
                    isSelect ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                    color: isSelect ? context.color_2e6dff : context.color_grey3,
                  ),
                )
              else
                SizedBox(
                  width: context.wbSize.s16,
                ),
              Expanded(
                child: Container(
                  height: 45,
                  padding: EdgeInsets.symmetric(horizontal: context.wbSize.s16),
                  decoration: BoxDecoration(
                    color: context.color_white,
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                          child: Text(
                            item.name ?? "",
                            style: context.t14.color_black(context),
                          )),
                      Text(
                        "(${item.count ?? ""})",
                        style: context.t12.color_black(context),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Icon(
                        Icons.keyboard_arrow_right,
                        size: 20,
                        color: context.color_black,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: context.wbSize.s16,
              ),
            ],
          ),
        );
      })
    );
  }
}