package weclubbing.vicpalm.aliyun_push;

import java.util.HashMap;
import java.util.Map;

class AliyunPushHelper {
  static Map<String, Object> success(Object response) {
    Map<String, Object> data = new HashMap<>();
    data.put("success", true);
    if (response != null) {
      data.put("response", response);
    }
    return data;
  }

  static Map<String, Object> error(Object errorCode, Object errorMessage) {
    Map<String, Object> data = new HashMap<>();
    data.put("success", false);
    data.put("errorCode", errorCode);
    data.put("errorMessage", errorMessage);
    return data;
  }
}
