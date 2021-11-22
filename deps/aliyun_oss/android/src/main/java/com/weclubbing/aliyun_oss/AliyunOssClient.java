package com.weclubbing.aliyun_oss;

import androidx.annotation.NonNull;

import com.alibaba.sdk.android.oss.ClientConfiguration;
import com.alibaba.sdk.android.oss.OSS;
import com.alibaba.sdk.android.oss.OSSClient;
import com.alibaba.sdk.android.oss.common.OSSLog;
import com.alibaba.sdk.android.oss.common.auth.OSSAuthCredentialsProvider;
import com.alibaba.sdk.android.oss.common.auth.OSSCredentialProvider;

import org.json.JSONException;
import org.json.JSONObject;

import java.util.HashMap;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel.Result;

public class AliyunOssClient extends AliyunOssWrapper {
  public static AliyunOssClient getInstance() {
    return SingletonClassInstance.instance;
  }

  public OSS client;

  private static class SingletonClassInstance {
    private static final AliyunOssClient instance = new AliyunOssClient();
  }

  private AliyunOssClient() {
    super("client");
  }

  private AliyunOssUpload upload;

  @Override
  public void onAttachedToEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onAttachedToEngine(binding);
    setManager();
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onDetachedFromEngine(binding);
    unsetManager();
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    JSONObject param = (JSONObject) call.arguments;
    try {
      if (AliyunOssMethod.enableLog.equals(call.method)) {
        enableLog(param, result);
      } else if (AliyunOssMethod.init.equals(call.method)) {
        init(param, result);
      } else {
        super.onMethodCall(call, result);
      }
    } catch (JSONException e) {
      OSSLog.logInfo(e.toString());
    }
  }

  private void enableLog(JSONObject param, Result result) throws JSONException {
    boolean enable = param.getBoolean("enable");
    if (enable) {
      OSSLog.enableLog();
    } else {
      OSSLog.disableLog();
    }
    onSuccess(result, AliyunOssMethod.enableLog, true);
  }

  private void init(JSONObject param, Result result) throws JSONException {
    String serverUrl = param.getString("serverUrl");
    String endpoint = param.getString("endpoint");
    int maxRetryCount = param.getInt("maxRetryCount");
    int maxConcurrentRequestCount = param.getInt("maxConcurrentRequestCount");
    int timeoutIntervalForRequest = param.getInt("timeoutIntervalForRequest");
    int timeoutIntervalForResource = param.getInt("timeoutIntervalForResource");

    OSSCredentialProvider credentialProvider = new OSSAuthCredentialsProvider(serverUrl);
    ClientConfiguration conf = new ClientConfiguration();
    conf.setMaxErrorRetry(maxRetryCount); // 失败后最大重试次数，默认2次。
    conf.setMaxConcurrentRequest(maxConcurrentRequestCount); // 最大并发请求数，默认5个。
    conf.setConnectionTimeout(timeoutIntervalForRequest); // 连接超时，默认15秒。
    conf.setSocketTimeout(timeoutIntervalForResource); // socket超时，默认15秒。
    getInstance().client =
        new OSSClient(applicationContext.getApplicationContext(), endpoint, credentialProvider);

    onSuccess(result, AliyunOssMethod.init, true);
  }

  public boolean checkInit(String method, Result result) {
    boolean isInit = getInstance().client != null;
    if (!isInit) {
      Map<String, Object> data = new HashMap<>();
      data.put("code", -500);
      onSuccess(result, method, data);
    }
    return isInit;
  }

  void unsetManager() {
    if (upload != null) {
      upload.onDetachedFromEngine(binding);
      upload = null;
    }
  }

  void setManager() {
    if (upload == null) {
      upload = new AliyunOssUpload();
      upload.onAttachedToEngine(binding);
    }
  }
}
