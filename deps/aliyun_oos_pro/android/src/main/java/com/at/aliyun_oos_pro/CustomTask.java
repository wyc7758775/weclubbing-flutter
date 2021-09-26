package com.at.aliyun_oos_pro;

import android.os.Handler;
import android.util.Log;

import com.alibaba.sdk.android.oss.ClientException;
import com.alibaba.sdk.android.oss.OSS;
import com.alibaba.sdk.android.oss.ServiceException;
import com.alibaba.sdk.android.oss.callback.OSSCompletedCallback;
import com.alibaba.sdk.android.oss.common.OSSLog;
import com.alibaba.sdk.android.oss.internal.OSSAsyncTask;
import com.alibaba.sdk.android.oss.model.CompleteMultipartUploadResult;
import com.alibaba.sdk.android.oss.model.GetObjectRequest;
import com.alibaba.sdk.android.oss.model.GetObjectResult;
import com.alibaba.sdk.android.oss.model.MultipartUploadRequest;
import com.alibaba.sdk.android.oss.model.PutObjectRequest;
import com.alibaba.sdk.android.oss.model.PutObjectResult;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

public class CustomTask{

    private String taskId;

    private OSSAsyncTask task;

    public String getTaskId() {
        return taskId;
    }

    public OSSAsyncTask getTask() {
        return task;
    }

    CustomTask(final String taskId, OSS oss, PutObjectRequest put, final CustomTaskCallBack callBack){
        this.taskId = taskId;
        this.task = oss.asyncPutObject(put, new OSSCompletedCallback<PutObjectRequest, PutObjectResult>() {
            @Override
            public void onSuccess(PutObjectRequest request, PutObjectResult result) {
                Log.d("PutObject", "UploadSuccess");
                Log.d("ETag", result.getETag());
                Log.d("RequestId", result.getRequestId());

                callBack.onSuccess(result,taskId);
            }

            @Override
            public void onFailure(PutObjectRequest request, ClientException clientExcepion, ServiceException serviceException) {
                // 请求异常。
                if (clientExcepion != null) {
                    // 本地异常，如网络异常等。
                    clientExcepion.printStackTrace();
                }
                if (serviceException != null) {
                    // 服务异常。
                    Log.e("ErrorCode", serviceException.getErrorCode());
                    Log.e("RequestId", serviceException.getRequestId());
                    Log.e("HostId", serviceException.getHostId());
                    Log.e("RawMessage", serviceException.getRawMessage());
                }
                callBack.onError(serviceException,taskId);
            }
        });

        task.waitUntilFinished();
    }

    CustomTask(final String taskId, OSS oss,final MultipartUploadRequest request, final CustomMultipartCallBack callBack){
        this.taskId = taskId;
        task = oss.asyncMultipartUpload(request, new OSSCompletedCallback<MultipartUploadRequest, CompleteMultipartUploadResult>() {
            @Override
            public void onSuccess(MultipartUploadRequest request, CompleteMultipartUploadResult result) {
                String url = result.getLocation();
                callBack.onSuccess(url,taskId);
            }

            @Override
            public void onFailure(MultipartUploadRequest request, ClientException clientException, ServiceException serviceException) {
                callBack.onError(serviceException,taskId);
            }
        });
    }

    CustomTask(final String taskId, final String path, OSS oss, GetObjectRequest get, final CustomDownloadCallBack callBack){
        this.taskId = taskId;
        task = oss.asyncGetObject(get, new OSSCompletedCallback<GetObjectRequest, GetObjectResult>() {
            @Override
            public void onSuccess(GetObjectRequest request, GetObjectResult result) {
                // 请求成功
                InputStream inputStream = result.getObjectContent();

                byte[] buffer = new byte[2048];
                int len;
                File file = new File(path);
                if(!file.exists()){
                    file.mkdirs();
                }
                try {
                    FileOutputStream fis = new FileOutputStream(file);
                    while ((len = inputStream.read(buffer)) != -1) {
                        // 处理下载的数据
                        fis.write(buffer);
                    }
                    callBack.onSuccess(taskId);
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }

            @Override
            public void onFailure(GetObjectRequest request, ClientException clientExcepion, ServiceException serviceException) {
                // 请求异常
                if (clientExcepion != null) {
                    // 本地异常如网络异常等
                    clientExcepion.printStackTrace();
                }
                if (serviceException != null) {
                    // 服务异常
                    Log.e("ErrorCode", serviceException.getErrorCode());
                    Log.e("RequestId", serviceException.getRequestId());
                    Log.e("HostId", serviceException.getHostId());
                    Log.e("RawMessage", serviceException.getRawMessage());
                }
                callBack.onError(serviceException,taskId);
            }
        });
    }

}

interface CustomTaskCallBack{
    void onSuccess(PutObjectResult data,String taskId);
    void onError(ServiceException serviceException,String taskId);
}

interface CustomMultipartCallBack{
    void onSuccess(String url,String taskId);
    void onError(ServiceException serviceException,String taskId);
}

interface CustomDownloadCallBack{
    void onSuccess(String taskId);
    void onError(ServiceException serviceException,String taskId);
}