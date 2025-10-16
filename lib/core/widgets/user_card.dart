import 'package:flutter/material.dart';
import 'package:eduline_app/modules/assignment_2/services/api_model.dart';

class UserCard extends StatelessWidget {
  final Users user;
  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: (user.avatar != null && user.avatar!.isNotEmpty)
                  ? NetworkImage(user.avatar!)
                  : const AssetImage('assets/images/default_avatar.png')
                      as ImageProvider,
              onBackgroundImageError: (_, __) {},
            ),
            const SizedBox(height: 10),
            Text(
              user.name ?? 'Unknown',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              user.email ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
