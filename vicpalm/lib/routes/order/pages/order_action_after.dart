import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_after_action_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_details.dart';
import 'package:com_weclubbing_vicpalm/routes/order/widges/product_item.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/widgets/radio/radio.dart';
import 'package:weclubbing_design/widgets/radio/radio_group.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';

/// 路由参数
class OrderAfterActiveProps {
  /// 构造
  OrderAfterActiveProps(
      {required this.orderInfo, required this.index, this.callBack});

  ///
  final OrderInfoEntity orderInfo;

  /// 合并订单当前的index
  final int index;

  /// 回调函数
  final void callBack;
}

@GetXRouteGetPage(
    name: OrderPageKeys.orderAfterAction, binding: OrderListBinding)

///
class OrderAfterActive extends GetView<dynamic> {
  ///
  OrderAfterActive({Key? key}) : super(key: key);

  /// 订单控制器
  final _orderController = Get.find<OrderController>();

  /// 售后订单控制器
  final _orderAfterController = Get.find<OrderAfterController>();

  ///
  final OrderAfterActiveProps _props = Get.arguments as OrderAfterActiveProps;

  ///
  final finishOrderListController = DSListController<OrderInfoEntity>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: '用户订单售后', body: _buildContainer());
  }

  Widget _buildContainer() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildTopView(),
                SizedBox(
                  height: DSCommonStyles.spacingXs,
                ),
                _form()
              ],
            ),
          ),
        ),
        _submitButton()
      ],
    );
  }

  Widget _buildTopView() {
    return Container(
      margin: EdgeInsets.all(DSCommonStyles.spacingXs),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        color: Colors.white,
      ),
      child: Column(
        children: [
          _buildMerchantInfo(),
          Container(
            padding: EdgeInsets.all(DSCommonStyles.spacingXs),
            child: OrderProductItem(orderInstance: _props.orderInfo),
          ),
          const DSDivider(),
          _afterTypeView()
        ],
      ), // 商品信息
    );
  }

  Widget _buildMerchantInfo() {
    Map<String, String> merchantInfo =
        _orderController.getMerchantInfo(OrderBelongToType.user);
    return Container(
      padding: EdgeInsets.all(DSCommonStyles.spacingXs),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(6)),
            child: Image.network(
              merchantInfo['merchantIcon'] ?? '',
              width: 18,
              height: 18,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: DSText(
                data: merchantInfo['merchantName'],
                style: const TextStyle(fontSize: 13, color: Colors.black),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _afterTypeView() {
    return Container(
      padding: EdgeInsets.all(DSCommonStyles.spacingXs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: DSCommonStyles.spacingXs),
          Text('售后类型',
              style: Get.context!.t14.fw500.color_27292b(Get.context!)),
          SizedBox(height: DSCommonStyles.spacingXs),
          DSRadioGroup(
              index: _orderAfterController.getOptionsList().length > 1 ? -1 : 0,
              optionList: _orderAfterController.getOptionsList(),
              onChange: (index) {
                _orderAfterController.getTypeCode(index ?? 0);
              }),
          // _afterTypeRadio('申请仅退款', '仅退款，不寄回商品'),
          // _afterTypeRadio('退货退款', '寄回商品退款'),
        ],
      ),
    );
  }

  Widget _afterTypeRadio(String name, String labName) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            DSRadio(
              mainAxisSize: MainAxisSize.min,
              onChanged: (checked) {},
            ),
            Text(name),
          ],
        ),
        Text(labName)
      ],
    );
  }

  Widget _form() {
    return Container(
      padding: EdgeInsets.all(DSCommonStyles.spacingXs),
      margin: EdgeInsets.all(DSCommonStyles.spacingXs),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        color: Colors.white,
      ),
      child: Column(
        children: [_reasonView(), _priceView(), _describeView(), _buildPick()],
      ),
    );
  }

  Widget _reasonView() {
    BuildContext context = Get.context!;
    final titleFont = context.t14.color_27292b(context);
    final valueFont = context.t14.color_858c96(context);
    return Obx(() => DSCell(
        title: '选择理由',
        value: _orderAfterController.title,
        titleTextStyle: titleFont,
        valueTextStyle: valueFont,
        arrowDirection: DSCellArrowDirection.right,
        onPress: () {
          late DSOverlayFutureFunc cancel;
          cancel = DSActionSheet.show(
              actions: [
                const DSActionSheetItem(
                    name: "尺寸规格和商品描述不符", color: Color(0xff37424D)),
                const DSActionSheetItem(
                    name: "商品残缺/超过保质期/缺少部件", color: Color(0xff37424D)),
                const DSActionSheetItem(
                    name: "发货时间过长/未发货", color: Color(0xff37424D)),
                const DSActionSheetItem(name: "其他", color: Color(0xff37424D)),
              ],
              cancelText: '取消',
              onSelect: (item, index) => {
                    _orderAfterController.title =
                        _orderAfterController.getTitle(index)
                  });
        }));
  }

  Widget _priceView() {
    BuildContext context = Get.context!;
    final titleFont = context.t14.color_27292b(context);
    final valueFont = context.t14.fw500.color_27292b(context);
    return Obx(() => Column(
          children: [
            DSCell(
              title: '实付金额',
              value: '¥${_orderAfterController.finalPrice}',
              titleTextStyle: titleFont,
              valueTextStyle: valueFont,
            ),
            DSCell(
              title: '退款金额',
              value: '¥${_orderAfterController.finalPrice}',
              titleTextStyle: titleFont,
              valueTextStyle: valueFont,
            ),
            if (_orderAfterController.damagePrice != '0')
              DSCell(
                title: '扣除违约金',
                titleTextStyle: titleFont,
                valueTextStyle: valueFont,
                value:
                    '¥${Util.getPriceInFen2yuan((_orderAfterController.damagePrice))}',
              )
            else
              const SizedBox(),
          ],
        ));
  }

  Widget _describeView() {
    return Container(
      color: Colors.white,
      child: DSFieldTheme(
          data: DSFieldThemeData(
            titleWidth: 70,
            paddingContent: 10,
            titleColor: Get.context!.color_27292b,
            titleSize: 13,
          ),
          child: Column(children: [
            DSField(
              hint: '请填写说明（选填）',
              title: "退款说明",
              value: "",
              showError: true,
              showMax: true,
              maxLength: 200,
              maxLine: 5,
              change: (text) {
                _orderAfterController.description = text;
              },
            ),
            const DSDivider(),
          ])),
    );
  }

  Widget _buildPick() {
    BuildContext context = Get.context!;
    final titleFont = context.t14.color_27292b(context);
    return Column(
      children: [
        DSCell(
          title: '上传凭证(选填)',
          titleTextStyle: titleFont,
          border: false,
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
          child: DSFilePicker(
            // fileType: FileType.all,
            cellWidth: 90,
            max: 6,
            addBuilder: (BuildContext context, Size size, Function action) {
              return DSTouchable(
                onPress: () {
                  action();
                },
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: context.color_f1f2f5,
                    borderRadius:
                        BorderRadius.circular(context.wbSize.radius12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image_outlined,
                        size: 39,
                        color: context.color_858c96,
                      ),
                      SizedBox(
                        height: context.wbSize.s8,
                      ),
                      Text('图片/视频',
                          style: context.t14.fw500.color_858c96(context))
                    ],
                  ),
                ),
              );
            },
            fileList: _orderAfterController.albumUrlList.isEmpty
                ? []
                : _orderAfterController.albumUrlList,
            callBack: (value) {
              _orderAfterController.saveImagesByOss(value);
            },
          ),
        )
      ],
    );
  }

  Widget _submitButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: DSButton(
        onPress: () {
          _orderAfterController.submitAfter();
        },
        type: DSButtonType.primary,
        size: DSButtonSize.large,
        mainAxisSize: MainAxisSize.max,
        text: '提交申请',
      ),
    );
  }
}
