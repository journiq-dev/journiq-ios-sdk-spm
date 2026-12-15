Pod::Spec.new do |s|
  s.name                  = 'JourniqSDK'
  s.version               = '0.8.0'
  s.summary               = 'Journiq iOS SDK — deep linking, attribution, analytics, in-app notifications, and push.'
  s.homepage              = 'https://github.com/journiq-dev/journiq-ios-sdk-spm'
  # The license text is inline because the downloaded zip has no LICENSE file.
  s.license               = { :type => 'MIT', :text => File.read(File.join(__dir__, 'LICENSE')) }
  s.author                = { 'Journiq' => 'dev@journiq.io' }
  s.source                = {
    :http => "https://github.com/journiq-dev/journiq-ios-sdk-spm/releases/download/#{s.version}/JourniqSDK.xcframework.zip",
    :sha256 => 'a9f96d7a998394838c737c47be34111ee3551b1cde1efd26c2ca7400fe2fea6c'
  }
  s.vendored_frameworks   = 'JourniqSDK.xcframework'
  s.platform              = :ios, '14.0'
  s.swift_version         = '5.9'
end
