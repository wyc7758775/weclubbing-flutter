package com.easemob.im_flutter_sdk;

import android.os.Handler;
import android.os.Looper;

import androidx.annotation.NonNull;

import com.hyphenate.EMCallBack;
import com.hyphenate.EMValueCallBack;
import com.hyphenate.util.EMLog;

import java.util.HashMap;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;

public class ImFlutterSdkPlugin implements FlutterPlugin, MethodCallHandler {
  static final Handler handler = new Handler(Looper.getMainLooper());

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {
    new EMClientWrapper();
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    new EMClientWrapper().onDetachedFromEngine(binding);
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, Result result) {
    result.notImplemented();
  }
}

class EMWrapperCallBack implements EMCallBack {

  Result result;
  String channelName;
  Object object;

  EMWrapperCallBack(Result result, String channelName, Object object) {
    this.result = result;
    this.channelName = channelName;
    this.object = object;
  }

  void post(Runnable runnable) {
    ImFlutterSdkPlugin.handler.post(runnable);
  }

  @Override
  public void onSuccess() {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          if (object != null) {
            data.put(channelName, object);
          }
          result.success(data);
        });
  }

  @Override
  public void onError(int code, String desc) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("error", EMErrorHelper.toJson(code, desc));
          EMLog.e("callback", desc);
          result.success(data);
        });
  }

  @Override
  public void onProgress(int progress, String status) {
    // no need
  }
}

class EMValueWrapperCallBack<T> implements EMValueCallBack<T> {

  private final MethodChannel.Result result;
  private final String channelName;

  EMValueWrapperCallBack(MethodChannel.Result result, String channelName) {
    this.result = result;
    this.channelName = channelName;
  }

  public void post(Runnable runnable) {
    ImFlutterSdkPlugin.handler.post(runnable);
  }

  @Override
  public void onSuccess(T object) {
    updateObject(object);
  }

  @Override
  public void onError(int code, String desc) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("error", EMErrorHelper.toJson(code, desc));
          EMLog.e("callback", "onError");
          result.success(data);
        });
  }

  public void updateObject(Object object) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          if (object != null) {
            data.put(channelName, object);
          }
          result.success(data);
        });
  }
}
