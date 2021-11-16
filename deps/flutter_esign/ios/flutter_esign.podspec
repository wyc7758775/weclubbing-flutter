#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flutter_esign.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'flutter_esign'
  s.version          = '0.0.1'
  s.summary          = 'A new flutter plugin project.'
  s.description      = <<-DESC
A new flutter plugin project.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.public_header_files = 'Classes/**/*.h'
  s.dependency 'Flutter'
  s.dependency 'AFNetworking', '~> 4.0.1' 
  s.dependency 'Masonry', '~> 1.1.0'
  s.dependency 'YYModel', '~> 1.0.4'
  s.dependency 'YYCache', '~> 1.0.4'
  s.dependency 'MBProgressHUD', '~> 1.1.0'
  s.dependency 'SDWebImage', '~> 5.0.4'

  s.vendored_frameworks = ['EsignSDK/EsignSDK.framework']
  s.resources = ['EsignSDK/EsignSDKRes.bundle']

  s.platform = :ios, '10.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
end
