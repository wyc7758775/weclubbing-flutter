package com.weclubbing.aliyun_oss;

import android.os.Handler;
import android.os.Looper;

import androidx.annotation.NonNull;

import com.alibaba.sdk.android.oss.ClientException;
import com.alibaba.sdk.android.oss.ServiceException;
import com.alibaba.sdk.android.oss.callback.OSSCompletedCallback;
import com.alibaba.sdk.android.oss.callback.OSSProgressCallback;
import com.alibaba.sdk.android.oss.callback.OSSRetryCallback;
import com.alibaba.sdk.android.oss.model.OSSRequest;
import com.alibaba.sdk.android.oss.model.OSSResult;

import java.util.HashMap;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodChannel;

/** AliyunOssPlugin */
public class AliyunOssPlugin implements FlutterPlugin {
  static final Handler handler = new Handler(Looper.getMainLooper());
  private AliyunOssClient client;

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {
    client = AliyunOssClient.getInstance();
    client.onAttachedToEngine(binding);
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    client.onDetachedFromEngine(binding);
    client = null;
  }
}

class AliyunOssWrapperCallBack<T1 extends OSSRequest, T2 extends OSSResult>
    implements OSSCompletedCallback<T1, T2>, OSSProgressCallback<T1>, OSSRetryCallback {

  MethodChannel channel;
  String channelName;
  Object object;

  AliyunOssWrapperCallBack(MethodChannel channel, String channelName, Object object) {
    this.channel = channel;
    this.channelName = channelName;
    this.object = object;
  }

  void post(Runnable runnable) {
    AliyunOssPlugin.handler.post(runnable);
  }

  @Override
  public void onProgress(T1 request, long currentSize, long totalSize) {}

  @Override
  public void onSuccess(T1 req, T2 res) {}

  @Override
  public void onFailure(
      T1 request, ClientException clientException, ServiceException serviceException) {}

  @Override
  public void onRetryCallback() {}

  public void updateObject(String channelName, Object object) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          if (object != null) {
            data.put(channelName, object);
          }
          channel.invokeMethod(channelName, data);
        });
  }
}
