package com.example.flutter_esign;

import android.Manifest;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

import androidx.annotation.NonNull;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.common.PluginRegistry;
import pub.devrel.easypermissions.EasyPermissions;

public class FlutterEsignPlugin implements FlutterPlugin, MethodCallHandler, ActivityAware, PluginRegistry.ActivityResultListener, PluginRegistry.NewIntentListener {
    private static final String TAG = "FlutterEsignPlugin";
    private MethodChannel channel;
    private Activity activity;
    private Context context;

    public static final int REQUEST_PERMISSION_STORAGE = 0x00;
    public static final int REQUEST_PERMISSION_CAMERA = 0x01;

    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
        channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "flutter_esign");
        channel.setMethodCallHandler(this);
        context = flutterPluginBinding.getApplicationContext();
    }

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
        if (call.method.equals("sign")) {
            String url = (String) call.argument("url");
            if (url == null || url.trim().isEmpty()) {
                result.success(null);
                return;
            }
            if (EasyPermissions.hasPermissions(context, Manifest.permission.WRITE_EXTERNAL_STORAGE)) {

                Intent intent = new Intent(context, H5Activity.class);
                intent.putExtra("url", url.trim());
                // intent.putExtra("view_file",viewFile);
                activity.startActivity(intent);
            } else {
                EasyPermissions.requestPermissions(activity, "请同意使用存储功能", REQUEST_PERMISSION_STORAGE, Manifest.permission.WRITE_EXTERNAL_STORAGE);
            }
            result.success(null);
        } else {
            result.notImplemented();
        }
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
        channel.setMethodCallHandler(null);
    }

    // event.result内容是json格式
    // { key: XXX, res: XXX }
    // Key代表业务类型对应的值为：sign, realName, will
    // sign: 签署 realName: 实名 will: 意愿
    // res代表刷脸结果对应的值：fail, success
    // fail: 失败 success: 成功
    @Override
    public boolean onActivityResult(int requestCode, int resultCode, Intent data) {
        Log.d(TAG, "onActivityResult: " + data);
        return false;
    }

    @Override
    public boolean onNewIntent(Intent data) {
        Log.d(TAG, "onNewIntent: " + data);
        return false;
    }

    @Override
    public void onAttachedToActivity(@NonNull ActivityPluginBinding binding) {
        activity = binding.getActivity();
        binding.addActivityResultListener(this);
        binding.addOnNewIntentListener(this);
    }

    @Override
    public void onDetachedFromActivityForConfigChanges() {

    }

    @Override
    public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding binding) {

    }

    @Override
    public void onDetachedFromActivity() {

    }
}
