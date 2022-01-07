#import "FlutterEsignPlugin.h"

@implementation FlutterEsignPlugin

FlutterMethodChannel *channel = nil;

+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
	channel = [FlutterMethodChannel
	           methodChannelWithName:@"flutter_esign"
	           binaryMessenger:[registrar messenger]];
	FlutterEsignPlugin *instance = [[FlutterEsignPlugin alloc] init];
	[registrar addMethodCallDelegate:instance channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
	if ([@"sign" isEqualToString:call.method]) {
		NSString* url = call.arguments[@"url"];
		UIViewController *viewController = [UIApplication sharedApplication].keyWindow.rootViewController;
		FlutterEsignViewController *ctrl = [[FlutterEsignViewController alloc] init];
		ctrl.modalPresentationStyle = UIModalPresentationFullScreen;
		ctrl.realnameUrl = url;
        UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:ctrl];
        nav.navigationBar.barTintColor = [UIColor whiteColor];
        nav.modalPresentationStyle = UIModalPresentationFullScreen;
		[viewController presentViewController:nav animated:YES completion:nil];
		result(nil);
	} else {
		result(FlutterMethodNotImplemented);
	}
}

- (void)businessNode:(id)pramas {
	[channel invokeMethod:@"onResult" arguments:pramas];
}

@end
