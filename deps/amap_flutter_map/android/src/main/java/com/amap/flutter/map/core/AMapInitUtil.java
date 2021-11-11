package com.amap.flutter.map.core;

import android.app.Activity;

import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.PluginRegistry;

public class AMapInitUtil  implements MethodChannel.MethodCallHandler {

    public static String CHANNEL = "com.weclubbing.vicpalm/amap_init";

    static MethodChannel channel;

    private Activity activity;

    private AMapInitUtil(Activity activity) {
        this.activity = activity;
    }

    public static void registerWith(PluginRegistry.Registrar registrar) {
        channel = new MethodChannel(registrar.messenger(), CHANNEL);
        AMapInitUtil instance = new AMapInitUtil(registrar.activity());
        channel.setMethodCallHandler(instance);
    }

    @Override
    public void onMethodCall(MethodCall call, MethodChannel.Result result) {

    }
}
