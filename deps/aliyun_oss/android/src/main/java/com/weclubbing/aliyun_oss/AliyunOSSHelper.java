package com.weclubbing.aliyun_oss;

import java.util.HashMap;
import java.util.Map;

class AliyunOssErrorHelper {
  static Map<String, Object> toJson(String uploadId, int code, String description) {
    Map<String, Object> data = new HashMap<>();
    data.put("uploadId", uploadId);
    data.put("code", code);
    data.put("description", description);
    return data;
  }

  static Map<String, Object> toJson(int code, String description) {
    Map<String, Object> data = new HashMap<>();
    data.put("code", code);
    data.put("description", description);
    return data;
  }
}
