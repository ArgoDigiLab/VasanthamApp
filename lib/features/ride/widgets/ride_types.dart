import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vasantham/features/package/screens/rental_package_screen.dart';
import 'package:vasantham/features/ride/models/ride_options_model.dart';
import 'package:vasantham/features/ride/widgets/ride_card.dart';
import 'package:vasantham/theme/colors.dart';

class RideType extends StatelessWidget {
  const RideType({super.key});

  @override
  Widget build(BuildContext context) {
    final List<RideOption> rideOptions = [
      RideOption(
        icon: Icons.local_taxi,
        title: 'Local Ride',
        subtitle: 'Short distance trips',
        iconColor: Colors.black54,
      ),
      RideOption(
        icon: Icons.drive_eta,
        title: 'Rental Ride',
        subtitle: 'Hourly packages',
        iconColor: AppColors.green,
      ),
      RideOption(
        icon: Icons.route,
        title: 'Outstation',
        subtitle: 'Intercity travel',
        iconColor: AppColors.yellow,
      ),
    ];
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 3,
      itemBuilder: (context, index) {
        final item = rideOptions[index];
        return RideCard(
          icon: item.icon,
          title: item.title,
          subtitle: item.subtitle,
          iconColor: item.iconColor,
          backgroundColor: AppColors.cardBg,
          onTap: () {
            if (item.title == 'Local Ride') {
              context.push('/local-ride');
            } else if (item.title == 'Outstation') {
              context.push('/outstation');
            } else {
              context.push('/rental-package');
            }
          },
        );
      },
    );
  }
}
