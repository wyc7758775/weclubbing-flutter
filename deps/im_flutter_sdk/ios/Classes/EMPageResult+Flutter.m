#import "EMPageResult+Flutter.h"

@implementation EMPageResult (Flutter)
- (NSDictionary *)toJson {
	NSMutableDictionary *data = [NSMutableDictionary dictionary];
	NSMutableArray *dataList = [NSMutableArray array];
	for (id<EaseToFlutterJson> obj in self.list) {
		[dataList addObject:[obj toJson]];
	}

	data[@"list"] = dataList;
	data[@"count"] = @(self.count);

	return data;
}
@end
