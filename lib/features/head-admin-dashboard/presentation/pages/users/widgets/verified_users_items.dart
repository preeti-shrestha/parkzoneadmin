import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/user_entity.dart';

class VerifiedUsersItems extends StatelessWidget {
  final int id;
  final UserEntity userEntity;
  const VerifiedUsersItems({
    super.key,
    required this.id,
    required this.userEntity,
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
        spacing: 10,
        children: [
          SizedBox(
            width: 50,
            child: Text(
              (id + 1).toString(),
              textAlign: TextAlign.center,
              style: textStyle.bodyMedium,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              userEntity.userName ?? '',
              overflow: TextOverflow.ellipsis,
              style: textStyle.bodyMedium,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              userEntity.userEmail ?? '',
              overflow: TextOverflow.ellipsis,
              style: textStyle.bodyMedium,
            ),
          ),
          SizedBox(
            width: 100,
            child: Center(child: Icon(Icons.verified_user_outlined)),
          ),
        ],
      ),
    );
  }
}
