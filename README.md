# Map4D Navigation SDK for iOS

Turn-by-turn navigation for iOS with Map4D maps, route guidance, voice instructions, automatic rerouting, and route simulation.

## Requirements

- iOS 12.0 or later
- Xcode 12 or later, Swift tools 5.3
- Map4dMap 3.4.x and Map4dServices 2.6.x, installed automatically by your package manager

## Installation

### Swift Package Manager

In Xcode, choose **File > Add Package Dependencies** and enter:

```text
https://github.com/map4d/map4d-navigation-ios-sdk.git
```

Select version **1.4.1** or later and add the **Map4dNavigation** product to your application target.  
Map4dMap and Map4dServices are resolved and linked automatically.

For another Swift package, add:

```swift
.package(
    url: "https://github.com/map4d/map4d-navigation-ios-sdk.git",
    from: "1.4.1"
)
```

Then add this product to your target's `dependencies`:

```swift
.product(name: "Map4dNavigation", package: "map4d-navigation-ios-sdk")
```

### CocoaPods

Add to your `Podfile`:

```ruby
platform :ios, '12.0'
use_frameworks!

target 'YourApp' do
  pod 'Map4dNavigation', '~> 1.4'
end
```

Run `pod install --repo-update` and open the generated `.xcworkspace`.

Choose one package manager for the Map4D SDKs in each application to avoid duplicate frameworks.

## Configuration

Get access keys from the [Map4D developer portal](https://map.map4d.vn/developer/key) and add them to your application's `Info.plist`:

```xml
<key>Map4dMapAccessKey</key>
<string>YOUR_MAP_ACCESS_KEY</string>
<key>Map4dServicesAccessKey</key>
<string>YOUR_SERVICES_ACCESS_KEY</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Your location is used for turn-by-turn navigation.</string>
```

Request location permission before starting navigation. If your application navigates in the background, enable the **Location updates** and **Audio, AirPlay, and Picture in Picture** background modes in the application target. Configure the appropriate location authorization and usage descriptions for your application's background behavior.

## Usage

Fetch directions, then present the navigation controller from a view controller:

```swift
import UIKit
import CoreLocation
import Map4dServices
import Map4dNavigation

func startNavigation(from presenter: UIViewController) {
    let origin = MFLocationComponent(
        coordinate: CLLocationCoordinate2D(latitude: 16.0471, longitude: 108.2062)
    )
    let destination = MFLocationComponent(
        coordinate: CLLocationCoordinate2D(latitude: 16.0610, longitude: 108.2270)
    )
    let params = MFDirectionsParams(origin: origin, destination: destination)
    let service = MFDirectionsService()
    service.fetchDirections(with: params) { result, error in
        guard let result = result, let routes = result.routes, !routes.isEmpty else {
            print("Directions failed: \(String(describing: error))")
            return
        }

        DispatchQueue.main.async {
            let options = MFNavigationOptions()
            let navigation = MFNavigationViewController(
                directionsResult: result,
                routeIndex: 0,
                directionsParams: params
            )
            navigation.modalPresentationStyle = .fullScreen
            presenter.present(navigation, animated: true)
        }
    }
}
```

## License

Copyright (c) 2016–2026 IOTLink Ltd. All Rights Reserved.
