import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/booking_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/provider/booking_provider.dart';
import 'package:provider/provider.dart';

class BookingItem extends StatelessWidget {
  final BookingEntity booking;
  final String userName;
  final bool isCompleted;

  const BookingItem({
    super.key,
    required this.booking,
    required this.userName,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    final startDateTime = DateFormat(
      'dd MMM yyyy, hh:mm a',
    ).format(booking.startTime!);

    final endDateTime = DateFormat(
      'dd MMM yyyy, hh:mm a',
    ).format(booking.endTime!);

    final date = startDateTime.split(',').first;
    final startTime = startDateTime.split(',').last.trim();
    final endTime = endDateTime.split(',').last.trim();

    final bool isPending = booking.bookingStatus == 'pending';

    final String displayStatus;

    if (isCompleted && isPending) {
      displayStatus = 'cancelled';
    } else {
      displayStatus = booking.bookingStatus ?? 'not found';
    }

    final statusColor = switch (displayStatus) {
      'approved' => Colors.green,
      'cancelled' => Colors.red,
      'pending' => Colors.orange,
      _ => Colors.grey,
    };

    return Container(
      margin: const EdgeInsets.only(top: 5),
      padding: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 15,
      ),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 2,
        children: [
          SizedBox(
            width: 65,
            child: Text(
              booking.slotId ?? '',
              textAlign: TextAlign.center,
              style: textStyle.bodyMedium,
            ),
          ),

          Expanded(
            child: Text(
              userName,
              textAlign: TextAlign.center,
              style: textStyle.bodyMedium,
            ),
          ),

          Expanded(
            child: Text(
              date,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: textStyle.bodyMedium,
            ),
          ),

          Expanded(
            child: Text(
              startTime,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: textStyle.bodyMedium,
            ),
          ),

          Expanded(
            child: Text(
              endTime,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: textStyle.bodyMedium,
            ),
          ),

          SizedBox(
            width: 120,
            child: isPending && !isCompleted
                ? _buildApproveButton(
              context,
              textStyle,
            )
                : _buildStatus(
              context,
              displayStatus,
              statusColor,
              textStyle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatus(
      BuildContext context,
      String status,
      Color statusColor,
      TextTheme textStyle,
      ) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.toUpperCase(),
        style: textStyle.bodyMedium?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildApproveButton(
      BuildContext context,
      TextTheme textStyle,
      ) {
    return FilledButton(
      onPressed: booking.bookingId == null
          ? null
          : () {
        _approveBooking(context);
      },
      child: const Text('APPROVE'),
    );
  }

  Future<void> _approveBooking(BuildContext context) async {
    if (booking.bookingId == null) {
      return;
    }

    final approve = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Approve Booking?'),
          content: Text(
            'Do you want to approve the booking for '
                'slot ${booking.slotId ?? ''}?',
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
              child: const Text('Approve'),
            ),
          ],
        );
      },
    );

    if (approve != true) {
      return;
    }

    await context.read<BookingProvider>().approveBooking(
      booking.bookingId!,
    );
  }
}