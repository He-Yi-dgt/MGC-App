import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CallPhone extends StatelessWidget {
  const CallPhone({super.key});
  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri uri = Uri.parse('tel:$phoneNumber');

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Call Phone")),
      body: SafeArea(
        child: Center(
          child: ElevatedButton(
            onPressed: () async {
              final Uri uri = Uri.parse('tel:089758527');

              await launchUrl(uri, mode: LaunchMode.externalApplication);
            },
            child: const Text('Call'),
          ),
        ),
      ),
    );
  }
}
