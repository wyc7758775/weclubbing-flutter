#import "AliyunOssUpload.h"
#import "AliyunOssClient.h"
#import "AliyunOssMethod.h"

@implementation AliyunOssUpload

static NSMutableDictionary *requests;

#pragma mark - FlutterPlugin

- (instancetype)initWithChannelName:(NSString *)aChannelName
        registrar:(NSObject<FlutterPluginRegistrar>*)registrar {
	if(self = [super initWithChannelName:aChannelName
	           registrar:registrar]) {
		requests = [[NSMutableDictionary alloc] init];
	}
	return self;
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
	if ([AliyunOssMethodKeyUpload isEqualToString:call.method]) {
		[self upload:call result:result];
	} else if ([AliyunOssMethodKeyCancelUpload isEqualToString:call.method]) {
		[self cancelUpload:call result:result];
	} else if ([AliyunOssMethodKeyInitMultipartUpload isEqualToString:call.method]) {
		[self initMultipartUpload:call result:result];
	} else if ([AliyunOssMethodKeyMultipartUpload isEqualToString:call.method]) {
		[self multipartUpload:call result:result];
	} else if ([AliyunOssMethodKeyAbortMultipartUpload isEqualToString:call.method]) {
		[self abortMultipartUpload:call result:result];
	} else if ([AliyunOssMethodKeyListParts isEqualToString:call.method]) {
		[self listParts:call result:result];
	} else {
		result(FlutterMethodNotImplemented);
	}
}

#pragma mark - Actions

- (void)upload:(FlutterMethodCall *)call result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	if (![AliyunOssClient.getInstance checkInit:AliyunOssMethodKeyUpload result:result]) {
		return;
	}

	NSString *uploadId = call.arguments[@"uploadId"];
	NSString *bucketName = call.arguments[@"bucketName"];
	NSString *objectKey = call.arguments[@"objectKey"];
	NSString *filePath = call.arguments[@"filePath"];
	BOOL waitUntilFinished = [call.arguments[@"waitUntilFinished"] boolValue];

	NSString *callbackParam = call.arguments[@"callbackParam"];
	NSString *callbackVar = call.arguments[@"callbackVar"];

	OSSPutObjectRequest *request = [OSSPutObjectRequest new];
	request.bucketName = bucketName;
	request.objectKey = objectKey;
	request.uploadingFileURL = [NSURL fileURLWithPath:filePath];

	// （可选）设置contentType。
	// put.contentType = @"application/octet-stream";
	// （可选）设置contentMd5校验。
	// 设置文件路径的contentMd5校验。
	// put.contentMd5 = [OSSUtil base64Md5ForFilePath:filePath];
	// 设置二进制数据的contentMd5校验。
	// put.contentMd5 = [OSSUtil base64Md5ForData:<NSData *>];

	if (callbackParam) {
		NSDictionary * param = [AliyunOssWrapper convert2DictionaryWithJSONString:callbackParam];
		if (param[@"callbackUrl"]) {
			// 设置回调参数
			request.callbackParam = param;
			// 设置自定义变量
			request.callbackVar = [AliyunOssWrapper convert2DictionaryWithJSONString:callbackVar];
		}
	}

	request.uploadProgress = ^(int64_t bytesSent, int64_t totalByteSent, int64_t totalBytesExpectedToSend) {
		NSDictionary *arguments = @{
			@"uploadId": uploadId,
			@"totalByteSent": @(totalByteSent),
			@"totalBytesExpectedToSend": @(totalBytesExpectedToSend)
		};
		[weakSelf wrapperInvokeMethod:AliyunOssMethodKeyOnUploading
		 uploadId:uploadId
		 error:nil
		 object:arguments];
	};

//    request.uploadRetryCallback = ^(int64_t bytesSent, int64_t totalByteSent, int64_t totalBytesExpectedToSend) {
//        NSDictionary *arguments = @{
//            @"uploadId": uploadId,
//            @"totalByteSent": @(totalByteSent),
//            @"totalBytesExpectedToSend": @(totalBytesExpectedToSend)
//        };
//        [weakSelf wrapperInvokeMethod:AliyunOssMethodKeyOnUploading
//         error:nil
//         object:arguments];
//    };

	// 配置可选字段。
	// put.contentType = @"application/octet-stream";
	// put.contentMd5 = @"";
	// put.contentEncoding = @"";
	// put.contentDisposition = @"";
	// 可以在上传文件时设置文件元数据或者HTTP头部。
	// put.objectMeta = [NSMutableDictionary dictionaryWithObjectsAndKeys:@"value1", @"x-oss-meta-name1", nil];

	OSSTask *task = [AliyunOssClient.getInstance.client putObject:request];
	[task continueWithBlock:^id (OSSTask *task) {
	         OSSPutObjectRequest *request = [requests valueForKey:uploadId];
	         if (!waitUntilFinished && request) {
			 [requests removeObjectForKey:uploadId];
		 }
	         OSSPutObjectResult * ossResult = task.result;
	         NSMutableDictionary *arguments = [[NSMutableDictionary alloc] init];
	         arguments[@"uploadId"]=uploadId;
	         arguments[@"bucketName"] = bucketName;
	         arguments[@"objectKey"] = objectKey;
	         if (ossResult.eTag != nil) {
			 arguments[@"eTag"] = ossResult.eTag;
		 }
	         if (ossResult.requestId != nil) {
			 arguments[@"requestId"] = ossResult.requestId;
		 }
	         if (ossResult.serverReturnJsonString != nil) {
			 arguments[@"serverReturnJsonString"] = ossResult.serverReturnJsonString;
		 }
	         if(task.error) {
			 [weakSelf wrapperInvokeMethod:AliyunOssMethodKeyOnUploadError
			  uploadId:uploadId
			  error:task.error
			  object:arguments];
		 } else {
			 [weakSelf wrapperInvokeMethod:AliyunOssMethodKeyOnUploadSuccess
			  uploadId:uploadId
			  error:nil
			  object:arguments];
		 }
	         return nil;
	 }];

	if (waitUntilFinished) {
		[task waitUntilFinished];
	} else {
		[requests setObject:request forKey:uploadId];
	}

	[weakSelf wrapperCallBack:result
	 channelName:AliyunOssMethodKeyUpload
	 uploadId:uploadId
	 error:nil
	 object:@{
	         @"uploadId": uploadId
	}];
}

- (void)cancelUpload:(FlutterMethodCall *)call result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	if (![AliyunOssClient.getInstance checkInit:AliyunOssMethodKeyInitMultipartUpload result:result]) {
		return;
	}

	NSString *uploadId = call.arguments[@"uploadId"];
	if (uploadId) {
		OSSPutObjectRequest *request = [requests valueForKey:uploadId];
		if (request && ![request isCancelled]) {
			[request cancel];
			[requests removeObjectForKey:uploadId];
		}
	}

	[weakSelf wrapperCallBack:result
	 channelName:AliyunOssMethodKeyInitMultipartUpload
	 uploadId:uploadId
	 error:nil
	 object:@{
	         @"uploadId": uploadId
	}];
}

- (void)initMultipartUpload:(FlutterMethodCall *)call result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	if (![AliyunOssClient.getInstance checkInit:AliyunOssMethodKeyInitMultipartUpload result:result]) {
		return;
	}

	NSString *bucketName = call.arguments[@"bucketName"];
	NSString *objectKey = call.arguments[@"objectKey"];

	OSSInitMultipartUploadRequest * init = [OSSInitMultipartUploadRequest new];
	init.bucketName = bucketName;
	init.objectKey = objectKey;
	// init.contentType = @"application/octet-stream";
	// multipartUploadInit返回的结果中包含UploadId，UploadId是分片上传的唯一标识。
	OSSTask * initTask = [AliyunOssClient.getInstance.client multipartUploadInit:init];
	[initTask waitUntilFinished];
	OSSInitMultipartUploadResult * initResult = initTask.result;

	[weakSelf wrapperCallBack:result
	 channelName:AliyunOssMethodKeyInitMultipartUpload
	 uploadId:nil
	 error:initTask.error
	 object:@{
	         @"uploadId": initResult.uploadId
	}];
}

- (void)multipartUpload:(FlutterMethodCall *)call result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	if (![AliyunOssClient.getInstance checkInit:AliyunOssMethodKeyMultipartUpload result:result]) {
		return;
	}

	NSString *bucketName = call.arguments[@"bucketName"];
	NSString *objectKey = call.arguments[@"objectKey"];
	NSString *filePath = call.arguments[@"filePath"];
	NSString *uploadId = call.arguments[@"uploadId"];
	int partCount = [call.arguments[@"partCount"] intValue];

	NSString *callbackParam = call.arguments[@"callbackParam"];
	NSString *callbackVar = call.arguments[@"callbackVar"];

	[weakSelf wrapperCallBack:result
	 channelName:AliyunOssMethodKeyMultipartUpload
	 uploadId:uploadId
	 error:nil
	 object:@{
	         @"uploadId": uploadId
	}];

	__block NSMutableArray * partInfos = [NSMutableArray new];
	// 指定要上传的文件。
//	NSString * path = [NSHomeDirectory() stringByAppendingPathComponent:filePath];
	// 获取文件大小。
	uint64_t fileSize = [[[NSFileManager defaultManager] attributesOfItemAtPath:filePath error:nil] fileSize];
	// 设置分片大小。
	uint64_t offset = fileSize/partCount;
	for (int i = 1; i <= partCount; i++) {
		OSSUploadPartRequest * uploadPart = [OSSUploadPartRequest new];
		uploadPart.bucketName = bucketName;
		uploadPart.objectkey = objectKey;
		uploadPart.uploadId = uploadId;
		uploadPart.partNumber = i;

//		uploadPart.contentMd5 = [OSSUtil fileMD5String:path];

		NSFileHandle* readHandle = [NSFileHandle fileHandleForReadingAtPath:filePath];
		[readHandle seekToFileOffset:offset * (i - 1)];

		NSData* data = [readHandle readDataOfLength:offset];
		uploadPart.uploadPartData = data;

		uploadPart.uploadPartProgress = ^(int64_t bytesSent, int64_t totalByteSent, int64_t totalBytesExpectedToSend) {
		        NSDictionary *arguments = @{
		                @"uploadId": uploadId,
		                @"partCount": @(partCount),
		                @"partNumber": @(i),
		                @"totalByteSent": @(totalByteSent),
		                @"totalBytesExpectedToSend": @(totalBytesExpectedToSend)
			};
		        [weakSelf wrapperInvokeMethod:AliyunOssMethodKeyOnMultipartUploading
		         uploadId:uploadId
		         error:nil
		         object:arguments];
		};

		OSSTask * uploadPartTask = [AliyunOssClient.getInstance.client uploadPart:uploadPart];

		[uploadPartTask waitUntilFinished];

		if (!uploadPartTask.error) {
			OSSUploadPartResult * result = uploadPartTask.result;
			uint64_t fileSize = [[[NSFileManager defaultManager] attributesOfItemAtPath:uploadPart.uploadPartFileURL.absoluteString error:nil] fileSize];
			[partInfos addObject:[OSSPartInfo partInfoWithPartNum:i eTag:result.eTag size:fileSize crc64:0]];
		} else {
			[weakSelf wrapperInvokeMethod:AliyunOssMethodKeyOnMultipartUploadError
			 uploadId:uploadId
			 error:uploadPartTask.error
			 object:@{
			         @"uploadId": uploadId
			}];
			return;
		}
	}

	OSSCompleteMultipartUploadRequest * complete = [OSSCompleteMultipartUploadRequest new];
	complete.bucketName = bucketName;
	complete.objectKey = objectKey;
	complete.uploadId = uploadId;
	complete.partInfos = partInfos;

	if (callbackParam) {
		NSDictionary * param = [AliyunOssWrapper convert2DictionaryWithJSONString:callbackParam];
		if (param[@"callbackUrl"]) {
			// 设置回调参数
			complete.callbackParam = param;
			// 设置自定义变量
			complete.callbackVar = [AliyunOssWrapper convert2DictionaryWithJSONString:callbackVar];
		}
	}

	OSSTask * completeTask = [AliyunOssClient.getInstance.client completeMultipartUpload:complete];

	[[completeTask continueWithBlock:^id (OSSTask *task) {
	          OSSCompleteMultipartUploadResult * ossResult = task.result;
	          NSMutableDictionary *arguments = [[NSMutableDictionary alloc] init];
	          arguments[@"uploadId"] = uploadId;
	          arguments[@"bucketName"] = bucketName;
	          arguments[@"objectKey"] = objectKey;
	          arguments[@"partCount"] = @(partCount);
	          if (ossResult.eTag != nil) {
			  arguments[@"eTag"] = ossResult.eTag;
		  }
	          if (ossResult.requestId != nil) {
			  arguments[@"requestId"] = ossResult.requestId;
		  }
	          if (ossResult.serverReturnJsonString != nil) {
			  arguments[@"serverReturnJsonString"] = ossResult.serverReturnJsonString;
		  }
	          if (task.error) {
			  [weakSelf wrapperInvokeMethod:AliyunOssMethodKeyOnMultipartUploadError
			   uploadId:uploadId
			   error:task.error
			   object:arguments];

		  } else {
			  [weakSelf wrapperInvokeMethod:AliyunOssMethodKeyOnMultipartUploadSuccess
			   uploadId:uploadId
			   error:nil
			   object:arguments];
		  }
	          return nil;
	  }] waitUntilFinished];
}

- (void)abortMultipartUpload:(FlutterMethodCall *)call result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	if (![AliyunOssClient.getInstance checkInit:AliyunOssMethodKeyAbortMultipartUpload result:result]) {
		return;
	}

	NSString *bucketName = call.arguments[@"bucketName"];
	NSString *objectKey = call.arguments[@"objectKey"];
	NSString *uploadId = call.arguments[@"uploadId"];

	OSSAbortMultipartUploadRequest * abort = [OSSAbortMultipartUploadRequest new];
	abort.bucketName = bucketName;
	abort.objectKey = objectKey;
	abort.uploadId = uploadId;
	OSSTask * abortTask = [AliyunOssClient.getInstance.client abortMultipartUpload:abort];

	[abortTask waitUntilFinished];

	[weakSelf wrapperCallBack:result
	 channelName:AliyunOssMethodKeyAbortMultipartUpload
	 uploadId:uploadId
	 error:abortTask.error
	 object:@{
	         @"uploadId": uploadId
	}];
}

- (void)listParts:(FlutterMethodCall *)call result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	if (![AliyunOssClient.getInstance checkInit:AliyunOssMethodKeyListParts result:result]) {
		return;
	}

	NSString *bucketName = call.arguments[@"bucketName"];
	NSString *objectKey = call.arguments[@"objectKey"];
	NSString *uploadId = call.arguments[@"uploadId"];

	OSSListPartsRequest * listParts = [OSSListPartsRequest new];
	listParts.bucketName = bucketName;
	listParts.objectKey = objectKey;
	listParts.uploadId =  uploadId;
	OSSTask * listPartTask = [AliyunOssClient.getInstance.client listParts:listParts];

	[listPartTask continueWithBlock:^id (OSSTask *task) {
	         if (!task.error) {
			 OSSListPartsResult * listPartResult = task.result;
			 for (NSDictionary * partInfo in listPartResult.parts) {
				 NSLog(@"each part: %@", partInfo);
			 }
		 } else {
		 }

	         [weakSelf wrapperCallBack:result
	          channelName:AliyunOssMethodKeyListParts
	          uploadId:uploadId
	          error:task.error
	          object:@{
	                  @"uploadId": uploadId
		 }];
	         return nil;
	 }];
}

@end
