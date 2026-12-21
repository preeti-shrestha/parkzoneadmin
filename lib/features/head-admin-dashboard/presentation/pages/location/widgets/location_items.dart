import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/parking_entity.dart';

class LocationItems extends StatelessWidget {
  final ParkingEntity parkingEntity;
  final String adminName;
  const LocationItems({
    super.key,
    required this.parkingEntity,
    required this.adminName,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: scheme.surfaceContainerLow,
      ),
      child: Row(
        spacing: 5,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              adminName,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: textStyle.bodyMedium,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              parkingEntity.parkingLocationName ?? '',
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: textStyle.bodyMedium,
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Two Wheeler : ${parkingEntity.totalTwoWheelerSlots}',
                  style: textStyle.bodyMedium,
                ),
                Text(
                  'Four Wheeler : ${parkingEntity.totalFourWheelerSlots}',
                  style: textStyle.bodyMedium,
                ),
                SizedBox(height: 4),
                Text(
                  'Lat : ${parkingEntity.parkingLocationLatitude}',
                  style: textStyle.bodySmall,
                ),
                Text(
                  'Lng : ${parkingEntity.parkingLocationLongitude}',
                  style: textStyle.bodySmall,
                ),
              ],
            ),
          ),
          SizedBox(
            width: 100,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: parkingEntity.isActive == true
                    ? Colors.green.withValues(alpha: 0.15)
                    : Colors.red.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                parkingEntity.isActive == true ? 'Active' : 'Inactive',
                textAlign: TextAlign.center,
                style: textStyle.labelLarge?.copyWith(
                  color: parkingEntity.isActive == true
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
