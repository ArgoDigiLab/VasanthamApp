import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vasantham/theme/colors.dart';

class RideCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const RideCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor = Colors.black54,
    this.backgroundColor = Colors.white,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left side: icon + text
              Row(
                children: [
                  // Icon(icon, size: 40, color: iconColor),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey, // background color of circle
                      // shape: BoxShape.circle,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(8), // space around icon
                    child: Icon(icon, size: 40, color: iconColor),
                  ),

                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.manrope(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.head1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: GoogleFonts.mukta(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // Right side: arrow
              // const Icon(Icons.arrow_forward_ios, size: 20),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.lightGrey, // background color of circle
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(8), // space around icon
                child: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
