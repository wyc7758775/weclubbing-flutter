package com.easemob.im_flutter_sdk;

import android.content.Context;

import androidx.annotation.NonNull;

import com.hyphenate.exceptions.HyphenateException;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.JSONMethodCodec;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;

public class EMWrapper implements MethodCallHandler {
  public static final String CHANNEL_PREFIX = "com.easemob.im/";

  private final ExecutorService cachedThreadPool = Executors.newCachedThreadPool();

  public Context applicationContext;

  public MethodChannel channel;

  public String channelName;

  public FlutterPlugin.FlutterPluginBinding binding;

  public EMWrapper(String channelName) {
    this.channelName = channelName;
  }

  public void post(Runnable runnable) {
    ImFlutterSdkPlugin.handler.post(runnable);
  }

  public void asyncRunnable(Runnable runnable) {
    cachedThreadPool.execute(runnable);
  }

  public void onSuccess(MethodChannel.Result result, String channelName, Object object) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          if (object != null) {
            data.put(channelName, object);
          }
          result.success(data);
        });
  }

  public void onError(MethodChannel.Result result, HyphenateException e) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("error", HyphenateExceptionHelper.toJson(e));
          result.success(data);
        });
  }

  public void onAttachedToEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    this.binding = binding;
    this.applicationContext = binding.getApplicationContext();
    channel =
        new MethodChannel(
            binding.getBinaryMessenger(), CHANNEL_PREFIX + channelName, JSONMethodCodec.INSTANCE);
    channel.setMethodCallHandler(this);
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
    result.notImplemented();
  }

  public void onDetachedFromEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    this.binding = null;
    channel.setMethodCallHandler(null);
    channel = null;
  }
}
