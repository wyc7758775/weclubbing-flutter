package com.at.aliyun_oos_pro;

import android.content.Context;
import android.os.Handler;
import android.util.Log;

import com.alibaba.sdk.android.oss.ClientConfiguration;
import com.alibaba.sdk.android.oss.ClientException;
import com.alibaba.sdk.android.oss.OSS;
import com.alibaba.sdk.android.oss.OSSClient;
import com.alibaba.sdk.android.oss.ServiceException;
import com.alibaba.sdk.android.oss.callback.OSSCompletedCallback;
import com.alibaba.sdk.android.oss.callback.OSSProgressCallback;
import com.alibaba.sdk.android.oss.common.OSSLog;
import com.alibaba.sdk.android.oss.common.auth.OSSAuthCredentialsProvider;
import com.alibaba.sdk.android.oss.common.auth.OSSCredentialProvider;
import com.alibaba.sdk.android.oss.common.auth.OSSStsTokenCredentialProvider;
import com.alibaba.sdk.android.oss.internal.OSSAsyncTask;
import com.alibaba.sdk.android.oss.model.CompleteMultipartUploadResult;
import com.alibaba.sdk.android.oss.model.GetObjectRequest;
import com.alibaba.sdk.android.oss.model.GetObjectResult;
import com.alibaba.sdk.android.oss.model.InitiateMultipartUploadRequest;
import com.alibaba.sdk.android.oss.model.InitiateMultipartUploadResult;
import com.alibaba.sdk.android.oss.model.MultipartUploadRequest;
import com.alibaba.sdk.android.oss.model.OSSResult;
import com.alibaba.sdk.android.oss.model.PutObjectRequest;
import com.alibaba.sdk.android.oss.model.PutObjectResult;
import com.alibaba.sdk.android.oss.network.OSSRequestTask;

import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

import io.flutter.plugin.common.EventChannel;
import io.flutter.plugin.common.MethodChannel;

public class AliyunController {

    static private AliyunController controller;

    private Context mContext;

    private OSS oss;

    private Map<String,CustomTask> taskMap = new HashMap();

    private Handler handler = new Handler();

    private AliyunController(){}

    static AliyunController getInstance(Context context){
        if(controller == null){
            controller = new AliyunController();
            controller.mContext = context;
        }
        return controller;
    }

    public void init(Map<String,Object> params, final MethodChannel.Result result){
        String serviceUrl = params.get("serviceUrl").toString();
        String endpoint = params.get("endpoint").toString();
        int maxConcurrentRequestCount = (int) params.get("maxConcurrentRequestCount");
        int timeoutIntervalForRequest = (int) params.get("timeoutIntervalForRequest");
        int timeoutIntervalForResource = (int) params.get("timeoutIntervalForResource");

        ClientConfiguration conf = new ClientConfiguration();
        conf.setConnectionTimeout(15 * 1000); // 连接超时，默认15秒。
        conf.setSocketTimeout(15 * 1000); // socket超时，默认15秒。
        conf.setMaxConcurrentRequest(5); // 最大并发请求数，默认5个。
        conf.setMaxErrorRetry(2); // 失败后最大重试次数，默认2次。

        OSSCredentialProvider provider = new OSSAuthCredentialsProvider(serviceUrl);

        oss = new OSSClient(mContext, endpoint, provider);

        OSSLog.enableLog();

        Map<String,String> data = new HashMap();
        data.put("type","init");
        data.put("result","ok");
        result.success(data);
    }

    void uploadFile(Map<String,String> params, final EventChannel.EventSink events){

        String taskId = UUID.randomUUID().toString();
        String path = params.get("path");
        final String baseUrl = params.get("baseUrl");
        String bucketObject = params.containsKey("bucketObject") ? params.get("bucketObject") : "";
        if(!bucketObject.endsWith("/") && !bucketObject.isEmpty()){
            bucketObject+="/";
        }
        final String fileName = params.containsKey("fileName") ? params.get("fileName") : "";
        String bucket = params.get("bucket");

        PutObjectRequest put = new PutObjectRequest(bucket, bucketObject + fileName, path);

        put.setProgressCallback(new OSSProgressCallback<PutObjectRequest>() {
            @Override
            public void onProgress(PutObjectRequest request, long currentSize, long totalSize) {
                Log.d("PutObject", "currentSize: " + currentSize + " totalSize: " + totalSize);
            }
        });

        put.setProgressCallback(new OSSProgressCallback<PutObjectRequest>() {
            @Override
            public void onProgress(PutObjectRequest request, long currentSize, long totalSize) {
                Log.d("PutObject", "currentSize: " + currentSize + " totalSize: " + totalSize);
                final Map<String,String> result = new HashMap<>();
                result.put("type","progress");
                result.put("done",currentSize+"");
                result.put("total",totalSize+"");
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        events.success(result);
                    }
                });
            }
        });

        final Map<String,String> result = new HashMap<>();
        result.put("type","create");
        result.put("uploadId",taskId);
        handler.post(new Runnable() {
            @Override
            public void run() {
                events.success(result);
            }
        });

        final String finalBucketObject = bucketObject;
        CustomTask task = new CustomTask(taskId, oss, put, new CustomTaskCallBack() {
            @Override
            public void onSuccess(PutObjectResult data,String taskId) {
                removeTask(taskId);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        final Map<String,String> result = new HashMap<>();
                        result.put("type","success");
                        result.put("url",baseUrl + finalBucketObject + fileName);
                        events.success(result);
                    }
                });
            }

            @Override
            public void onError(ServiceException serviceException,String taskId) {
                removeTask(taskId);
                final Map<String,String> result = new HashMap<>();
                result.put("type","error");
                result.put("error",serviceException.toString());
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        events.success(result);
                    }
                });
            }
        });

        taskMap.put(taskId,task);

    }

    void multipartUpload(Map<String,String> params, final EventChannel.EventSink events){

//        String taskId = params.get("taskId");
        String path = params.get("path");
        final String baseUrl = params.get("baseUrl");
        String bucketObject = params.containsKey("bucketObject") ? params.get("bucketObject") : "";
        if(!bucketObject.endsWith("/") && !bucketObject.isEmpty()){
            bucketObject+="/";
        }
        final String fileName = params.containsKey("fileName") ? params.get("fileName") : "";

        final String bucket = params.get("bucket");

        String taskId = UUID.randomUUID().toString();
        InitiateMultipartUploadRequest init = new InitiateMultipartUploadRequest(bucket, bucketObject + fileName);
        try {
            InitiateMultipartUploadResult initResult = oss.initMultipartUpload(init);
            taskId = initResult.getUploadId();
        } catch (ClientException e) {
            e.printStackTrace();
        } catch (ServiceException e) {
            e.printStackTrace();
        }
        if(taskId != null){
            final Map<String,String> result = new HashMap<>();
            result.put("type","create");
            result.put("uploadId",taskId);
            handler.post(new Runnable() {
                @Override
                public void run() {
                    events.success(result);
                }
            });
        }

        MultipartUploadRequest request = new MultipartUploadRequest(bucket, bucketObject + fileName,path);

        request.setProgressCallback(new OSSProgressCallback<MultipartUploadRequest>() {
            @Override
            public void onProgress(MultipartUploadRequest request, long currentSize, long totalSize) {
                OSSLog.logDebug("[testMultipartUpload] - " + currentSize + " " + totalSize, false);

                final Map<String,String> result = new HashMap<>();
                result.put("type","progress");
                result.put("done",currentSize+"");
                result.put("total",totalSize+"");
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        events.success(result);
                    }
                });
            }
        });

        CustomTask task = new CustomTask(taskId,oss, request, new CustomMultipartCallBack() {
            @Override
            public void onSuccess(final String url, String taskId) {
                removeTask(taskId);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        final Map<String,String> result = new HashMap<>();
                        result.put("type","success");
                        result.put("url",url);
                        events.success(result);
                    }
                });
            }

            @Override
            public void onError(ServiceException serviceException, String taskId) {
                removeTask(taskId);
                final Map<String,String> result = new HashMap<>();
                result.put("type","error");
                result.put("error",serviceException.toString());
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        events.success(result);
                    }
                });
            }
        });

        taskMap.put(taskId,task);
    }

    void downLoad(Map<String,String> params, final EventChannel.EventSink events){

        String bucket = params.get("bucket");
        String objectKey = params.get("objectKey");
        String path = params.get("path");
        String taskId = UUID.randomUUID().toString();

        final Map<String,String> result = new HashMap<>();
        result.put("type","create");
        result.put("uploadId",taskId);
        handler.post(new Runnable() {
            @Override
            public void run() {
                events.success(result);
            }
        });

        GetObjectRequest get = new GetObjectRequest(bucket, objectKey);
        get.setProgressListener(new OSSProgressCallback<GetObjectRequest>() {
            @Override
            public void onProgress(GetObjectRequest request, long currentSize, long totalSize) {
                OSSLog.logDebug("getobj_progress: " + currentSize+"  total_size: " + totalSize, false);

                final Map<String,String> result = new HashMap<>();
                result.put("type","progress");
                result.put("done",currentSize+"");
                result.put("total",totalSize+"");
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        events.success(result);
                    }
                });
            }
        });
        CustomTask task = new CustomTask(taskId,path,oss,get, new CustomDownloadCallBack() {
            @Override
            public void onSuccess(String taskId) {
                removeTask(taskId);
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        final Map<String,String> result = new HashMap<>();
                        result.put("type","success");
                        events.success(result);
                    }
                });
            }

            @Override
            public void onError(ServiceException serviceException, String taskId) {
                removeTask(taskId);
                final Map<String,String> result = new HashMap<>();
                result.put("type","error");
                result.put("error",serviceException.toString());
                handler.post(new Runnable() {
                    @Override
                    public void run() {
                        events.success(result);
                    }
                });
            }
        });
        
        taskMap.put(taskId,task);
    }

    void removeTask(String taskId){
        if(taskMap.containsKey(taskId)){
            taskMap.remove(taskId);
        }
    }
    void cancelTask(String taskId, MethodChannel.Result result){
        Map<String,String> back = new HashMap();
        back.put("type","cancel");
        String msg = "";
        String code = "0";
        if(taskMap.containsKey(taskId)){
            if(!taskMap.get(taskId).getTask().isCanceled()){
                taskMap.get(taskId).getTask().cancel();
                msg = "任务已取消";
                code = "1";
            }else{
                msg = "任务当前状态无法取消";
            }
        }else{
            msg = "任务不在队列中，无法取消";
        }
        back.put("resultCode",code);
        back.put("msg",msg);
        result.success(back);
    }

}
