package com.weclubbing.aliyun_oss;

import androidx.annotation.NonNull;

import com.alibaba.sdk.android.oss.ClientException;
import com.alibaba.sdk.android.oss.ServiceException;
import com.alibaba.sdk.android.oss.common.OSSLog;
import com.alibaba.sdk.android.oss.internal.OSSAsyncTask;
import com.alibaba.sdk.android.oss.model.AbortMultipartUploadRequest;
import com.alibaba.sdk.android.oss.model.AbortMultipartUploadResult;
import com.alibaba.sdk.android.oss.model.CompleteMultipartUploadResult;
import com.alibaba.sdk.android.oss.model.InitiateMultipartUploadRequest;
import com.alibaba.sdk.android.oss.model.InitiateMultipartUploadResult;
import com.alibaba.sdk.android.oss.model.ListPartsRequest;
import com.alibaba.sdk.android.oss.model.ListPartsResult;
import com.alibaba.sdk.android.oss.model.MultipartUploadRequest;
import com.alibaba.sdk.android.oss.model.PartETag;
import com.alibaba.sdk.android.oss.model.PartSummary;
import com.alibaba.sdk.android.oss.model.PutObjectRequest;
import com.alibaba.sdk.android.oss.model.PutObjectResult;
import com.google.gson.Gson;

import org.json.JSONException;
import org.json.JSONObject;

import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel.Result;

public class AliyunOssUpload extends AliyunOssWrapper {
  public AliyunOssUpload() {
    super("upload");
  }

  private final Map<String, OSSAsyncTask<PutObjectResult>> requests = new HashMap<>();

  @Override
  public void onAttachedToEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onAttachedToEngine(binding);
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPlugin.FlutterPluginBinding binding) {
    super.onDetachedFromEngine(binding);
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    JSONObject param = (JSONObject) call.arguments;
    try {
      if (AliyunOssMethod.upload.equals(call.method)) {
        upload(param, result);
      } else if (AliyunOssMethod.cancelUpload.equals(call.method)) {
        cancelUpload(param, result);
      } else if (AliyunOssMethod.initMultipartUpload.equals(call.method)) {
        initMultipartUpload(param, result);
      } else if (AliyunOssMethod.multipartUpload.equals(call.method)) {
        multipartUpload(param, result);
      } else if (AliyunOssMethod.abortMultipartUpload.equals(call.method)) {
        abortMultipartUpload(param, result);
      } else if (AliyunOssMethod.listParts.equals(call.method)) {
        listParts(param, result);
      } else {
        super.onMethodCall(call, result);
      }
    } catch (JSONException e) {
      OSSLog.logInfo(e.toString());
    }
  }

  private void upload(JSONObject param, Result result) throws JSONException {
    if (!AliyunOssClient.getInstance().checkInit(AliyunOssMethod.upload, result)) {
      return;
    }

    String uploadId = param.getString("uploadId");
    String bucketName = param.getString("bucketName");
    String objectKey = param.getString("objectKey");
    String filePath = param.getString("filePath");
    boolean waitUntilFinished = param.getBoolean("waitUntilFinished");

    String callbackParam = param.getString("callbackParam");
    String callbackVar = param.getString("callbackVar");

    PutObjectRequest put = new PutObjectRequest(bucketName, objectKey, filePath);
    // 文件元信息的设置是可选的。
    // ObjectMetadata metadata = new ObjectMetadata();
    // metadata.setContentType("application/octet-stream"); // 设置content-type。
    // metadata.setContentMD5(BinaryUtil.calculateBase64Md5(filePath)); // 校验MD5。
    // put.setMetadata(metadata);

    // 异步上传时可以设置进度回调。
    put.setProgressCallback(
        new AliyunOssWrapperCallBack<PutObjectRequest, PutObjectResult>(
            channel, AliyunOssMethod.onUploading, null) {
          @Override
          public void onProgress(PutObjectRequest request, long currentSize, long totalSize) {
            Map<String, Object> data = new HashMap<>();
            data.put("uploadId", uploadId);
            data.put("totalByteSent", currentSize);
            data.put("totalBytesExpectedToSend", totalSize);
            updateObject(AliyunOssMethod.onUploading, data);
          }
        });

    if (!callbackParam.isEmpty()) {
      Gson gson = new Gson();
      Map<String, String> callbackParamMap = new HashMap<>();
      Map<String, String> callbackVarMap = new HashMap<>();
      callbackParamMap = gson.fromJson(callbackVar, callbackParamMap.getClass());
      callbackVarMap = gson.fromJson(callbackVar, callbackVarMap.getClass());
      String callbackUrl = callbackParamMap.get("callbackUrl");
      if (callbackUrl != null && !callbackUrl.isEmpty()) {
        put.setCallbackParam(callbackParamMap);
        put.setCallbackVars(callbackVarMap);
      }
    }

    OSSAsyncTask<PutObjectResult> task =
        AliyunOssClient.getInstance()
            .client
            .asyncPutObject(
                put,
                new AliyunOssWrapperCallBack<PutObjectRequest, PutObjectResult>(
                    channel, AliyunOssMethod.upload, null) {

                  @Override
                  public void onSuccess(PutObjectRequest req, PutObjectResult res) {
                    OSSAsyncTask<PutObjectResult> request = requests.get(uploadId);
                    if (!waitUntilFinished && request != null) {
                      requests.remove(uploadId);
                    }

                    Map<String, Object> data = new HashMap<>();
                    data.put("uploadId", uploadId);
                    data.put("bucketName", bucketName);
                    data.put("objectKey", objectKey);
                    data.put("eTag", res.getETag());
                    data.put("requestId", res.getRequestId());
                    data.put("serverReturnJsonString", res.getServerCallbackReturnBody());
                    updateObject(AliyunOssMethod.onUploadSuccess, data);
                  }

                  @Override
                  public void onFailure(
                      PutObjectRequest request,
                      ClientException clientException,
                      ServiceException serviceException) {
                    OSSAsyncTask<PutObjectResult> req = requests.get(uploadId);
                    if (!waitUntilFinished && req != null) {
                      requests.remove(uploadId);
                    }

                    Map<String, Object> errorData = new HashMap<>();
                    if (clientException != null) {
                      errorData =
                          AliyunOssErrorHelper.toJson(uploadId, -500, clientException.getMessage());
                    } else if (serviceException != null) {
                      errorData =
                          AliyunOssErrorHelper.toJson(
                              uploadId,
                              Integer.parseInt(serviceException.getErrorCode()),
                              serviceException.getMessage());
                    }
                    Map<String, Object> data = new HashMap<>();
                    data.put("error", errorData);
                    updateObject(AliyunOssMethod.onUploadError, data);
                  }
                });
    if (waitUntilFinished) {
      task.waitUntilFinished();
    } else {
      requests.put(uploadId, task);
    }

    asyncRunnable(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("uploadId", uploadId);
          onSuccess(result, AliyunOssMethod.upload, data);
        });
  }

  private void cancelUpload(JSONObject param, Result result) throws JSONException {
    if (!AliyunOssClient.getInstance().checkInit(AliyunOssMethod.cancelUpload, result)) {
      return;
    }

    String uploadId = param.getString("uploadId");

    OSSAsyncTask<PutObjectResult> request = requests.get(uploadId);
    if (request != null && !request.isCanceled() && !request.isCompleted()) {
      request.cancel();
      requests.remove(uploadId);
    }

    asyncRunnable(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("uploadId", uploadId);
          onSuccess(result, AliyunOssMethod.cancelUpload, data);
        });
  }

  private void initMultipartUpload(JSONObject param, Result result) throws JSONException {
    if (!AliyunOssClient.getInstance().checkInit(AliyunOssMethod.initMultipartUpload, result)) {
      return;
    }

    String bucketName = param.getString("bucketName");
    String objectKey = param.getString("objectKey");
    String uploadId;
    try {
      // 初始化分片上传。
      // InitiateMultipartUploadRequest用于指定上传文件的名称以及上传文件所属的存储空间的名称。
      // objectKey等同于objectName，表示上传文件到OSS时需要指定包含文件后缀在内的完整路径，例如abc/efg/123.jpg。
      InitiateMultipartUploadRequest init =
          new InitiateMultipartUploadRequest(bucketName, objectKey);
      InitiateMultipartUploadResult initResult =
          AliyunOssClient.getInstance().client.initMultipartUpload(init);
      // initResult返回的结果中包含UploadId，UploadId用于唯一标识本次Multipart Upload事件。
      uploadId = initResult.getUploadId();
    } catch (Exception e) {
      asyncRunnable(() -> onError(result, null, e));
      return;
    }

    asyncRunnable(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("uploadId", uploadId);
          onSuccess(result, AliyunOssMethod.initMultipartUpload, data);
        });
  }

  private void multipartUpload(JSONObject param, Result result) throws JSONException {
    if (!AliyunOssClient.getInstance().checkInit(AliyunOssMethod.multipartUpload, result)) {
      return;
    }

    String uploadId = param.getString("uploadId");
    String bucketName = param.getString("bucketName");
    String objectKey = param.getString("objectKey");
    String filePath = param.getString("filePath");
    int partCount = param.getInt("partCount");

    String callbackParam = param.getString("callbackParam");
    String callbackVar = param.getString("callbackVar");

    long fileSize;
    try {
      RandomAccessFile raf = new RandomAccessFile(filePath, "r");
      fileSize = raf.length();
    } catch (Exception e) {
      asyncRunnable(() -> onError(result, uploadId, e));
      return;
    }

    // 设置单个Part的大小，单位为Byte，取值范围为100 KB~5 GB。
    int offset = (int) (fileSize / partCount);

    MultipartUploadRequest request = new MultipartUploadRequest(bucketName, objectKey, filePath);

    request.setPartSize(offset);

    // 上传回调。完成分片上传请求时可以设置CALLBACK_SERVER参数，请求完成后会向指定的Server
    // Address发送回调请求。可通过返回结果的completeResult.getServerCallbackReturnBody()查看servercallback结果。
    if (!callbackParam.isEmpty()) {
      Gson gson = new Gson();
      Map<String, String> callbackParamMap = new HashMap<>();
      Map<String, String> callbackVarMap = new HashMap<>();
      callbackParamMap = gson.fromJson(callbackVar, callbackParamMap.getClass());
      callbackVarMap = gson.fromJson(callbackVar, callbackVarMap.getClass());
      String callbackUrl = callbackParamMap.get("callbackUrl");
      if (callbackUrl != null && !callbackUrl.isEmpty()) {
        request.setCallbackParam(callbackParamMap);
        request.setCallbackVars(callbackVarMap);
      }
    }

    request.setProgressCallback(
        new AliyunOssWrapperCallBack<MultipartUploadRequest, CompleteMultipartUploadResult>(
            channel, AliyunOssMethod.onUploading, null) {
          @Override
          public void onProgress(MultipartUploadRequest request, long currentSize, long totalSize) {
            Map<String, Object> data = new HashMap<>();
            data.put("uploadId", uploadId);
            data.put("partCount", partCount);
            data.put("partNumber", (int) (currentSize / offset));
            data.put("totalByteSent", currentSize);
            data.put("totalBytesExpectedToSend", totalSize);
            updateObject(AliyunOssMethod.onMultipartUploading, data);
          }
        });

    asyncRunnable(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("uploadId", uploadId);
          onSuccess(result, AliyunOssMethod.multipartUpload, data);
        });

    OSSAsyncTask<CompleteMultipartUploadResult> task =
        AliyunOssClient.getInstance()
            .client
            .asyncMultipartUpload(
                request,
                new AliyunOssWrapperCallBack<MultipartUploadRequest, CompleteMultipartUploadResult>(
                    channel, AliyunOssMethod.upload, null) {

                  @Override
                  public void onSuccess(
                      MultipartUploadRequest req, CompleteMultipartUploadResult res) {
                    Map<String, Object> data = new HashMap<>();
                    data.put("uploadId", uploadId);
                    data.put("bucketName", bucketName);
                    data.put("objectKey", objectKey);
                    data.put("eTag", res.getETag());
                    data.put("requestId", res.getRequestId());
                    data.put("serverReturnJsonString", res.getServerCallbackReturnBody());
                    updateObject(AliyunOssMethod.onMultipartUploadSuccess, data);
                  }

                  @Override
                  public void onFailure(
                      MultipartUploadRequest request,
                      ClientException clientException,
                      ServiceException serviceException) {
                    Map<String, Object> errorData = new HashMap<>();
                    if (clientException != null) {
                      errorData =
                          AliyunOssErrorHelper.toJson(uploadId, -500, clientException.getMessage());
                    } else if (serviceException != null) {
                      errorData =
                          AliyunOssErrorHelper.toJson(
                              uploadId,
                              Integer.parseInt(serviceException.getErrorCode()),
                              serviceException.getMessage());
                    }
                    Map<String, Object> data = new HashMap<>();
                    data.put("error", errorData);
                    updateObject(AliyunOssMethod.onMultipartUploadError, data);
                  }
                });

    task.waitUntilFinished();
  }

  private void abortMultipartUpload(JSONObject param, Result result) throws JSONException {
    if (!AliyunOssClient.getInstance().checkInit(AliyunOssMethod.abortMultipartUpload, result)) {
      return;
    }

    String uploadId = param.getString("uploadId");
    String bucketName = param.getString("bucketName");
    String objectKey = param.getString("objectKey");

    try {
      AbortMultipartUploadRequest abort =
          new AbortMultipartUploadRequest(bucketName, objectKey, uploadId);
      AbortMultipartUploadResult abortResult =
          AliyunOssClient.getInstance().client.abortMultipartUpload(abort);
    } catch (Exception e) {
      asyncRunnable(() -> onError(result, uploadId, e));
      return;
    }

    asyncRunnable(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("uploadId", uploadId);
          onSuccess(result, AliyunOssMethod.abortMultipartUpload, data);
        });
  }

  private void listParts(JSONObject param, Result result) throws JSONException {
    if (!AliyunOssClient.getInstance().checkInit(AliyunOssMethod.listParts, result)) {
      return;
    }

    String uploadId = param.getString("uploadId");
    String bucketName = param.getString("bucketName");
    String objectKey = param.getString("objectKey");

    ListPartsRequest listParts;
    ListPartsResult listPartsResult;
    try {
      // 列举分片。
      listParts = new ListPartsRequest(bucketName, objectKey, uploadId);
      listPartsResult = AliyunOssClient.getInstance().client.listParts(listParts);
    } catch (Exception e) {
      asyncRunnable(() -> onError(result, uploadId, e));
      return;
    }

    List<PartETag> partETagList = new ArrayList<PartETag>();
    for (PartSummary part : listPartsResult.getParts()) {
      OSSLog.logInfo(part.toString());
      partETagList.add(new PartETag(part.getPartNumber(), part.getETag()));
    }

    asyncRunnable(
        () -> {
          Map<String, Object> data = new HashMap<>();
          data.put("uploadId", uploadId);
          onSuccess(result, AliyunOssMethod.listParts, data);
        });
  }
}
