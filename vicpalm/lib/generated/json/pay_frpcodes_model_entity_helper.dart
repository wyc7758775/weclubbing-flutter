import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_frpcodes_model_entity.dart';

payFrpcodesModelEntityFromJson(
    PayFrpcodesModelEntity data, Map<String, dynamic> json) {
  if (json['BANK'] != null) {
    data.bANK = json['BANK'];
  }
  if (json['ALIPAY_H5'] != null) {
    data.alipayH5 = json['ALIPAY_H5'];
  }
  if (json['UNIONPAY_H5'] != null) {
    data.unionpayH5 = json['UNIONPAY_H5'];
  }
  if (json['ALIPAY_NATIVE'] != null) {
    data.alipayNative = json['ALIPAY_NATIVE'];
  }
  if (json['WEIXIN_APP3'] != null) {
    data.weixinApp3 = json['WEIXIN_APP3'];
  }
  if (json['WEIXIN_APP2'] != null) {
    data.weixinApp2 = json['WEIXIN_APP2'];
  }
  if (json['WEIXIN_APP'] != null) {
    data.weixinApp = json['WEIXIN_APP'];
  }
  if (json['UNIONPAY_APP'] != null) {
    data.unionpayApp = json['UNIONPAY_APP'];
  }
  return data;
}

Map<String, dynamic> payFrpcodesModelEntityToJson(
    PayFrpcodesModelEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['BANK'] = entity.bANK;
  data['ALIPAY_H5'] = entity.alipayH5;
  data['UNIONPAY_H5'] = entity.unionpayH5;
  data['ALIPAY_NATIVE'] = entity.alipayNative;
  data['WEIXIN_APP3'] = entity.weixinApp3;
  data['WEIXIN_APP2'] = entity.weixinApp2;
  data['WEIXIN_APP'] = entity.weixinApp;
  data['UNIONPAY_APP'] = entity.unionpayApp;
  return data;
}
