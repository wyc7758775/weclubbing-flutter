import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/apply_promote_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/apply_promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_input_item_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/apply_promote_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/12/15 16:34
/// 说明: 成为推广人
@GetXRouteGetPage(
  name: UserPageKeys.applyPromote,
  binding: ApplyPromoteBinding,
)
class ApplyPromote extends StatefulWidget {
  /// 成为推广人
  const ApplyPromote({Key? key}) : super(key: key);

  @override
  _ApplyPromoteState createState() => _ApplyPromoteState();
}

class _ApplyPromoteState extends State<ApplyPromote> {
  /// 控制器
  final _controller = Get.find<ApplyPromoteController>();

  final itemList = [
    {
      "hint": "我的姓名",
      "hintText": "填写我的姓名",
      "inputFormatters": <TextInputFormatter>[
        LengthLimitingTextInputFormatter(20),
        //只允许输入数字，字母
      ],
    },
    {
      "hint": "邀请码",
      "hintText": "请输入邀请码",
      "inputFormatters": <TextInputFormatter>[
        LengthLimitingTextInputFormatter(20),
        // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
        FilteringTextInputFormatter(
          RegExp("^[0-9a-zA-Z]+"),
          allow: true,
        ), //只允许输入数字，字母
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "推广员申请",
      body: Container(
        // width: MediaQuery.of(context).size.width,
        // height: MediaQuery.of(context).size.height,
        // color: Colors.deepOrange,
        color: Colors.transparent,
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: List.generate(itemList.length, (index) {
                  return Container(
                    color: context.color_ffffff,
                    child: InputItemSecond(
                      hint: itemList[index]["hint"] as String,
                      hintText: itemList[index]["hintText"] as String,
                      controller: _controller.basisInfo[index],
                      inputFormatters: itemList[index]["inputFormatters"]
                          as List<TextInputFormatter>,
                      isBorder: itemList.length - 1 != index,
                    ),
                  );
                }),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
              child: ElevatedButton(
                child: const Text('提交申请'),
                style: ButtonStyle(
                  minimumSize:
                      MaterialStateProperty.all(const Size.fromHeight(40)),
                  backgroundColor:
                      MaterialStateProperty.all(context.color_primary),
                  elevation: MaterialStateProperty.all(0),
                  shape: MaterialStateProperty.all(
                    const StadiumBorder(),
                  ),
                ),
                onPressed: _controller.handleSubmit,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
