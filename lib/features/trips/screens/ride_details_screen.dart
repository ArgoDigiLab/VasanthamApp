import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vasantham/common/call.dart';
import 'package:vasantham/features/trips/widgets/current_ride_details.dart';
import 'package:vasantham/features/trips/widgets/location_row.dart';
import 'package:vasantham/theme/colors.dart';

class RideDetailsScreen extends StatelessWidget {
  const RideDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CallScaffold(
      appBar: AppBar(
        title: Text(
          'Ride Details',
          style: GoogleFonts.manrope(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.head1,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
        children: [
          // Current Trip Section
          Text(
            'Current Trip',
            style: GoogleFonts.manrope(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.head1,
            ),
          ),
          const SizedBox(height: 12),
          
          // Highlighted current trip with phone number
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.yellow, width: 2),
            ),
            child: const CurrentRideDetails(),
          ),
          
          const SizedBox(height: 24),
          
          // Past Trips Section
          Text(
            'Past Trips',
            style: GoogleFonts.manrope(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.head1,
            ),
          ),
          const SizedBox(height: 12),
          
          // Past trip cards
          _buildPastTripCard(
            driverName: 'Rahul',
            carDetails: 'Swift Dzire - TN 29 BD 4567',
            pickup: 'Salem',
            destination: 'Erode',
            date: '20 Dec 2025',
            fare: '₹100',
          ),
          const SizedBox(height: 12),
          _buildPastTripCard(
            driverName: 'Kumar',
            carDetails: 'Honda City - TN 37 AB 1234',
            pickup: 'Coimbatore',
            destination: 'Chennai',
            date: '15 Dec 2025',
            fare: '₹450',
          ),
          const SizedBox(height: 12),
          _buildPastTripCard(
            driverName: 'Vijay',
            carDetails: 'Hyundai Verna - TN 45 CD 5678',
            pickup: 'Madurai',
            destination: 'Trichy',
            date: '10 Dec 2025',
            fare: '₹280',
          ),
        ],
      ),
    );
  }

  Widget _buildPastTripCard({
    required String driverName,
    required String carDetails,
    required String pickup,
    required String destination,
    required String date,
    required String fare,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Driver info row (without phone)
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Icon(
                  Icons.person_outline,
                  size: 30,
                  color: Colors.black.withValues(alpha: 0.5),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      driverName,
                      style: GoogleFonts.manrope(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.head1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      carDetails,
                      style: GoogleFonts.mukta(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              // Date instead of phone
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.iconBgYellow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  date,
                  style: GoogleFonts.mukta(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.head1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Divider(indent: 10, endIndent: 10, thickness: 0.2),
          
          // Location info
          _buildLocationRow(Icons.my_location, 'Pickup Point', pickup),
          _buildLocationRow(Icons.location_on, 'Destination', destination),
          
          const Divider(indent: 10, endIndent: 10, thickness: 0.2),
          const SizedBox(height: 12),
          
          // Fare button (non-interactive)
          Container(
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(
              'Fare - $fare',
              style: GoogleFonts.mukta(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.head1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationRow(IconData icon, String title, String subtitle) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Icon(
            icon,
            size: 30,
            color: Colors.black.withValues(alpha: 0.5),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.mukta(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.head1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
