import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/dashboard_provider.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/location_provider.dart';
import 'package:provider/provider.dart';

class ParkingLocationTable extends StatelessWidget {
  const ParkingLocationTable({super.key});

  @override
  Widget build(BuildContext context) {
    final locationProvider = context.watch<LocationProvider>();
    final dashboardProvider = context.watch<DashboardProvider>();

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final locations = dashboardProvider.getMostBookedLocations(
      locationProvider.parkingLocations,
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Booking Activity by Location',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Booking activity across parking locations',
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: 20),

          if (locations.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('No parking locations found'),
              ),
            )
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 35,
                columns: const [
                  DataColumn(
                    label: Text('Location'),
                  ),
                  DataColumn(
                    label: Text('Admin'),
                  ),
                  DataColumn(
                    label: Text('Total Bookings'),
                  ),
                  DataColumn(
                    label: Text('Approved'),
                  ),
                  DataColumn(
                    label: Text('Cancelled'),
                  ),
                  DataColumn(
                    label: Text('Status'),
                  ),
                ],
                rows: locations.map(
                      (location) {
                    String adminName = 'Unknown';

                    if (location.parkingAdminId != null) {
                      try {
                        adminName = locationProvider.getAdminName(
                          location.parkingAdminId!,
                        );
                      } catch (_) {
                        adminName = 'Unknown';
                      }
                    }

                    final totalBookings =
                    dashboardProvider.getBookingCountForLocation(
                      location.parkingId,
                    );

                    final approvedBookings =
                    dashboardProvider.getApprovedCountForLocation(
                      location.parkingId,
                    );

                    final cancelledBookings =
                    dashboardProvider.getCancelledCountForLocation(
                      location.parkingId,
                    );

                    return DataRow(
                      cells: [
                        DataCell(
                          Text(
                            location.parkingLocationName ?? 'Unknown',
                          ),
                        ),

                        DataCell(
                          Text(adminName),
                        ),

                        DataCell(
                          Text('$totalBookings'),
                        ),

                        DataCell(
                          Text('$approvedBookings'),
                        ),

                        DataCell(
                          Text('$cancelledBookings'),
                        ),

                        DataCell(
                          _StatusPill(
                            isActive: location.isActive ?? false,
                          ),
                        ),
                      ],
                    );
                  },
                ).toList(),
              ),
            ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final bool isActive;

  const _StatusPill({
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: isActive
            ? colorScheme.primaryContainer
            : colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isActive ? 'ACTIVE' : 'INACTIVE',
        style: theme.textTheme.labelSmall?.copyWith(
          color: isActive
              ? colorScheme.onPrimaryContainer
              : colorScheme.onErrorContainer,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}