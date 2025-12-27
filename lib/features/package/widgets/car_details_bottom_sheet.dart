import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vasantham/features/package/models/car_selection_model.dart';
import 'package:vasantham/theme/colors.dart';

class CarDetailsBottomSheet extends StatelessWidget {
  final CarSelectionModel item;

  const CarDetailsBottomSheet({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: GoogleFonts.manrope(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.head1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'A regular comfortable hatchback that becomes your everyday ride',
                          style: GoogleFonts.mukta(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Placeholder for Car Image
                  Image.asset(
                    'assets/images/car.png',
                    width: 100,
                    height: 60,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.directions_car, size: 60, color: Colors.grey),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Features
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildFeatureItem(Icons.airline_seat_recline_normal, 'Comfy Hatch'),
                  _buildFeatureItem(Icons.account_balance_wallet, 'Pocket Friendly'),
                  _buildFeatureItem(Icons.qr_code_scanner, 'Cashless Rides'),
                ],
              ),

              const SizedBox(height: 24),

              // Fare Estimation Box
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Estimated fare',
                          style: GoogleFonts.manrope(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '₹${item.fare}',
                          style: GoogleFonts.manrope(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Applied rate card',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 12),
                    _buildFareRow('Base fare (1 hr 15 km)', '₹${item.fare}'),
                    _buildFareRow('Extra km fare after 15 km', '₹10 per km'),
                    _buildFareRow('Extra ride time fare after 1 hr', '₹2 per min'),
                    const SizedBox(height: 16),
                    Text(
                      'Extra charges on exceeding package. GST and Toll, if applicable, will be added to the bill. Please pay parking as and when required. Base fare amount is the minimum bill amount a customer has to pay for the package.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Our Fleet
              Text(
                'Our fleet',
                style: GoogleFonts.manrope(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              // Fleet Images Placeholder
              Row(
                children: [
                   const Icon(Icons.local_taxi, size: 50, color: Colors.grey),
                   const SizedBox(width: 10),
                   const Icon(Icons.directions_car, size: 50, color: Colors.grey),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                item.subTitle,
                style: TextStyle(color: Colors.grey[700]),
              ),
              const SizedBox(height: 20),
              
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                    onPressed: (){
                       Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.yellow,
                        foregroundColor: AppColors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)
                        )
                    ),
                    child: Text(
                      "Select this car",
                      style: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildFeatureItem(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.black54),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    );
  }

  Widget _buildFareRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
        ],
      ),
    );
  }
}
