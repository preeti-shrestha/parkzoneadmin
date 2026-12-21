import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/presentation/provider/slot_provider.dart';
import 'package:provider/provider.dart';

class UpdateSlotPage extends StatefulWidget {
  const UpdateSlotPage({super.key});

  @override
  State<UpdateSlotPage> createState() => _UpdateSlotPageState();
}

class _UpdateSlotPageState extends State<UpdateSlotPage> {
  FirebaseFirestore db = FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;

  TextEditingController twoWheelerSlot = TextEditingController();
  TextEditingController fourWheelerSlot = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SlotProvider>();
    final scheme=Theme.of(context).colorScheme;
    final textStyle=Theme.of(context).textTheme;
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            spacing: 10,
            children: [
              Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        spacing: 8,
                        children: [
                          Text(
                              provider.totalSlots.toString(),
                            style: textStyle.headlineMedium,
                          ),
                          Text(
                            'Total Existing Slots',
                            style: textStyle.bodyMedium,
                            textAlign: TextAlign.center,
                          )
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        spacing: 8,
                        children: [
                          Text(
                            provider.totalTwoWheelerSlots.toString(),
                            style: textStyle.headlineMedium,
                          ),
                          Text(
                            'Total Two Wheeler Slots',
                            style: textStyle.bodyMedium,
                            textAlign: TextAlign.center,
                          )
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        spacing: 8,
                        children: [
                          Text(
                            provider.totalFourWheelerSlots.toString(),
                            style: textStyle.headlineMedium,
                          ),
                          Text(
                            'Total Four Wheeler Slots',
                            style: textStyle.bodyMedium,
                            textAlign: TextAlign.center,
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    Center(
                      child: Text(
                        'Add Slots',
                        style: textStyle.titleMedium,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Two Wheeler Slots',
                      textAlign: TextAlign.center,
                      style: textStyle.labelLarge,
                    ),
                    TextFormField(
                      controller: twoWheelerSlot,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: 'Enter two wheeler slot number',
                        label: Text('Slots'),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return null;
                        }
                        final number = int.tryParse(value);
                        if (number == null) {
                          return 'Enter a valid number';
                        }
                        if (number < 0) {
                          return 'Enter a positive number';
                        }
                        return null;
                      },
                    ),
                    Text(
                      'Four Wheeler Slots',
                      textAlign: TextAlign.center,
                      style: textStyle.labelLarge,
                    ),
                    TextFormField(
                      controller: fourWheelerSlot,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: 'Enter four wheeler slot number',
                        label: Text('Slots'),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return null;
                        }
                        final number = int.tryParse(value);
                        if (number == null) {
                          return 'Enter a valid number';
                        }
                        if (number < 0) {
                          return 'Enter a positive number';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              provider.loading
                  ? Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          provider.updateSlots(
                            twoWheelerSlot.text.trim().isEmpty
                                ? 0
                                : int.parse(twoWheelerSlot.text),
                            fourWheelerSlot.text.trim().isEmpty
                                ? 0
                                : int.parse(fourWheelerSlot.text),
                          );
                          twoWheelerSlot.clear();
                          fourWheelerSlot.clear();
                        }
                      },
                      child: Text('Update'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
