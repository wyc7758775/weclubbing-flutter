//
//  AliyunController.h
//  aliyun_oos_pro
//
//  Created by at on 2021/9/22.
//

#import <Flutter/Flutter.h>
#import <Foundation/Foundation.h>
#import <AliyunOSSiOS/OSSService.h>
#import "CustomTask.h"

NS_ASSUME_NONNULL_BEGIN

@interface AliyunController : NSObject

+ (AliyunController *)getInstance;

/// 初始化
- (void)initAliyun:(NSDictionary *)params setResult:(FlutterResult)result;

/// 上传文件
- (void)upload:(NSDictionary *)params setEvent:(FlutterEventSink)events;

/// 分片上传文件
- (void)multipartUpload:(NSDictionary *)params setEvent:(FlutterEventSink)events;

/// 下载文件
- (void)downLoad:(NSDictionary *)params setEvent:(FlutterEventSink)events;

@end

NS_ASSUME_NONNULL_END
