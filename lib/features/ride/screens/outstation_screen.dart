import 'package:flutter/material.dart';
import 'package:vasantham/common/call.dart';
import 'package:vasantham/theme/colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class OutstationScreen extends StatelessWidget {
  const OutstationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CallScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Outstation'),
        backgroundColor: AppColors.lightGrey,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Enhanced Image Placeholder
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.map_outlined,
                  size: 80,
                  color: AppColors.yellow,
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'Plan your Outstation Trip',
                textAlign: TextAlign.center,
                style: GoogleFonts.manrope(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.head1,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'For outstation bookings, please contact our support team directly to get the best rates and customized packages.',
                textAlign: TextAlign.center,
                style: GoogleFonts.mukta(
                  fontSize: 16,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              // Call Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final Uri launchUri = Uri(
                      scheme: 'tel',
                      path: '+919999999999',
                    );
                    if (await canLaunchUrl(launchUri)) {
                      await launchUrl(launchUri);
                    }
                  },
                  icon: const Icon(Icons.call, color: Colors.black),
                  label: Text(
                    'Call to Book +91 99999 99999',
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.yellow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
