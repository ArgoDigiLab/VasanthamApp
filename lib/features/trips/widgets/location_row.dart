import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vasantham/features/trips/models/location_row_model.dart';
import 'package:vasantham/theme/colors.dart';

class LocationRow extends StatelessWidget {
  const LocationRow({super.key});

  @override
  Widget build(BuildContext context) {
    final List<LocationRowModel> locationRow = [
      LocationRowModel(
        icon: Icons.my_location,
        title: 'Pickup Point',
        subTitle: 'Salem',
      ),
      LocationRowModel(
        icon: Icons.location_on,
        title: 'Destination',
        subTitle: 'Erode',
      ),
    ];

    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 2,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final item = locationRow[index];
        return Row(
          children: [
            // CircleAvatar(radius: 22),
            InkWell(
              borderRadius: BorderRadius.circular(22),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white, // background
                  borderRadius: BorderRadius.circular(22), // rounded
                ),
                child: Icon(
                  item.icon,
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
                    item.title,
                    style: GoogleFonts.mukta(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    item.subTitle,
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
      },
    );
  }
}
