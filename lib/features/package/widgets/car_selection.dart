import 'package:flutter/material.dart';
import 'package:vasantham/features/package/models/car_selection_model.dart';
import 'package:vasantham/features/package/widgets/car_details_bottom_sheet.dart';
import 'package:vasantham/theme/colors.dart';
import 'package:google_fonts/google_fonts.dart';

class CarSelection extends StatefulWidget {
  const CarSelection({super.key});

  @override
  State<CarSelection> createState() => _CarSelectionState();
}

class _CarSelectionState extends State<CarSelection> {
  int _selectedIndex = -1;

  final List<CarSelectionModel> items = [
    CarSelectionModel(
      title: 'Mini',
      subTitle: 'Celerio, Wagon R, Tata Indica',
      icon: Icons.local_taxi,
      fare: '450',
    ),
    CarSelectionModel(
      title: 'Prime Sedan',
      subTitle: 'Dzire, Etios, Amaze',
      icon: Icons.local_taxi,
      fare: '750',
    ),
    CarSelectionModel(
      title: 'Prime SUV',
      subTitle: 'Ertiga, Innova, Chevrolet',
      icon: Icons.local_taxi,
      fare: '1200',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final item = items[index];
        final bool isSelected = index == _selectedIndex;

        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            if (_selectedIndex == index) {
              _showCarDetailsBottomSheet(context, item);
            } else {
              setState(() {
                _selectedIndex = index;
              });
            }
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.whiteBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.yellow : Colors.white,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withValues(alpha: 0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(item.icon, color: Colors.grey[700], size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.subTitle,
                        style: GoogleFonts.mukta(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${item.fare}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCarDetailsBottomSheet(
    BuildContext context,
    CarSelectionModel item,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return CarDetailsBottomSheet(item: item);
      },
    );
  }
}
