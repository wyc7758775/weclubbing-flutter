#import "GallerySaverPlugin.h"
#if __has_include(<gallery_saver/gallery_saver-Swift.h>)
#import <gallery_saver/gallery_saver-Swift.h>
#else
// Support project import fallback if the generated compatibility header
// is not copied when this plugin is created as a library.
// https://forums.swift.org/t/swift-static-libraries-dont-copy-generated-objective-c-header/19816
#import "gallery_saver-Swift.h"
#endif

@implementation GallerySaverPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  [SwiftGallerySaverPlugin registerWithRegistrar:registrar];
}
@end
