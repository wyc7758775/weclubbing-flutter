import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';

@GetXRouteGetPage(name: CompanyPageKeys.chooseMerchantType)

///  企业类型选择器
class ChooseMerchantType extends StatelessWidget {
  ///  构造
  ChooseMerchantType({Key? key}) : super(key: key);

  ///  分类
  final List<TagTreeSubs> item = [];

  @override
  Widget build(BuildContext context) {
    try {
      item.addAll(Get.arguments as List<TagTreeSubs>);
      item.removeWhere((element) => element.icon == null);
    } on Exception catch (e) {
      Logger().debug("页面传参", error: e);
    }

    return item.isNotEmpty
        ? PageWidget(
            titleLabel: "企业分类选择",
            backgroundColor: DSColors.white,
            body: Container(
              padding: const EdgeInsets.all(25),
              child: GridView.builder(
                itemCount: item.length,
                itemBuilder: (BuildContext context, int index) {
                  return DSTouchable(
                    onPress: () {
                      Get.back<dynamic>(result: index + 1);
                    },
                    child: Column(
                      children: [
                        if (item[index].icon != null)
                          DSImage.network(
                            item[index].icon!,
                            fit: BoxFit.fitWidth,
                            width: 45,
                            height: 45,
                          ),
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          item[index].name ?? '',
                          maxLines: 1,
                          style:
                              TextStyle(fontSize: 12, color: DSColors.black3),
                        )
                      ],
                    ),
                  );
                },
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 40,
                  mainAxisSpacing: 25,
                  childAspectRatio: 0.7,
                ),
              ),
            ))
        : Container();
  }
}
