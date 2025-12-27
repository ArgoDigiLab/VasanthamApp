import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vasantham/common/call.dart';
import 'package:vasantham/features/package/widgets/car_selection.dart';
import 'package:vasantham/features/package/widgets/hourly_rental.dart';
import 'package:vasantham/features/trips/widgets/location_input_card.dart';
import 'package:vasantham/theme/colors.dart';
import 'package:google_fonts/google_fonts.dart';

class RentalPackageScreen extends StatefulWidget {
  const RentalPackageScreen({super.key});

  @override
  State<RentalPackageScreen> createState() => _RentalPackageScreenState();
}

class _RentalPackageScreenState extends State<RentalPackageScreen> {
  @override
  Widget build(BuildContext context) {
    return CallScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text('Rentals'),
        backgroundColor: AppColors.lightGrey,
        // centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Rental Package',
                      style: GoogleFonts.manrope(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: AppColors.head1,
                      ),
                    ),
                    Text(
                      'Choose a duration and distance plan',
                      style: GoogleFonts.mukta(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              LocationInputCard(showDestination: false),
              SizedBox(height: 20),
              HourlyRental(),
              SizedBox(height: 15),
              CarSelection(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.all(20),
        child: SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              context.push('/review-bookings');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.yellow,
              foregroundColor: AppColors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
            child: Text(
              'Review Booking',
              style: GoogleFonts.manrope(
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
