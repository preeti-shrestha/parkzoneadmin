import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/location/widgets/location_items.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/location_provider.dart';
import 'package:provider/provider.dart';

class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocationProvider>();
    final textStyle = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: EdgeInsets.all(15),
      children: [
        SizedBox(height: 10),
        Text(
          'Parking Locations',
          style: Theme.of(context).textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: scheme.secondaryContainer,
          ),
          child: Row(
            spacing: 5,
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  'Admin',
                  style: textStyle.titleMedium,
                ),
              ),
              Expanded(
                flex: 3,
                child: Text('Location', style: textStyle.titleMedium),
              ),
              Expanded(
                flex: 3,
                child: Text('Details', style: textStyle.titleMedium),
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
        SizedBox(height: 10),
        provider.loading
            ? Center(child: CircularProgressIndicator())
            : provider.parkingLocations.isEmpty
            ? Center(child: Text('No Locations Found'))
            : Column(
                spacing: 8,
                children: [
                  for (var items in provider.parkingLocations)
                    LocationItems(
                      parkingEntity: items,
                      adminName: provider.getAdminName(
                        items.parkingAdminId ?? '',
                      ),
                    ),
                ],
              ),
      ],
    );
  }
}
