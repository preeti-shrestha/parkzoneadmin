import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/slot_entity.dart';

class AdminSlotCard extends StatelessWidget {
  final SlotEntity slot;
  final String status;
  final VoidCallback? onTap;

  const AdminSlotCard({
    super.key,
    required this.slot,
    required this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;

    final bool isInactive = status == 'Inactive';
    final bool isOccupied = status == 'Occupied';
    final bool isReserved = status == 'Reserved';

    Color backgroundColor;
    Color foregroundColor;
    Color statusColor;

    if (isInactive) {
      backgroundColor = scheme.surfaceContainerHighest;
      foregroundColor = scheme.onSurfaceVariant;
      statusColor = scheme.outline;
    } else if (isOccupied) {
      backgroundColor = scheme.errorContainer;
      foregroundColor = scheme.onErrorContainer;
      statusColor = scheme.error;
    } else if (isReserved) {
      backgroundColor = scheme.tertiaryContainer;
      foregroundColor = scheme.onTertiaryContainer;
      statusColor = scheme.tertiary;
    } else {
      backgroundColor = scheme.primaryContainer;
      foregroundColor = scheme.onPrimaryContainer;
      statusColor = scheme.primary;
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: backgroundColor,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: scheme.surface.withValues(
                        alpha: 0.65,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      slot.vehicleType == 'TwoWheeler'
                          ? Icons.two_wheeler_outlined
                          : Icons.directions_car_outlined,
                      color: foregroundColor,
                    ),
                  ),

                  const Spacer(),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(
                        alpha: 0.15,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status.toUpperCase(),
                      style: textStyle.labelSmall?.copyWith(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              Text(
                'Slot ${slot.slotNumber ?? '-'}',
                style: textStyle.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: foregroundColor,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                _getDescription(status),
                style: textStyle.bodySmall?.copyWith(
                  color: foregroundColor.withValues(
                    alpha: 0.8,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getDescription(String status) {
    switch (status) {
      case 'Empty':
        return 'Available for booking';

      case 'Occupied':
        return 'Currently occupied';

      case 'Reserved':
        return 'Upcoming booking';

      case 'Inactive':
        return 'Slot is disabled';

      default:
        return '';
    }
  }
}