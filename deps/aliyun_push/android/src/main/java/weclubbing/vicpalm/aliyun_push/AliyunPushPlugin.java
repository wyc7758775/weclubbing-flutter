package weclubbing.vicpalm.aliyun_push;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;

import androidx.annotation.NonNull;

import com.alibaba.sdk.android.push.CommonCallback;
import com.alibaba.sdk.android.push.noonesdk.PushServiceFactory;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodChannel;

/** AliyunPushPlugin */
public class AliyunPushPlugin implements FlutterPlugin {
  /**
   * 初始化推送的变量和基本参数
   *
   * @param appContext 上下文
   */
  public static void initPushServiceFactory(Context appContext) {
    PushServiceFactory.init(appContext);
  }

  static final Handler handler = new Handler(Looper.getMainLooper());
  private AliyunPushClient client;

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {
    client = AliyunPushClient.getInstance();
    client.onAttachedToEngine(binding);
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    client.onDetachedFromEngine(binding);
    client = null;
  }
}

class AliyunPushWrapperCallBack implements CommonCallback {
  MethodChannel.Result result;
  MethodChannel channel;
  String methodName;

  AliyunPushWrapperCallBack(MethodChannel.Result result, MethodChannel channel, String methodName) {
    this.result = result;
    this.channel = channel;
    this.methodName = methodName;
  }

  @Override
  public void onSuccess(String s) {
    AliyunPushClient.getInstance().onSuccess(result, methodName, s);
  }

  @Override
  public void onFailed(String s, String s1) {
    AliyunPushClient.getInstance().onError(result, methodName, s, s1);
  }

  public void updateObjectSuccess(Object object) {
    AliyunPushClient.getInstance().updateObjectSuccess(methodName, object);
  }

  public void updateObjectError(Object errorCode, Object errorMessage) {
    AliyunPushClient.getInstance().updateObjectError(methodName, errorCode, errorMessage);
  }

  public void updateObjectSuccess(String methodName, Object object) {
    AliyunPushClient.getInstance().updateObjectSuccess(methodName, object);
  }

  public void updateObjectError(String methodName, Object errorCode, Object errorMessage) {
    AliyunPushClient.getInstance().updateObjectError(methodName, errorCode, errorMessage);
  }
}
