import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/dashboard_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/get_users_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/location_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/dashboard/widgets/booking_overview.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/dashboard/widgets/dashboard_stat_card.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/dashboard/widgets/parking_location_table.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/dashboard/widgets/user_overview.dart';
import 'package:provider/provider.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final locationProvider = context.watch<LocationProvider>();
    final userProvider = context.watch<GetUsersProvider>();
    final dashboardProvider = context.watch<DashboardProvider>();

    final theme = Theme.of(context);

    final totalUsers =
        userProvider.verifiedUsers.length +
            userProvider.unverifiedUsers.length;

    final activeLocations = locationProvider.parkingLocations
        .where((location) => location.isActive == true)
        .length;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;

            final statHeight = width < 700 ? 145.0 : 120.0;

            return SingleChildScrollView(
              padding: EdgeInsets.all(width < 600 ? 16 : 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dashboard',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Overview of your parking system',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                    SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 320,
                      mainAxisExtent: statHeight,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      final cards = [
                        DashboardStatCard(
                          title: 'Parking Locations',
                          value:
                          '${locationProvider.parkingLocations.length}',
                          icon: Icons.location_on_outlined,
                        ),
                        DashboardStatCard(
                          title: 'Total Users',
                          value: '$totalUsers',
                          icon: Icons.people_outline,
                        ),
                        DashboardStatCard(
                          title: 'Total Bookings',
                          value: '${dashboardProvider.totalBookings}',
                          icon: Icons.book_online_outlined,
                        ),
                        DashboardStatCard(
                          title: 'Active Locations',
                          value: '$activeLocations',
                          icon: Icons.location_on,
                        ),
                      ];

                      return cards[index];
                    },
                  ),
                  const SizedBox(height: 24),
                  if (width >= 900)
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: BookingOverview(),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          child: UserOverview(),
                        ),
                      ],
                    )
                  else
                    const Column(
                      children: [
                        BookingOverview(),
                        SizedBox(height: 20),
                        UserOverview(),
                      ],
                    ),
                  const SizedBox(height: 24),
                  const ParkingLocationTable(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}