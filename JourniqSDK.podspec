Pod::Spec.new do |s|
  s.name                  = 'JourniqSDK'
  s.version               = '0.7.0'
  s.summary               = 'Journiq iOS SDK — deep linking, attribution, analytics, in-app notifications, and push.'
  s.homepage              = 'https://github.com/journiq-dev/journiq-ios-sdk-spm'
  s.license               = { :type => 'MIT', :file => 'LICENSE' }
  s.author                = { 'Journiq' => 'dev@journiq.io' }
  s.source                = {
    :http => "https://github.com/journiq-dev/journiq-ios-sdk-spm/releases/download/#{s.version}/JourniqSDK.xcframework.zip",
    :sha256 => '9c4c814c4a2cb9c0c7198717f3cbe5c9af6e6385e8cac9545b2228b8c0671554'
  }
  s.vendored_frameworks   = 'JourniqSDK.xcframework'
  s.platform              = :ios, '14.0'
  s.swift_version         = '5.9'
end
