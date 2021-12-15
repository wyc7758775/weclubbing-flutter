package weclubbing.vicpalm.aliyun_push;

import android.content.Context;

import androidx.annotation.NonNull;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.JSONMethodCodec;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;

public class AliyunPushWrapper implements MethodCallHandler {
  public static final String CHANNEL_PREFIX = "aliyun_push/";

  private final ExecutorService cachedThreadPool = Executors.newCachedThreadPool();

  public Context applicationContext;

  public MethodChannel channel;

  public String channelName;

  public FlutterPlugin.FlutterPluginBinding binding;

  public AliyunPushWrapper(String channelName) {
    this.channelName = channelName;
  }

  public void post(Runnable runnable) {
    AliyunPushPlugin.handler.post(runnable);
  }

  public void postDelayed(Runnable runnable) {
    AliyunPushPlugin.handler.postDelayed(runnable, 1500L);
  }

  public void asyncRunnable(Runnable runnable) {
    cachedThreadPool.execute(runnable);
  }

  public void onSuccess(MethodChannel.Result result, String methodName, Object object) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          Map<String, Object> response = AliyunPushHelper.success(object);
          data.put(methodName, response);
          result.success(data);
        });
  }

  public void onError(
      MethodChannel.Result result, String methodName, Object errorCode, Object errorMessage) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("errorCode", errorCode);
          data.put("errorMessage", errorMessage);
          Map<String, Object> response = AliyunPushHelper.error(errorCode, errorMessage);
          data.put(methodName, response);
          result.success(data);
        });
  }

  public void updateObjectSuccess(String methodName, Object object) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          Map<String, Object> response = AliyunPushHelper.success(object);
          data.put(methodName, response);
          channel.invokeMethod(methodName, data);
        });
  }

  public void updateObjectError(String methodName, Object errorCode, Object errorMessage) {
    post(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("errorCode", errorCode);
          data.put("errorMessage", errorMessage);
          Map<String, Object> response = AliyunPushHelper.error(errorCode, errorMessage);
          data.put(methodName, response);
          channel.invokeMethod(methodName, data);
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
