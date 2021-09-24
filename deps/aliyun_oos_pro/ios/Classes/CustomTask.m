//
//  CustomTask.m
//  aliyun_oos_pro
//
//  Created by at on 2021/9/23.
//

#import "CustomTask.h"

@implementation CustomTask

- (instancetype)initWithAgrs:(NSString *)taskId ossTask:(OSSTask *)putTask onSuccess:(void (^)(NSString * _Nonnull))success onFail:(void (^)(NSString * _Nonnull, NSString *))fail{
    if (self = [super init]) {
        _taskId = taskId;
        _putTask = putTask;
        
        [putTask continueWithBlock:^id(OSSTask *task) {
            if (!task.error) {
                NSLog(@"上传成功");
                success(taskId);
            } else {
                NSLog(@"upload object failed, error: %@" , task.error);
                fail(taskId,[[NSString alloc] initWithFormat:@"%@",task.error]);
            }
            return nil;
        }];
    }

    return self;
}

- (instancetype)initByMultipart:(NSString *)taskId ossTask:(OSSTask *)putTask onSuccess:(void (^)(NSString * _Nonnull, NSString * _Nonnull))success onFail:(void (^)(NSString * _Nonnull, NSString * _Nonnull))fail{
    if (self = [super init]) {
        _taskId = taskId;
        _putTask = putTask;
        
        [putTask continueWithBlock:^id(OSSTask *task) {
            if (!task.error) {
                OSSCompleteMultipartUploadResult * result = task.result;
                NSLog(@"server call back return : %@", result.serverReturnJsonString);
                success(taskId,result.serverReturnJsonString);
            } else {
                NSLog(@"server call back return : %@", task.error);
                fail(taskId,[[NSString alloc] initWithFormat:@"%@",task.error]);
            }
            return nil;
        }];
    }

    return self;
}

@end
