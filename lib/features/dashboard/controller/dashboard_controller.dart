import 'package:get/get.dart';
import 'package:todo/database/database_helper/database_helper.dart';
import 'package:todo/database/model/add_todo_model.dart';
import 'package:geocoding/geocoding.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class DashboardController extends GetxController {

  final Connectivity _connectivity = Connectivity();

  RxBool isWifiEnabled = false.obs;
  RxString selectedFilter = 'All'.obs;

  RxInt totalTodo = 0.obs;
  RxInt completedTodo = 0.obs;
  RxInt notCompletedTodo = 0.obs;

  RxList<AddTodoModel> todoList = <AddTodoModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTodos();
    _initConnectivity();
    _listenToConnectivity();
  }

  /// Fetch todos
  Future<void> fetchTodos() async {

    todoList.value = [];

    final data = await DatabaseHelper.instance.fetchTodos();
    todoList.assignAll(data);

    /// Calculate counts
    totalTodo.value = todoList.length;

    completedTodo.value = todoList.where((todo) => todo.isCompleted).length;

    notCompletedTodo.value = todoList.where((todo) => !todo.isCompleted).length;
  }

  /// Update Status
  Future<void> toggleTodoStatus(AddTodoModel todo) async {
    try {
      /// Toggle value
      todo.isCompleted = !todo.isCompleted;

      /// Update in database
      await DatabaseHelper.instance.updateTodo(todo);

      /// Refresh list
      await fetchTodos();

    } catch (e) {
      print("Error updating status: $e");
    }
  }

  /// Delete
  Future<void> deleteTodo(int id) async {
    try {
      await DatabaseHelper.instance.deleteTodo(id);

      /// Refresh list + counts
      todoList.value = [];
      await fetchTodos();

      Get.snackbar("Deleted", "Todo deleted successfully");
    } catch (e) {
      print("Delete error: $e");
      Get.snackbar("Error", "Failed to delete todo");
    }
  }

  /// get Address by using lat & lng
  // Future<String> getAddressFromLatLng(double lat, double lng) async {
  //   try {
  //     List<Placemark> placemarks =
  //     await placemarkFromCoordinates(lat, lng);
  //
  //     Placemark place = placemarks.first;
  //
  //     // Build clean address without plus code
  //     String address = [
  //       place.subLocality,
  //       place.locality,
  //       place.administrativeArea,
  //       place.postalCode,
  //       place.country,
  //     ]
  //         .where((element) => element != null && element!.isNotEmpty)
  //         .join(", ");
  //
  //     return address;
  //   } catch (e) {
  //     return "Address not found";
  //   }
  // }

  /// Check current status when app starts
  Future<void> _initConnectivity() async {
    final result = await _connectivity.checkConnectivity();
    _updateConnectionStatus(result);
  }

  /// Listen for real-time updates
  void _listenToConnectivity() {
    _connectivity.onConnectivityChanged.listen((results) {
      _updateConnectionStatus(results);
    });
  }

  /// Update WiFi status
  void _updateConnectionStatus(List<ConnectivityResult> results) {
    if (results.contains(ConnectivityResult.wifi)) {
      isWifiEnabled.value = true;
    } else {
      isWifiEnabled.value = false;
    }
  }
}
