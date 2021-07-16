import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 收货地址页
@GetXRouteGetPage(
    name: AddressPageKeys.receivingAddressPage, binding: AddressBinding)
class ReceivingAddressPage extends StatelessWidget {
  final _addressController = Get.put(AddressController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        title: DSText(
          data: '收货地址',
        ),
      ),
      body: getContent(context),
    );
  }

  ///body 内容
  Widget getContent(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      width: MediaQuery.of(context).size.width - 20,
      child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 5,
          itemBuilder: (BuildContext context, int index) {
            return Column(
              children: [
                SizedBox(
                  height: 80,
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                DSText(
                                  data: _addressController
                                      .customerAddress.linkman,
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                DSText(
                                  data:
                                      _addressController.customerAddress.phone,
                                  style: TextStyle(
                                      fontSize: 13, color: DSColors.black9),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            DSText(
                              data: _addressController
                                      .customerAddress.provinceName! +
                                  _addressController.customerAddress.cityName! +
                                  _addressController.customerAddress.areaName! +
                                  _addressController.customerAddress.address!,
                            )
                          ],
                        ),
                      ),
                      Container(
                        height: 30,
                        width: 0.5,
                        margin: const EdgeInsets.only(right: 10),
                        color: DSColors.black9,
                      ),
                      DSTouchable(
                          onPress: () {
                            print(_addressController
                                    .customerAddress.provinceName! +
                                _addressController.customerAddress.cityName! +
                                _addressController.customerAddress.areaName! +
                                _addressController.customerAddress.address!);
                            print(3000 - 3000 * 0.12);
                          },
                          child: DSText(
                            data: '编辑',
                            style:
                                TextStyle(fontSize: 15, color: DSColors.black9),
                          )),
                    ],
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width - 20,
                  height: 0.5,
                  color: DSColors.black9,
                ),
              ],
            );

            // color: Colors.blue,
          }),
    );
  }
}
