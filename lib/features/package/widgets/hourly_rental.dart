import 'package:flutter/material.dart';
import 'package:vasantham/features/package/models/hourly_rentals_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vasantham/theme/colors.dart';

class HourlyRental extends StatefulWidget {
  const HourlyRental({super.key});

  @override
  State<HourlyRental> createState() => _HourlyRentalState();
}

class _HourlyRentalState extends State<HourlyRental> {
  int _selectedIndex = 0;
  final List<HourlyRentalModel> items = [
    HourlyRentalModel(title: '1hr', subTitle: "15km"),
    HourlyRentalModel(title: '2hr', subTitle: "30km"),
    HourlyRentalModel(title: '4hr', subTitle: "40km"),
    HourlyRentalModel(title: '6hr', subTitle: "60km"),
    HourlyRentalModel(title: '8hr', subTitle: "80km"),
    HourlyRentalModel(title: '10hr', subTitle: "100km"),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: PageView.builder(
        padEnds: false,
        controller: PageController(viewportFraction: 0.25, initialPage: 0),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final bool isSelected = index == _selectedIndex;
          return InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              setState(() {
                _selectedIndex = index;
              });
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                  color: isSelected ? AppColors.yellow : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.title,
                      style: GoogleFonts.manrope(
                        fontSize: 18,
                        color: AppColors.head1,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      item.subTitle,
                      style: GoogleFonts.mukta(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
