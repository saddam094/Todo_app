import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'package:todo/database/database_helper/database_helper.dart';
import 'package:todo/database/model/add_todo_model.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:todo/features/dashboard/controller/dashboard_controller.dart';
import 'package:todo/res/utils/utils.dart';

class AddTodoController extends GetxController {

  final dashboardController = Get.put(DashboardController());

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  RxString imagePath = ''.obs;
  RxString address = ''.obs;
  RxDouble lat = 0.0.obs;
  RxDouble lng = 0.0.obs;

  RxBool isLoadingLocation = false.obs;

  Future<void> addTodo() async {
    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        imagePath.value.isEmpty ||
        lat.value == 0.0 ||
        lng.value == 0.0) {

      Get.snackbar("Error", "All fields are required");
      return;
    }

    try {

      String permanentImagePath = await saveImagePermanently(imagePath.value);

      AddTodoModel todo = AddTodoModel(
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        imagePath: permanentImagePath,
        latitude: lat.value,
        longitude: lng.value,
        isCompleted: false,
        address: address.value
      );


      int insertedId = await DatabaseHelper.instance.insertTodo(todo);

      if (kDebugMode) {
        print("Inserted ID: $insertedId");
      }


      titleController.clear();
      descriptionController.clear();
      imagePath.value = "";
      lat.value = 0.0;
      lng.value = 0.0;

      Get.back();
      dashboardController.todoList.value = [];
      dashboardController.totalTodo.value = 0;
      dashboardController.completedTodo.value = 0;
      dashboardController.notCompletedTodo.value = 0;
      dashboardController.fetchTodos();

      Get.snackbar("Success", "Todo added successfully");
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
      if (kDebugMode) {
        print(e);
      }
    }
  }

  /// pick image by camera
  Future<void> pickImageFromCamera() async {

    bool granted = await requestPermissions(isCamera: true);
    if (!granted) {
      Utils.toastMessageTop('false not camera access');
      return;
    };

    final ImagePicker picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(
          source: ImageSource.camera,
          maxHeight: 800,
          maxWidth: 800,
          imageQuality: 90
      );

      if (image != null) {
        imagePath.value = image.path;
      }

    } catch (e) {
      Get.snackbar("Error", "Camera failed to open");
    }

  }

  Future<String> saveImagePermanently(String tempPath) async {
    final Directory appDir = await getApplicationDocumentsDirectory();

    final Directory imageDir =
    Directory('${appDir.path}/TodoImages');

    if (!await imageDir.exists()) {
      await imageDir.create(recursive: true);
    }

    final String fileName =
        '${DateTime.now().millisecondsSinceEpoch}${extension(tempPath)}';

    final String newPath = '${imageDir.path}/$fileName';

    final File newImage = await File(tempPath).copy(newPath);

    return newImage.path;
  }

  /// pick current location
  Future<void> getCurrentLocation() async {
    try {
      bool granted = await requestPermissions(isCamera: false);
      if (!granted) {
        Utils.toastMessageTop('Location permission denied');
        return;
      }

      isLoadingLocation.value = true;

      bool serviceEnabled =
      await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        isLoadingLocation.value = false;
        Get.snackbar("Error", "Location service disabled");
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      lat.value = position.latitude;
      lng.value = position.longitude;

      List<Placemark> placemarks =
      await placemarkFromCoordinates(lat.value, lng.value);

      Placemark place = placemarks.first;

      address.value =
      "${place.locality}, ${place.administrativeArea}, ${place.country}";

      isLoadingLocation.value = false;

    } catch (e) {
      isLoadingLocation.value = false;
      Get.snackbar("Error", "Location failed");
    }
  }

  /// Request Permission
  Future<bool> requestPermissions({bool isCamera = false}) async {

    if (isCamera) {
      var cameraStatus = await Permission.camera.request();

      if (cameraStatus.isDenied) {
        Get.snackbar("Error", "Camera permission required");
        return false;
      }

      if (cameraStatus.isPermanentlyDenied) {
        await openAppSettings();
        return false;
      }

      return true;
    } else {
      var locationStatus = await Permission.locationWhenInUse.request();

      if (locationStatus.isDenied) {
        Get.snackbar("Error", "Location permission required");
        return false;
      }

      if (locationStatus.isPermanentlyDenied) {
        await openAppSettings();
        return false;
      }

      return true;
    }
  }



  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}