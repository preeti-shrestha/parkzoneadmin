import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/slot_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/provider/booking_provider.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/provider/slot_provider.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/pages/dashboard/widgets/admin_slot_card.dart';
import 'package:provider/provider.dart';

class ParkingDashboardPage extends StatefulWidget {
  const ParkingDashboardPage({super.key});

  @override
  State<ParkingDashboardPage> createState() =>
      _ParkingDashboardPageState();
}

class _ParkingDashboardPageState extends State<ParkingDashboardPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<BookingProvider>().getBookings();
    });
  }

  String getSlotStatus(
      SlotEntity slot,
      BookingProvider bookingProvider,
      ) {
    if (slot.isActive != true) {
      return 'Inactive';
    }

    if (slot.slotId != null &&
        bookingProvider.isOccupied(slot.slotId!)) {
      return 'Occupied';
    }

    if (slot.slotId != null &&
        bookingProvider.hasUpcomingBooking(slot.slotId!)) {
      return 'Reserved';
    }

    return 'Empty';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;

    final slotProvider = context.watch<SlotProvider>();
    final bookingProvider = context.watch<BookingProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Parking Dashboard',
            style: textStyle.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Manage your parking slots and availability',
            style: textStyle.bodyMedium,
          ),

          const SizedBox(height: 20),

          _buildStats(
            context,
            slotProvider,
          ),

          const SizedBox(height: 24),

          _buildLegend(context),

          const SizedBox(height: 28),

          _buildVehicleSection(
            context: context,
            title: 'Two Wheeler Slots',
            icon: Icons.two_wheeler_outlined,
            slots: slotProvider.twoWheelerSlots,
            bookingProvider: bookingProvider,
            slotProvider: slotProvider,
          ),

          const SizedBox(height: 32),

          _buildVehicleSection(
            context: context,
            title: 'Four Wheeler Slots',
            icon: Icons.directions_car_outlined,
            slots: slotProvider.fourWheelerSlots,
            bookingProvider: bookingProvider,
            slotProvider: slotProvider,
          ),
        ],
      ),
    );
  }

  Widget _buildStats(
      BuildContext context,
      SlotProvider provider,
      ) {
    final scheme = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            icon: Icons.local_parking_outlined,
            value: provider.totalSlots.toString(),
            label: 'Total Slots',
            backgroundColor: scheme.primaryContainer,
            foregroundColor: scheme.onPrimaryContainer,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _buildStatCard(
            context,
            icon: Icons.two_wheeler_outlined,
            value: provider.totalTwoWheelerSlots.toString(),
            label: '2 Wheeler',
            backgroundColor: scheme.secondaryContainer,
            foregroundColor: scheme.onSecondaryContainer,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _buildStatCard(
            context,
            icon: Icons.directions_car_outlined,
            value: provider.totalFourWheelerSlots.toString(),
            label: '4 Wheeler',
            backgroundColor: scheme.tertiaryContainer,
            foregroundColor: scheme.onTertiaryContainer,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
      BuildContext context, {
        required IconData icon,
        required String value,
        required String label,
        required Color backgroundColor,
        required Color foregroundColor,
      }) {
    final textStyle = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: scheme.outlineVariant,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: foregroundColor,
            size: 28,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: textStyle.headlineSmall?.copyWith(
              color: foregroundColor,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            label,
            textAlign: TextAlign.center,
            style: textStyle.bodySmall?.copyWith(
              color: foregroundColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        child: Wrap(
          spacing: 20,
          runSpacing: 10,
          children: [
            _legendItem(
              context,
              color: scheme.primary,
              label: 'Empty',
            ),
            _legendItem(
              context,
              color: scheme.error,
              label: 'Occupied',
            ),
            _legendItem(
              context,
              color: scheme.tertiary,
              label: 'Reserved',
            ),
            _legendItem(
              context,
              color: scheme.outline,
              label: 'Inactive',
            ),
          ],
        ),
      ),
    );
  }

  Widget _legendItem(
      BuildContext context, {
        required Color color,
        required String label,
      }) {
    final textStyle = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),

        const SizedBox(width: 7),

        Text(
          label,
          style: textStyle.bodySmall,
        ),
      ],
    );
  }

  Widget _buildVehicleSection({
    required BuildContext context,
    required String title,
    required IconData icon,
    required List<SlotEntity> slots,
    required BookingProvider bookingProvider,
    required SlotProvider slotProvider,
  }) {
    final textStyle = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon),

            const SizedBox(width: 10),

            Text(
              title,
              style: textStyle.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(width: 10),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 9,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                slots.length.toString(),
                style: textStyle.labelMedium,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        if (slots.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text(
                  'No ${title.toLowerCase()} available.',
                  style: textStyle.bodyMedium,
                ),
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
            const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 230,
              mainAxisExtent: 155,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: slots.length,
            itemBuilder: (context, index) {
              final slot = slots[index];

              final status = getSlotStatus(
                slot,
                bookingProvider,
              );

              return AdminSlotCard(
                slot: slot,
                status: status,
                onTap: status == 'Empty'
                    ? () {
                  _showDeactivateDialog(
                    context,
                    slot,
                    slotProvider,
                  );
                }: status == 'Inactive'
                    ? () {
                  _showActivateDialog(
                    context,
                    slot,
                    slotProvider,
                  );
                }
                    : null,
              );
            },
          ),
      ],
    );
  }

  Future<void> _showDeactivateDialog(
      BuildContext context,
      SlotEntity slot,
      SlotProvider slotProvider,
      ) async {
    final deactivate = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Deactivate Slot?'),
          content: Text(
            'Slot ${slot.slotNumber ?? ''} is currently empty. '
                'Do you want to make this slot inactive?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  false,
                );
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  true,
                );
              },
              child: const Text('Make Inactive'),
            ),
          ],
        );
      },
    );

    if (deactivate != true) {
      return;
    }

    if (slot.slotId == null) {
      return;
    }

    await slotProvider.updateSlotStatus(
      slot.slotId!,
      false,
    );
  }
  Future<void> _showActivateDialog(
      BuildContext context,
      SlotEntity slot,
      SlotProvider slotProvider,
      ) async {
    final activate = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Activate Slot?'),
          content: Text(
            'Slot ${slot.slotNumber ?? ''} is currently inactive. '
                'Do you want to make this slot active?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  false,
                );
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  true,
                );
              },
              child: const Text('Make Active'),
            ),
          ],
        );
      },
    );

    if (activate != true) {
      return;
    }

    if (slot.slotId == null) {
      return;
    }

    await slotProvider.updateSlotStatus(
      slot.slotId!,
      true,
    );
  }
}