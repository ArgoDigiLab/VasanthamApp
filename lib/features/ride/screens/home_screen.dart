import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vasantham/common/call.dart';
import 'package:vasantham/features/ride/widgets/ride_types.dart';
import 'package:vasantham/features/trips/widgets/current_ride_details.dart';
import 'package:vasantham/theme/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CallScaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header
            DrawerHeader(
              decoration: const BoxDecoration(
                color: AppColors.yellow,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 35,
                      color: AppColors.yellow,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Govind',
                    style: GoogleFonts.manrope(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColors.head1,
                    ),
                  ),
                ],
              ),
            ),
            
            // Book a Ride
            ListTile(
              leading: const Icon(Icons.home, color: AppColors.head1),
              title: Text(
                'Book a Ride',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.head1,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                context.go('/');
              },
            ),
            
            // Ride Details
            ListTile(
              leading: const Icon(Icons.history, color: AppColors.head1),
              title: Text(
                'Ride Details',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.head1,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                context.push('/ride-details');
              },
            ),
            
            // Logout
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.head1),
              title: Text(
                'Logout',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.head1,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                context.go('/login');
              },
            ),
            
            const Divider(),
            
            // Contact Support
            ListTile(
              leading: const Icon(Icons.email, color: AppColors.head1),
              title: Text(
                'Contact Support',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.head1,
                ),
              ),
              onTap: () async {
                Navigator.pop(context);
                final uri = Uri.parse('mailto:support@vasantham.com');
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                }
              },
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          Row(
            children: [
              Builder(
                builder: (context) => IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: const Icon(Icons.menu, size: 30),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, Govind',
                  style: GoogleFonts.manrope(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: AppColors.head1,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  'Select your preferred ride type',
                  style: GoogleFonts.mukta(
                    fontSize: 14,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// Ride types
          const RideType(),

          const SizedBox(height: 10),

          /// Section title
          Center(
            child: Text(
              "Trip Details",
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: AppColors.head1,
              ),
            ),
          ),

          const SizedBox(height: 8),

          Center(
            child: Container(width: 40, height: 2.5, color: AppColors.yellow),
          ),

          const SizedBox(height: 16),

          /// Trip card
          const CurrentRideDetails(),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
