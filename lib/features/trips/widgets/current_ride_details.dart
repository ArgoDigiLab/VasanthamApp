import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vasantham/common/call.dart';
import 'package:vasantham/features/trips/widgets/location_row.dart';
import 'package:vasantham/theme/colors.dart';

class CurrentRideDetails extends StatelessWidget {
  const CurrentRideDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: const EdgeInsets.symmetric(horizontal: 16),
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
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              // CircleAvatar(radius: 22),
              InkWell(
                borderRadius: BorderRadius.circular(22),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey, // background
                    borderRadius: BorderRadius.circular(22), // rounded
                  ),
                  child: Icon(
                    Icons.person_outline,
                    size: 30,
                    color: Colors.black.withValues(alpha: 0.5),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rahul',
                      style: GoogleFonts.manrope(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.head1,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Swift Dzire - TN 29 BD 4567',
                      style: GoogleFonts.mukta(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  CallUtils.openDialer('9894958980');
                },
                borderRadius: BorderRadius.circular(22),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white, // background
                    borderRadius: BorderRadius.circular(12), // rounded
                  ),
                  child: Icon(
                    Icons.call_rounded,
                    size: 30,
                    color: AppColors.green,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Divider(indent: 10, endIndent: 10, thickness: 0.2),
          LocationRow(),

          Divider(indent: 10, endIndent: 10, thickness: 0.2),
          const SizedBox(height: 12),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: AppColors.yellow,
                foregroundColor: AppColors.black,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Approx - ₹100',
                style: GoogleFonts.mukta(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
