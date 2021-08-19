package com.weclubbing.aliyun_oss;

import java.util.HashMap;
import java.util.Map;

class AliyunOssErrorHelper {
  static Map<String, Object> toJson(int errorCode, String desc) {
    Map<String, Object> data = new HashMap<>();
    data.put("code", errorCode);
    data.put("description", desc);
    return data;
  }
}
