#import <Foundation/Foundation.h>

#pragma mark - AliyunOssClient
static NSString *const AliyunOssMethodKeyEnableLog = @"enableLog";
static NSString *const AliyunOssMethodKeyInit = @"init";

#pragma mark - AliyunOssUpload
static NSString *const AliyunOssMethodKeyUpload = @"upload";
static NSString *const AliyunOssMethodKeyCancelUpload = @"cancelUpload";
static NSString *const AliyunOssMethodKeyInitMultipartUpload = @"initMultipartUpload";
static NSString *const AliyunOssMethodKeyMultipartUpload = @"multipartUpload";
static NSString *const AliyunOssMethodKeyAbortMultipartUpload = @"abortMultipartUpload";
static NSString *const AliyunOssMethodKeyListParts = @"listParts";

#pragma mark - AliyunOssUploadDelegate
static NSString *const AliyunOssMethodKeyOnUploading = @"onUploading";
static NSString *const AliyunOssMethodKeyOnUploadError = @"onUploadError";
static NSString *const AliyunOssMethodKeyOnUploadSuccess = @"onUploadSuccess";

static NSString *const AliyunOssMethodKeyOnMultipartUploading = @"onMultipartUploading";
static NSString *const AliyunOssMethodKeyOnMultipartUploadError = @"onMultipartUploadError";
static NSString *const AliyunOssMethodKeyOnMultipartUploadSuccess = @"onMultipartUploadSuccess";
