import 'package:eduline_app/modules/assignment_2/services/api_services.dart';
import 'package:eduline_app/modules/assignment_2/services/api_model.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  final UserService _userService = UserService();
  var users = <Users>[].obs;
  var isOffline = false.obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUsers();
  }

  Future<void> loadUsers() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await _userService.fetchUsers();
      users.assignAll(result);
      isOffline.value = false;
    } catch (e) {
      errorMessage.value = "Offline mode: showing cached users";
      isOffline.value = true;
    } finally {
      isLoading.value = false;
    }
  }
}
