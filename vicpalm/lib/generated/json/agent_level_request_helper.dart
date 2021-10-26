import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/agent_level_request.dart';

agentLevelRequestFromJson(AgentLevelRequest data, Map<String, dynamic> json) {
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['openId'] != null) {
    data.openId = json['openId'].toString();
  }
  if (json['appId'] != null) {
    data.appId = json['appId'].toString();
  }
  if (json['frpCode'] != null) {
    data.frpCode = json['frpCode'].toString();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  return data;
}

Map<String, dynamic> agentLevelRequestToJson(AgentLevelRequest entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['storeCode'] = entity.storeCode;
  data['openId'] = entity.openId;
  data['appId'] = entity.appId;
  data['frpCode'] = entity.frpCode;
  data['channel'] = entity.channel;
  data['bankCard'] = entity.bankCard;
  return data;
}
