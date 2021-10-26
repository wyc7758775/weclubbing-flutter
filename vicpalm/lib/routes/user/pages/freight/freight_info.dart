import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(name: UserPageKeys.freightInfo)

///  物流模板详情
class FreightInfo extends StatelessWidget {
  ///
  FreightInfo({Key? key}) : super(key: key);

  ///  分页传参
  final info = Get.arguments['item'] as FerightEbtityList;

  ///
  late BuildContext context;

  ///  买家付费字体样式
  TextStyle get _userPayStyle =>
      TextStyle(color: DSColors.black6, fontSize: 14);

  ///  发货地字体样式
  TextStyle get _sourceStyle => TextStyle(
      color: DSColors.black, fontSize: 14, fontWeight: FontWeight.bold);

  ///  包邮字体样式
  TextStyle get _freeStyle => TextStyle(color: DSColors.blue, fontSize: 14);

  ///  不配送字体样式
  TextStyle get _noSendStyle => TextStyle(color: DSColors.red, fontSize: 14);

  ///  内容字体样式
  TextStyle get _contentStyle => TextStyle(color: DSColors.black, fontSize: 14);

  @override
  Widget build(BuildContext context) {
    this.context = context;
    return PageWidget(
        titleLabel: '运费情况',
        backgroundColor: DSColors.white,
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              sourceAdd(),
              dividing(2),
              free(),
              dividing(10),
              userPay(),
              dividing(10),
              noSend(),
            ],
          ),
        ));
  }

  ///  发货地
  Widget sourceAdd() {
    return Container(
        height: 50,
        width: MediaQuery.of(context).size.width,
        alignment: Alignment.centerLeft,
        color: DSColors.white,
        child: Row(
          children: [
            const SizedBox(width: 12),
            Text(
              "发货地：${info.sourceProvinceName}${info.sourceCityName}",
              style: _sourceStyle,
            ),
          ],
        ));
  }

  ///  包邮区域
  Widget free() {
    String freeData = '';
    if (info.freeShippAreaList != null && info.freeShippAreaList!.isNotEmpty) {
      for (var list in info.freeShippAreaList!) {
        freeData = "$freeData、${list.provinceName}";
      }
      freeData = freeData.substring(1);
    }
    return Container(
      width: MediaQuery.of(context).size.width,
      alignment: Alignment.centerLeft,
      color: DSColors.white,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "包邮配送区域：${freeData == '' ? '(无)' : ''}",
            style: _freeStyle,
          ),
          const SizedBox(height: 12),
          if (freeData != '')
            Text(
              freeData,
              style: _contentStyle,
            ),
        ],
      ),
    );
  }

  ///  买家付费区域
  Widget userPay() {
    String userPayData = '';
    String data = '';
    if (info.payAreaList != null && info.payAreaList!.isNotEmpty) {
      for (var list in info.payAreaList!) {
        userPayData = list.provinceName ?? '';
        if (list.freePostageNum != 0) {
          data = '满件包邮';
        }
      }
    }
    return Container(
      width: MediaQuery.of(context).size.width,
      alignment: Alignment.centerLeft,
      color: DSColors.white,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "买家付费区域：",
                style: _userPayStyle,
              ),
              if (data != '')
                Text(
                  data,
                  style: _noSendStyle,
                ),
              if (info.payAreaList == null)
                Text(
                  '(无)',
                  style: _noSendStyle,
                ),
            ],
          ),
          if (userPayData != '')
            Column(
              children: info.payAreaList!
                  .map((e) => info.chargeType == 1
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.provinceName ?? ''),
                            Text(
                                "商品在${e.proBasicNum! / 1000}公斤内${e.basicPrice! / 100}元"),
                            Text(
                                "每增加${e.increaseNum! / 1000}公斤${e.increasePrice! / 100}元"),
                            const SizedBox(height: 5),
                            dividing(1),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.provinceName ?? ''),
                            Text(
                                "商品在${e.proBasicNum}件内${e.basicPrice! / 100}元"),
                            Text(
                                "每增加${e.increaseNum}件${e.increasePrice! / 100}元"),
                            if (e.freePostageNum != 0)
                              Text(
                                "单次满${e.freePostageNum}件，变为包邮",
                                style: _noSendStyle,
                              ),
                            const SizedBox(height: 5),
                            dividing(1),
                          ],
                        ))
                  .toList(),
            ),
        ],
      ),
    );
  }

  ///  不配送区域
  Widget noSend() {
    String data = '';
    if (info.notlogisticAreaList != null &&
        info.notlogisticAreaList!.isNotEmpty) {
      for (var list in info.notlogisticAreaList!) {
        data = "$data、${list.provinceName}";
      }
      data = data.substring(1);
    }
    return Container(
      width: MediaQuery.of(context).size.width,
      alignment: Alignment.centerLeft,
      color: DSColors.white,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "不配送区域：${data == '' ? '(无)' : ''}",
            style: _noSendStyle,
          ),
          const SizedBox(height: 12),
          if (data != '')
            Text(
              data,
              style: _contentStyle,
            ),
        ],
      ),
    );
  }

  ///  分界线
  Widget dividing(double height) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: height,
      color: DSColors.color_F8,
    );
  }
}
