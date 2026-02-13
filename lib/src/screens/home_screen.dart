import 'package:flutter/material.dart';
import 'package:sso_auth_app/src/utils/app_launcher_util.dart';
import 'package:sso_auth_app/src/utils/token_util.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      floatingActionButton: FloatingActionButton.large(onPressed: (){
        final token = TokenUtil.generateToken(16);
        // final targetUrlScheme = 'care://auth?token=$token';
        final String ssoForcedUrl = "https://guardianangel.uat.alayacare.ca/api/v1/auth/cognito/saml/login";
       String uat = 'guardianangel.uat';
       String uatUrl = "https://$uat.alayacare.com/familyportal#/login";

        final targetUrlScheme  = "https://$uat.alayacare.com/familyportal#/login";


        print('Generated Token: $token');
        print('Target URL Scheme: $targetUrlScheme');

        // Launch target app with custom url scheme with session (token) as parameter.
        AppLauncher().launchExternalApp("https://gahc.alayacare.com/familyportal");

      }, child: const Icon(Icons.flight_takeoff),),
      appBar: AppBar(
        title: const Text('Home Screen'),
      ),
      body: const Center(
        child: Text('Welcome to the Home Screen!'),
      ),
    );
  }
}