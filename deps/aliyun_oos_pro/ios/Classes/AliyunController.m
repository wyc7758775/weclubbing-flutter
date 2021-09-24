//
//  AliyunController.m
//  aliyun_oos_pro
//
//  Created by at on 2021/9/22.
//

#import "AliyunController.h"

@implementation AliyunController

OSSClient *client;

NSMutableDictionary *taskMap;

static AliyunController *controller = nil;


+ (instancetype)getInstance {
    if(controller == nil){
        controller = [[AliyunController alloc]init];
        taskMap = [[NSMutableDictionary alloc]init];
    }
    return  controller;
}

- (void)initAliyun:(NSDictionary *)params setResult:(FlutterResult)result{
    NSString *serviceUrl = params[@"serviceUrl"];
    NSString *endpoint = params[@"endpoint"];
    
    OSSAuthCredentialProvider *provide = [[OSSAuthCredentialProvider alloc]initWithAuthServerUrl:serviceUrl];
    
    client = [[OSSClient alloc]initWithEndpoint:endpoint credentialProvider:provide];
    
    NSDictionary *dic = @{@"type":@"init",@"result":@"ok"};
    
    result(dic);
}

- (void)upload:(NSDictionary *)params setEvent:(FlutterEventSink)events{
    NSString *taskId = [self createCUID];
    NSString *path = params[@"path"];
    NSString *bucketObject = @"";
    if([params objectForKey:@"bucketObject"]){
        bucketObject = params[@"bucketObject"];
        if(![bucketObject hasSuffix:@"/"] && [bucketObject length] > 0){
            bucketObject = [bucketObject stringByAppendingString:@"/"];
        }
    }
    NSString *fileName = params[@"fileName"];
    NSString *bucket = params[@"bucket"];
    NSString *objectKey = [[NSString alloc]initWithFormat:@"%@%@",bucketObject,fileName];
    
    events(@{@"type":@"create",@"uploadId":taskId});
    
    OSSPutObjectRequest * put = [OSSPutObjectRequest new];
    
    put.bucketName = bucket;
    put.objectKey = objectKey;
    put.uploadingData = [NSData dataWithContentsOfFile:path];
    put.uploadProgress = ^(int64_t bytesSent, int64_t totalByteSent, int64_t totalBytesExpectedToSend) {
        NSLog(@"%lld, %lld, %lld", bytesSent, totalByteSent, totalBytesExpectedToSend);
        
        NSNumber *longNumber = [NSNumber numberWithLong:totalByteSent];
        NSString *done = [longNumber stringValue];
        
        longNumber = [NSNumber numberWithLong:totalBytesExpectedToSend];
        NSString *total = [longNumber stringValue];
        
        events(@{@"type":@"progress",@"done":done,@"total":total});
    };
    
    OSSTask * putTask = [client putObject:put];
    
    CustomTask *customTask = [[CustomTask alloc]initWithAgrs:taskId ossTask:putTask onSuccess:^(NSString * taskId) {
        NSString *url = [[NSString alloc]initWithFormat:@"%@%@",bucketObject,fileName];
        events(@{@"type":@"success",@"url":url});
        [self removeTask:taskId];
    } onFail:^(NSString * taskId, NSString *error) {
        
        events(@{@"type":@"success",@"error":error});
        [self removeTask:taskId];
        
    }];
    
    [taskMap setValue:put forKey:taskId];
}

- (void) multipartUpload:(NSDictionary *)params setEvent:(FlutterEventSink)events{
    
    //NSString *taskId = params[@"taskId"];
    NSString *taskId = @"";
    NSString *path = params[@"path"];
    NSString *bucketObject = @"";
    if([params objectForKey:@"bucketObject"]){
        bucketObject = params[@"bucketObject"];
        if(![bucketObject hasSuffix:@"/"] && [bucketObject length] > 0){
            bucketObject = [bucketObject stringByAppendingString:@"/"];
        }
    }
    NSString *fileName = params[@"fileName"];
    NSString *bucket = params[@"bucket"];
    NSString *objectKey = [[NSString alloc]initWithFormat:@"%@%@",bucketObject,fileName];
    
    OSSInitMultipartUploadRequest * init = [OSSInitMultipartUploadRequest new];
    init.bucketName = bucket;
    init.objectKey = objectKey;
    OSSTask * initTask = [client multipartUploadInit:init];
    [initTask waitUntilFinished];
    if (!initTask.error) {
        OSSInitMultipartUploadResult * result = initTask.result;
        taskId = result.uploadId;
    } else {
        taskId = [self createCUID];
    }
    
    events(@{@"type":@"create",@"uploadId":taskId});
    
    OSSResumableUploadRequest * resumableUpload = [OSSResumableUploadRequest new];
    resumableUpload.bucketName = bucket;
    resumableUpload.objectKey = objectKey;
    resumableUpload.partSize = 1024 * 1024;
    resumableUpload.uploadProgress = ^(int64_t bytesSent, int64_t totalByteSent, int64_t totalBytesExpectedToSend) {
        NSLog(@"%lld, %lld, %lld", bytesSent, totalByteSent, totalBytesExpectedToSend);
        NSNumber *longNumber = [NSNumber numberWithLong:totalByteSent];
        NSString *done = [longNumber stringValue];
        
        longNumber = [NSNumber numberWithLong:totalBytesExpectedToSend];
        NSString *total = [longNumber stringValue];
        
        events(@{@"type":@"progress",@"done":done,@"total":total});
    };

    resumableUpload.uploadingFileURL = [NSURL fileURLWithPath:path];
    NSString *cachesDir = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) firstObject];
    resumableUpload.recordDirectoryPath = cachesDir;//记录断点的文件路径
    
    resumableUpload.callbackVar = @{};
    resumableUpload.callbackParam = @{};
    OSSTask * resumeTask = [client resumableUpload:resumableUpload];
    
    
    CustomTask *customTask = [[CustomTask alloc]initByMultipart:taskId ossTask:resumeTask onSuccess:^(NSString * taskId, NSString * url) {
        
        url = [[NSString alloc]initWithFormat:@"%@%@",bucketObject,fileName];
        events(@{@"type":@"success",@"url":url});
        
    } onFail:^(NSString * taskId, NSString * error) {
        events(@{@"type":@"success",@"error":error});
        [self removeTask:taskId];
    }];
    
    [taskMap setValue:customTask forKey:taskId];
    
}

-(void)cancelTask:(NSString *)taskId{
    if(taskMap[taskId] != nil){
        OSSPutObjectRequest *put = taskMap[taskId];
        if(![put isCancelled]){
            [put cancel];
            
            [self removeTask:taskId];
        }
        
    }

}

-(void)removeTask:(NSString *)taskId{
    if(taskMap[taskId] != nil){
        [taskMap removeObjectForKey:taskId];
    }
}

- (void)downLoad:(NSDictionary *)params setEvent:(FlutterEventSink)events{
 
    NSString *taskId = [self createCUID];
    NSString *path = params[@"path"];
    
    NSString *objectKey = params[@"objectKey"];
    NSString *bucket = params[@"bucket"];
    
    OSSGetObjectRequest * request = [OSSGetObjectRequest new];

    // 必填字段。
    request.bucketName = bucket;
    request.objectKey = objectKey;
    
    events(@{@"type":@"create",@"uploadId":taskId});

    // 可选字段。
    request.downloadProgress = ^(int64_t bytesWritten, int64_t totalBytesWritten, int64_t totalBytesExpectedToWrite) {
        // 当前下载段长度、当前已经下载总长度、一共需要下载的总长度。
        NSLog(@"%lld, %lld, %lld", bytesWritten, totalBytesWritten, totalBytesExpectedToWrite);
        NSNumber *longNumber = [NSNumber numberWithLong:totalBytesWritten];
        NSString *done = [longNumber stringValue];
        
        longNumber = [NSNumber numberWithLong:totalBytesExpectedToWrite];
        NSString *total = [longNumber stringValue];
        
        events(@{@"type":@"progress",@"done":done,@"total":total});
    };
    // request.range = [[OSSRange alloc] initWithStart:0 withEnd:99]; // bytes=0-99，指定范围下载。
    request.downloadToFileURL = [NSURL fileURLWithPath:path]; // 如果需要直接下载到文件，需要指明目标文件地址。

    OSSTask * getTask = [client getObject:request];

    [getTask continueWithBlock:^id(OSSTask *task) {
        if (!task.error) {
            NSLog(@"download object success!");
            OSSGetObjectResult * getResult = task.result;
            NSLog(@"download result: %@", getResult.downloadedData);
        } else {
            NSLog(@"download object failed, error: %@" ,task.error);
        }
        return nil;
    }];
    
}

- (NSString *)createCUID{

    CFUUIDRef uuid_ref = CFUUIDCreate(NULL);
    
    CFStringRef uuid_string_ref= CFUUIDCreateString(NULL, uuid_ref);
    
    NSString *uuid = [NSString stringWithString:(__bridge NSString *)uuid_string_ref];
    
    CFRelease(uuid_ref);
    
    CFRelease(uuid_string_ref);
    
    return [uuid lowercaseString];

}

@end
