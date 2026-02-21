import 'dart:io';

import 'package:flutter/material.dart';
import 'package:todo/features/add_todo/view/add_todo_screen.dart';
import 'package:todo/features/dashboard/controller/dashboard_controller.dart';
import 'package:todo/res/color/app_color.dart';
import 'package:get/get.dart';
import 'package:todo/res/constant/constant_data.dart';
import 'package:todo/res/utils/utils.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  final dashboardController = Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Constant.height * 1,
        width: Constant.width * 1,
        child: Stack(
          children: [
            /// Main Container
            Container(
              height: Constant.height * 1,
              width: Constant.width * 1,
              padding: EdgeInsets.only(
                left: Constant.width * .03,
                right: Constant.width * .03,
                top: Constant.height * .16
              ),
              decoration: BoxDecoration(
                // color: AppColors.greenColor
              ),
              child: Column(
                spacing: Constant.height * .01,
                children: [
                  /// Count Cards
                  Obx(() {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        /// Total
                        statusCountCard('Total', dashboardController.totalTodo.value, AppColors.pinkColor),

                        /// Completed
                        statusCountCard('Completed', dashboardController.completedTodo.value, AppColors.greenColor),

                        /// Not Completed
                        statusCountCard('In-Completed', dashboardController.notCompletedTodo.value, AppColors.redColor),
                      ],
                    );
                  },),

                  /// Title + Filter
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Todos', style: TextStyle(fontSize: Constant.width * .04, fontWeight: FontWeight.bold, color: AppColors.blackColor)),

                      /// Filter
                      SizedBox()
                    ],
                  ),

                  /// Todos List
                  Container(
                    height: Constant.height * .65,
                    width: Constant.width * 1,
                    color: AppColors.transparent,
                    child: Obx(() {
                      if(dashboardController.todoList.isEmpty){
                        return Center(
                          child: Text('No Todos Added', style: TextStyle(fontSize: Constant.width * .04, fontWeight: FontWeight.w500, color: AppColors.yellowColor)),
                        );
                      }
                      return ListView.builder(
                        itemCount: dashboardController.todoList.length,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {

                          final todo = dashboardController.todoList[index];

                          return todoCard(
                            todo.id.toString(),
                            todo.title,
                            todo.description,
                            todo.latitude,
                            todo.longitude,
                            todo.isCompleted,
                            todo.imagePath,
                            todo.address,
                          );
                        },
                      );
                    }),
                  )
                ],
              ),
            ),


            /// Heading Container
            Obx(() {
              return Container(
                height: Constant.height * .15,
                width: Constant.width * 1,
                padding: EdgeInsets.only(
                    left: Constant.width * .1,
                    right: Constant.width * .1,
                    top: Constant.height  * .045
                ),
                decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(Constant.width * .05),
                        bottomRight: Radius.circular(Constant.width * .05)
                    )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// empty box
                    SizedBox(width: Constant.width * .05,),

                    /// Title
                    Text('Todo', style: TextStyle(fontSize: Constant.width * .06, fontWeight: FontWeight.bold, color: AppColors.whiteColor)),

                    /// Wifi Status
                    Container(
                      height: Constant.height * .05,
                      width: Constant.width * .11,
                      decoration: BoxDecoration(
                        color: dashboardController.isWifiEnabled.value ? AppColors.greenColor.withAlpha(100) : AppColors.redColor.withAlpha(100),
                        borderRadius: BorderRadius.circular(Constant.width * .015)
                      ),
                      child: Icon(dashboardController.isWifiEnabled.value ? Icons.wifi : Icons.wifi_off, size: Constant.width * .07, color: dashboardController.isWifiEnabled.value ? AppColors.greenColor : AppColors.redColor)
                    )
                  ],
                ),
              );
            },),
            
            /// Add New Task Button
            Positioned(
              top: Constant.height * .88,
              left: Constant.width * .3,
              child: InkWell(
                onTap: () {
                  Get.to(() => AddTodoScreen());
                },
                child: Container(
                  height: Constant.height * .055,
                  width: Constant.width * .4,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(Constant.width * .06),
                  ),
                  child: Center(
                    child: Text('Add Todo', style: TextStyle(fontSize: Constant.width * .04, fontWeight: FontWeight.bold, color: AppColors.whiteColor), maxLines: 1, overflow: TextOverflow.ellipsis),

                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Todos Card
  Widget todoCard(String id, title, description, double lat, double lng, bool isCompleted, String imagePath, address){
    return InkWell(
      onTap: () {
        showTodoDetails(title, description, lat, lng, isCompleted, imagePath, address);
      },
      child: Container(
        height: Constant.height * .13,
        width: Constant.width * 1,
        margin: EdgeInsets.only(
          bottom: Constant.height * .015
        ),
        padding: EdgeInsets.only(
          left: Constant.width * .02,
          right: Constant.width * .02,
          top: Constant.height * .005,
          bottom: Constant.height * .007
        ),
        decoration: BoxDecoration(
          color: AppColors.primaryColor.withAlpha(80),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constant.width * .04),
            bottomRight: Radius.circular(Constant.width * .04)
          ),
          border: Border.all(
            color: AppColors.primaryColor
          )
        ),
        child: Row(
          spacing: Constant.width * .02,
          children: [
            /// Image Container
            Container(
              height: Constant.height * .1,
              width: Constant.width * .2,
              decoration: BoxDecoration(
                color: AppColors.blackColor.withAlpha(10),
                borderRadius: BorderRadius.circular(Constant.width * .015),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(Constant.width * .015),
                child: imagePath.isNotEmpty
                    ? Image.file(
                  File(imagePath),
                  fit: BoxFit.cover,
                )
                    : Icon(Icons.image, color: AppColors.greyColor),
              ),
            ),

            /// content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: Constant.width * .005,
                children: [

                  SizedBox(height: Constant.height * .007),

                  /// Title
                  Text(title, style: TextStyle(fontSize: Constant.width * .04, fontWeight: FontWeight.bold, color: AppColors.blackColor), maxLines: 1, overflow: TextOverflow.ellipsis),

                  /// Address
                  Row(
                    children: [
                      Text('Address : ', style: TextStyle(fontSize: Constant.width * .035, fontWeight: FontWeight.bold, color: AppColors.blackColor),),
                      Expanded(child: Text(address, style: TextStyle(fontSize: Constant.width * .035, color: AppColors.whiteColor), maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ],
                  ),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Desc : ', style: TextStyle(fontSize: Constant.width * .035, fontWeight: FontWeight.bold, color: AppColors.blackColor),),
                      Expanded(child: Text(description, style: TextStyle(fontSize: Constant.width * .035, color: AppColors.whiteColor), maxLines: 2, overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                ],
              ),
            ),

            /// CheckBox + delete button
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                /// check box
                Transform.scale(
                  scale: 1.5,
                  child: Checkbox(
                    value: isCompleted,
                    activeColor: AppColors.greenColor.withAlpha(200),
                    onChanged: (value) {
                      dashboardController.toggleTodoStatus(dashboardController.todoList.firstWhere((element) => element.id.toString() == id));
                    },
                  ),
                ),

                /// delete button
                InkWell(
                  onTap: () {
                    dashboardController.deleteTodo(int.parse(id));
                  },
                  child: Container(
                    height: Constant.height * .035,
                    width: Constant.width * .08,
                    decoration: BoxDecoration(
                      color: AppColors.redColor.withAlpha(150),
                      borderRadius: BorderRadius.circular(Constant.width * .01),
                    ),
                    child: Icon(Icons.delete, size: Constant.width * .05, color: AppColors.whiteColor),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget statusCountCard(String title, int count, Color color1){
    return Stack(
      children: [
        /// BG
        Container(
          height: Constant.height * .08,
          width: Constant.width * .3,
          decoration: BoxDecoration(
              color: color1,
              borderRadius: BorderRadius.circular(Constant.width * .02)
          ),
        ),

        /// Content
        Positioned(
          left: Constant.width * .02,
          child: Container(
            height: Constant.height * .08,
            width: Constant.width * .28,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(Constant.width * .02),
              border: Border.all(
                  color: color1
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                /// Count
                Text(title, style: TextStyle(fontSize: Constant.width * .035, fontWeight: FontWeight.bold, color: AppColors.blackColor), maxLines: 1, overflow: TextOverflow.ellipsis),

                /// Status
                Text(count.toString(), style: TextStyle(fontSize: Constant.width * .055, fontWeight: FontWeight.bold, color: AppColors.blackColor), maxLines: 1, overflow: TextOverflow.ellipsis)
              ],
            ),
          ),
        )
      ],
    );
  }

  /// Show Todos Details
  void showTodoDetails(
      String title,
      String description,
      double lat,
      double lng,
      bool isCompleted,
      String imagePath,
      String address,
      ) {
    final ScrollController scrollController = ScrollController();
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Container(
          padding: EdgeInsets.all(16),
          height: Constant.height * .6,
          child: Scrollbar(
            controller: scrollController,
            thumbVisibility: true,
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// Title
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  /// Image
                  if (imagePath.isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        File(imagePath),
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                  SizedBox(height: 10),

                  /// Description
                  Text(
                    "Description",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(description),

                  SizedBox(height: 10),

                  /// Address
                  Text(
                    "Address",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),


                  Text(address),

                  /// Latitude & Longitude
                  Text("Location",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),

                  Row(
                    children: [
                      Icon(Icons.my_location, size: 18),
                      SizedBox(width: 6),
                      Expanded(child: Text("Latitude : $lat")),
                    ],
                  ),

                  SizedBox(height: 4),

                  Row(
                    children: [
                      Icon(Icons.location_on, size: 18),
                      SizedBox(width: 6),
                      Expanded(child: Text("Longitude : $lng")),
                    ],
                  ),

                  SizedBox(height: 10),

                  /// Status
                  Row(
                    children: [
                      Text(
                        "Status : ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        isCompleted ? "Completed" : "Pending",
                        style: TextStyle(
                          color: isCompleted ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  /// Close Button
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Get.back(),
                      child: Text("Close"),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
