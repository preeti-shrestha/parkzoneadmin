import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/add_location_provider.dart';
import 'package:parkzoneadmin/utils/navigation_service.dart';
import 'package:parkzoneadmin/utils/scaffold_message.dart';
import 'package:provider/provider.dart';

class AddLocationPage extends StatefulWidget {
  const AddLocationPage({super.key});

  @override
  State<AddLocationPage> createState() => _AddLocationPageState();
}

class _AddLocationPageState extends State<AddLocationPage> {
  TextEditingController adminName = TextEditingController();
  TextEditingController adminEmail = TextEditingController();
  TextEditingController adminPassword = TextEditingController();

  TextEditingController locationName = TextEditingController();
  TextEditingController locationLat = TextEditingController();
  TextEditingController locationLong = TextEditingController();

  GlobalKey<FormState> adminFormKey = GlobalKey<FormState>();
  GlobalKey<FormState> locationFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddLocationProvider>();
    return Stepper(
      currentStep: provider.currentStep,

      onStepContinue: () async {
        if (provider.loading) {
          return;
        }

        if (provider.currentStep == 0) {
          if (!adminFormKey.currentState!.validate()) {
            return;
          }

          final valid = await provider.validateAdmin(
            adminName: adminName.text,
            adminEmail: adminEmail.text,
          );

          if (!valid || !mounted) {
            return;
          }

          provider.nextStep();
          return;
        }

        if (provider.currentStep == 1) {
          if (!locationFormKey.currentState!.validate()) {
            return;
          }

          final valid = await provider.validateLocation(
            locationName: locationName.text,
          );

          if (!valid || !mounted) {
            return;
          }

          final created =
          await provider.createParkingAdminAndLocation(
            adminName: adminName.text.trim(),
            adminEmail: adminEmail.text.trim(),
            adminPassword: adminPassword.text,
            locationName: locationName.text.trim(),
            totalSlots: 0,
            totalTwoWheelerSlots: 0,
            totalFourWheelerSlots: 0,
          );

          if (!mounted || !created) {
            return;
          }

          showMsg(
            'Parking Admin and Location Created',
            false,
          );

          NavigationService.go('/head-admin/location');
        }
      },
      onStepCancel: provider.previousStep,

      steps: [
        Step(
          title: Text('Add Parking Admin'),
          isActive: provider.currentStep >= 0,
          content: Form(
            key: adminFormKey,
            child: Column(
              spacing: 10,
              children: [
                Text(
                  'Create Parking Admin',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextFormField(
                  controller: adminName,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    hintText: 'Enter Parking Admin Name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter name';
                    }
                    final name = value.trim();
                    if (name.length < 3) {
                      return 'Name must be at least 3 characters';
                    }

                    final nameRegex = RegExp(r'^[a-zA-Z\s]+$');
                    if (!nameRegex.hasMatch(name)) {
                      return 'Name can only contain letters and spaces';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: adminEmail,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter Parking Admin Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter email';
                    }

                    final email = value.trim();
                    final emailRegex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );
                    if (!emailRegex.hasMatch(email)) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: adminPassword,
                  obscureText: true,
                  obscuringCharacter: '*',
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter Parking Admin Password',
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter admin password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    final hasUpper = value.contains(RegExp(r'[A-Z]'));
                    final hasLower = value.contains(RegExp(r'[a-z]'));
                    final hasDigit = value.contains(RegExp(r'[0-9]'));

                    if (!hasUpper || !hasLower || !hasDigit) {
                      return 'Password must include upper, lower case letters and a number';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        Step(
          title: Text('Add Parking Location'),
          isActive: provider.currentStep >= 1,
          content: Form(
            key: locationFormKey,
            child: Column(
              spacing: 10,
              children: [
                Text(
                  'Create Parking Location',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: locationName,
                  decoration: InputDecoration(
                    labelText: 'Location',
                    hintText: 'Enter Parking Location',
                    prefixIcon: Icon(Icons.local_parking_outlined),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter location';
                    }

                    final input = value.trim();
                    if (input.length < 3) {
                      return 'Location Name is too short';
                    }

                    final locationRegex = RegExp(r'^[a-zA-Z0-9\s,.\-#]+$');
                    if (!locationRegex.hasMatch(input)) {
                      return 'Invalid characters in location name';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 15),

                SizedBox(
                  height: 400,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: FlutterMap(
                      options: MapOptions(
                        initialCenter: provider.latitude != null
                            ? LatLng(provider.latitude!, provider.longitude!)
                            : LatLng(27.7171, 85.3240),
                        initialZoom: 13,
                        onTap: (tapPosition, point) {
                          provider.setLocation(point.latitude, point.longitude);
                        },
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        ),
                        MarkerLayer(
                          markers: provider.latitude == null
                              ? []
                              : [
                                  Marker(
                                    point: LatLng(
                                      provider.latitude!,
                                      provider.longitude!,
                                    ),
                                    width: 50,
                                    height: 50,
                                    child: Icon(
                                      Icons.location_pin,
                                      color: Colors.blue,
                                      size: 40,
                                    ),
                                  ),
                                ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                // Text('Latitude : ${provider.latitude ?? "-"}'),
                // Text('Longitude : ${provider.longitude ?? "-"}'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
