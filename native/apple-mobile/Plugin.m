#import "SurfaceApplePlugin.h"
#import <MapKit/MapKit.h>

@interface SurfaceMap : UIViewController
@end
@implementation SurfaceMap
- (void)closeMap { [self dismissViewControllerAnimated:YES completion:nil]; }
@end

SURFACE_APPLE_PLUGIN(native_maps, ^(NSString *op, NSDictionary *args, SurfaceCompletion done) {
    if ([op isEqualToString:@"search"] && [args[@"query"] isKindOfClass:NSString.class]) {
        NSURLComponents *url = [NSURLComponents componentsWithString:@"https://maps.apple.com/"];
        url.queryItems = @[[NSURLQueryItem queryItemWithName:@"q" value:args[@"query"]]];
        [UIApplication.sharedApplication openURL:url.URL options:@{} completionHandler:^(BOOL ok) { done(@(ok), nil); }];
        return;
    }
    if (![args[@"latitude"] isKindOfClass:NSNumber.class] || ![args[@"longitude"] isKindOfClass:NSNumber.class] ||
        (args[@"label"] && ![args[@"label"] isKindOfClass:NSString.class])) { done(nil, @"Invalid map arguments"); return; }
    CLLocationCoordinate2D point = CLLocationCoordinate2DMake([args[@"latitude"] doubleValue], [args[@"longitude"] doubleValue]);
    if (!CLLocationCoordinate2DIsValid(point)) { done(nil, @"Invalid coordinates"); return; }
    if ([op isEqualToString:@"open"]) {
        UIViewController *host = surface_apple_presenter();
        if (!host || ![args[@"zoom"] isKindOfClass:NSNumber.class] || [args[@"zoom"] intValue] < 2 ||
            [args[@"zoom"] intValue] > 19) { done(nil, @"Map unavailable or invalid zoom"); return; }
        SurfaceMap *page = [SurfaceMap new];
        page.title = args[@"label"];
        page.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc]
            initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:page action:@selector(closeMap)];
        MKMapView *map = [[MKMapView alloc] initWithFrame:host.view.bounds];
        page.view = map;
        MKPointAnnotation *pin = [MKPointAnnotation new];
        pin.coordinate = point;
        pin.title = args[@"label"];
        [map addAnnotation:pin];
        double span = MIN(179, 360 * CGRectGetWidth(map.bounds) / (256 * exp2([args[@"zoom"] doubleValue])));
        map.region = MKCoordinateRegionMake(point, MKCoordinateSpanMake(span, span));
        [host presentViewController:[[UINavigationController alloc] initWithRootViewController:page]
            animated:YES completion:^{ done(@YES, nil); }];
        return;
    }
    BOOL directions = [op isEqualToString:@"directions"];
    if (!directions && ![op isEqualToString:@"show"]) { done(nil, @"Unknown map operation"); return; }
    MKMapItem *item = [[MKMapItem alloc] initWithPlacemark:[[MKPlacemark alloc] initWithCoordinate:point]];
    item.name = args[@"label"];
    NSDictionary *options = directions ? @{MKLaunchOptionsDirectionsModeKey:MKLaunchOptionsDirectionsModeDefault} : @{};
    done(@([item openInMapsWithLaunchOptions:options]), nil);
})
