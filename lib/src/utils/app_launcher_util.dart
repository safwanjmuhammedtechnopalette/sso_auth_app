import 'dart:io';

import 'package:url_launcher/url_launcher.dart';

class AppLauncher {
  static final AppLauncher _instance = AppLauncher._internal();

  factory AppLauncher() => _instance;

  AppLauncher._internal();



// Launch target app with custom url scheme with session (token) as parameter.
void launchExternalApp(String url) async{

  final customUrlScheme =  Uri.parse(url);

  final isIos = Platform.isIOS;

final bool canLaunch  = await canLaunchUrl(customUrlScheme);

if (canLaunch) {
  await launchUrl(customUrlScheme,mode: LaunchMode.externalApplication);
} else {
// FallBack url based on platform (iOS/Android) to open the app store or play store.
  final fallbackUrl = isIos ? Uri.parse('https://example.com/fallback') :Uri.parse('https://example.com/fallback');
 await launchUrl(fallbackUrl);
}
}
}
