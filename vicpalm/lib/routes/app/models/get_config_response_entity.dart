import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///
class GetConfigResponseData with JsonConvert<GetConfigResponseData> {
  ///
  GetConfigResponseData({
    this.collectMerchant = 'true',
    this.appleEventHidden = '0',
    this.giftHidden = '0',
  });

  ///
  @JSONField(name: "collect_merchant")
  String collectMerchant;

  ///
  @JSONField(name: "apple_event_hidden")
  String appleEventHidden;

  ///
  @JSONField(name: "gift_hidden")
  String giftHidden;
}
