import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';

/// 收货地址页
@GetXRouteGetPage(
    name: AddressPageKeys.receivingAddressPage, binding: AddressBinding)
class ReceivingAddressPage extends StatelessWidget {
  final _addressController = Get.put(AddressController());

  ///
  ReceivingAddressPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DSNavBar(
        onLeadingPress: () {
          Get.back<dynamic>();
        },
        title: DSText(
          data: '收货地址',
          style: TextStyle(color: DSColors.black),
        ),
        actions: [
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
                  DSText(
                    data: '新增地址',
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                ],
              ))
        ],
      ),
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
  Widget getContent(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      width: MediaQuery.of(context).size.width - 20,
      child: Obx(
        () => ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _addressController.customerAddressList.length,
            itemBuilder: (BuildContext context, int index) {
              return Column(
                children: [
                  SizedBox(
                    height: 80,
                    child: Row(
                      children: [
                        Expanded(
                          child: DSTouchable(
                              onPress: () {
                                _addressController.chooseAdder(index);
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Obx(
                                        () => DSText(
                                          data: _addressController
                                              .customerAddressList[index]
                                              .linkman,
                                          style: TextStyle(
                                              color: DSColors.black,
                                              fontSize: 16),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      Obx(
                                        () => DSText(
                                          data: _addressController
                                              .customerAddressList[index].phone,
                                          style: TextStyle(
                                              fontSize: 13,
                                              color: DSColors.black9),
                                        ),
                                      ),
                                      if (_addressController
                                              .customerAddressList[index]
                                              .isDefault ==
                                          1)
                                        Container(
                                            margin:
                                                const EdgeInsets.only(left: 20),
                                            width: 30,
                                            height: 18,
                                            decoration: BoxDecoration(
                                                color: DSColors.lightBlue50,
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(4.0))),
                                            child: DSText(
                                              data: '默认',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: DSColors.blue,
                                                  fontSize: 10),
                                            )),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                  Obx(
                                    () => DSText(
                                      data: (_addressController
                                                  .customerAddressList[index]
                                                  .provinceName ??
                                              '') +
                                          (_addressController
                                                  .customerAddressList[index]
                                                  .cityName ??
                                              '') +
                                          (_addressController
                                                  .customerAddressList[index]
                                                  .areaName ??
                                              '') +
                                          (_addressController
                                                  .customerAddressList[index]
                                                  .address ??
                                              ''),
                                      style: TextStyle(
                                          color: DSColors.black, fontSize: 14),
                                    ),
                                  ),
                                ],
                              )),
                        ),
                        Container(
                          height: 30,
                          width: 0.5,
                          margin: const EdgeInsets.only(right: 10),
                          color: DSColors.black12,
                        ),
                        DSTouchable(
                            onPress: () {
                              _addressController.toEditAdder(index);
                            },
                            child: DSText(
                              data: '编辑',
                              style: TextStyle(
                                  fontSize: 15, color: DSColors.black9),
                            )),
                      ],
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width - 20,
                    height: 1,
                    color: DSColors.black12,
                  ),
                ],
              );

              // color: Colors.blue,
            }),
      ),
    );
  }
}
