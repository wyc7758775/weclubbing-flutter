import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';

/// 路由参数
class ReceivingAddressPageProps<T> {
  ///
  ReceivingAddressPageProps({this.callback});

  /// 回屌
  T? callback;
}

/// 收货地址页
@GetXRouteGetPage(
    name: AddressPageKeys.receivingAddressPage, binding: AddressBinding)
class ReceivingAddressPage extends StatelessWidget {
  ///  控制器
  final _addressController = Get.find<AddressController>();

  ///
  ReceivingAddressPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '收货地址',
      action: [
        DSTouchable(
            onPress: () async {
              final result =
                  Get.toNamed<dynamic>(AddressPageKeys.addAddressPage);
              if (await result == 'refresh') {
                _addressController.refreshAddress();
              }
            },
            child: Row(
              children: [
                Text(
                  '新增地址',
                  style:
                      TextStyle(color: DSColors.main_color_blue, fontSize: 16),
                ),
              ],
            ))
      ],
      backgroundColor: DSColors.color_F8,
      body: EasyRefresh(
        onRefresh: () async {
          _addressController.refreshAddress();
        },
        firstRefresh: true,
        child: getContent(context),
      ),
    );
  }

  ///body 内容
  /// todo: @jiejiejie: items少下划线
  Widget getContent(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 13, 18, 13),
      margin: const EdgeInsets.only(top: 12),
      color: DSColors.white,
      child: Obx(
        () => ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _addressController.customerAddressList.length,
            itemBuilder: (BuildContext context, int index) {
              return Row(
                children: [
                  Flexible(
                    child: DSTouchable(
                        onPress: () {
                          if (Get.arguments != null) {
                            ReceivingAddressPageProps _props =
                                Get.arguments as ReceivingAddressPageProps;
                            _props.callback(
                                _addressController.customerAddressList[index]);
                          } else {
                            _addressController.chooseAdder(index);
                          }
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    _addressController
                                            .customerAddressList[index]
                                            .linkman ??
                                        '',
                                    style: TextStyle(
                                        color: DSColors.black3, fontSize: 16),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Text(
                                  _addressController
                                          .customerAddressList[index].phone ??
                                      '',
                                  style: TextStyle(
                                      fontSize: 14, color: DSColors.black6),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (_addressController
                                        .customerAddressList[index].isDefault ==
                                    1)
                                  Container(
                                      margin: const EdgeInsets.only(left: 20),
                                      width: 47,
                                      height: 22,
                                      decoration: BoxDecoration(
                                          color: DSColors.lightBlue50,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(4.0))),
                                      child: DSImage.asset(
                                          "assets/images/label_moren@3x.png"))
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              (_addressController.customerAddressList[index]
                                          .provinceName ??
                                      '') +
                                  (_addressController.customerAddressList[index]
                                          .cityName ??
                                      '') +
                                  (_addressController.customerAddressList[index]
                                          .areaName ??
                                      '') +
                                  (_addressController
                                          .customerAddressList[index].address ??
                                      ''),
                              style: TextStyle(
                                  color: DSColors.black3, fontSize: 16),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        )),
                  ),
                  Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.fromLTRB(31, 62, 6, 28),
                    child: DSTouchable(
                        onPress: () {
                          _addressController.toEditAdder(index);
                        },
                        child: DSImage.asset("assets/images/icon_edit@3x.png")),
                  ),
                ],
              );
            }),
      ),
    );
  }
}
