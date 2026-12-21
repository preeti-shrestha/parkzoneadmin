import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/pages/booking/widget/booking_item.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/provider/booking_provider.dart';
import 'package:provider/provider.dart';

class CurrentBookingPage extends StatefulWidget {
  const CurrentBookingPage({super.key});

  @override
  State<CurrentBookingPage> createState() => _CurrentBookingPageState();
}

class _CurrentBookingPageState extends State<CurrentBookingPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookingProvider>().getBookings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final bookingProvider = context.watch<BookingProvider>();
    if(bookingProvider.loading){
      return Center(child:CircularProgressIndicator());
    }
    if(bookingProvider.currentBookings.isEmpty){
      return Center(
        child: Text('NO BOOKINGS CURRENTLY', style: textStyle.bodyMedium,),
      );
    }
    return ListView(
      padding: EdgeInsets.all(12),
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
          decoration: BoxDecoration(
            color: scheme.secondaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            spacing: 2,
            children: [
              SizedBox(
                width:65,
                child: Text('Slot No.', style: textStyle.titleMedium),
              ),
              Expanded(
                child: Text('Booked By',textAlign: TextAlign.center, style: textStyle.titleMedium),
              ),
              Expanded(
                child: Text(
                  'Date',textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: textStyle.titleMedium,
                ),
              ),
              Expanded(
                child: Text(
                  'From',textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: textStyle.titleMedium,
                ),
              ),Expanded(
                child: Text(
                  'To',textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: textStyle.titleMedium,
                ),
              ),
              SizedBox(
                width: 100,
                child: Text(
                  'Status',
                  textAlign: TextAlign.center,
                  style: textStyle.titleMedium,
                ),
              ),
            ],
          ),
        ),
        for (final booking in bookingProvider.currentBookings)
          BookingItem(booking: booking, userName: bookingProvider.getUserName(booking.userId),isCompleted:false),
      ],
    );
  }
}
