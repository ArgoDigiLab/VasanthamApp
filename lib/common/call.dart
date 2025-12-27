import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CallUtils {
  static Future<void> openDialer(String phoneNumber) async {
    final uri = Uri.parse('tel:$phoneNumber');

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<void> openWhatsApp(String phoneNumber) async {
    final uri = Uri.parse('https://wa.me/$phoneNumber');

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

class CallScaffold extends StatelessWidget {
  final Widget body;
  final Drawer? drawer;
  final AppBar? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;

  const CallScaffold({
    super.key,
    required this.body,
    this.drawer,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: drawer,
      appBar: appBar,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: body,
        ),
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
