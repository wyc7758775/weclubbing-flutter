package com.at.aliyun_oos_pro;

import android.content.Context;

import androidx.annotation.NonNull;

import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.EventChannel;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;

/** AliyunOosProPlugin */
public class AliyunOosProPlugin implements FlutterPlugin, MethodCallHandler, EventChannel.StreamHandler {
  /// The MethodChannel that will the communication between Flutter and native Android
  ///
  /// This local reference serves to register the plugin with the Flutter Engine and unregister it
  /// when the Flutter Engine is detached from the Activity
  private MethodChannel channel;

  private EventChannel eventChannel;
  
  private Context mContext;

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
    channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "aliyun_oos_pro");
    channel.setMethodCallHandler(this);
    mContext = flutterPluginBinding.getApplicationContext();

    eventChannel = new EventChannel(flutterPluginBinding.getBinaryMessenger(),"aliyun_oos_pro_event");
    eventChannel.setStreamHandler(this);
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    if (call.method.equals("getPlatformVersion")) {
      result.success("Android " + android.os.Build.VERSION.RELEASE);
    } else if(call.method.equals("init")){
      AliyunController.getInstance(mContext).init((Map<String, Object>)call.arguments,result);
    } else if(call.method.equals("cancel")){
      AliyunController.getInstance(mContext).cancelTask(call.arguments.toString(),result);
    } else {
      result.notImplemented();
    }
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    channel.setMethodCallHandler(null);
  }

  @Override
  public void onListen(Object arguments, EventChannel.EventSink events) {
    Map<String,String> params = (Map<String, String>) arguments;

    if(params.get("action").equals("update")) {
      AliyunController.getInstance(mContext).uploadFile(params, events);
    }else if(params.get("action").equals("multipartUpload")){
      AliyunController.getInstance(mContext).multipartUpload(params, events);
    }else if(params.get("action").equals("download")){
      AliyunController.getInstance(mContext).downLoad(params,events);
    }
  }

  @Override
  public void onCancel(Object arguments) {

  }
}
