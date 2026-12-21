import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/pages/users/widgets/unverified_users_items.dart';
import 'package:provider/provider.dart';

import '../../provider/get_users_provider.dart';

class UnverifiedUsersPage extends StatefulWidget {
  const UnverifiedUsersPage({super.key});

  @override
  State<UnverifiedUsersPage> createState() => _UnverifiedUsersPageState();
}

class _UnverifiedUsersPageState extends State<UnverifiedUsersPage> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GetUsersProvider>();
    final textStyle = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: EdgeInsets.all(15),
      children: [
        SizedBox(height: 10),
        Text(
          'Unverified Users',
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
            spacing: 10,
            children: [
              SizedBox(
                width: 50,
                child: Text(
                  'S.N.',
                  textAlign: TextAlign.center,
                  style: textStyle.titleMedium,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text('Name', style: textStyle.titleMedium),
              ),
              Expanded(
                flex: 3,
                child: Text('Email', style: textStyle.titleMedium),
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
            : provider.unverifiedUsers.isEmpty
            ? Center(child: Text('No Users Found'))
            : Column(
                spacing: 8,
                children: [
                  for (int i = 0; i < provider.unverifiedUsers.length; i++)
                    UnverifiedUsersItems(
                      id: i,
                      userEntity: provider.unverifiedUsers[i],
                    ),
                ],
              ),
      ],
    );
  }
}
