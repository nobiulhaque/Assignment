import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import 'package:eduline_app/modules/assignment_2/services/api_model.dart';

class UserService {
  final String url = "https://api.escuelajs.co/api/v1/users";

  Future<List<Users>> fetchUsers() async {
    final box = await Hive.openBox<Users>('usersBox');

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);

        // Convert API data to Hive models
        final users = jsonData.map((e) => Users.fromJson(e)).toList();

        // Clear duplicates / old cache
        await box.clear();

        // Save to Hive
        for (var user in users) {
          await box.add(user);
        }

        return users;
      } else {
        throw Exception("Failed to load users");
      }
    } catch (e) {
      // Fallback: load cached users
      if (box.isNotEmpty) {
        return box.values.toList();
      } else {
        throw Exception("No cached data available");
      }
    }
  }
}
