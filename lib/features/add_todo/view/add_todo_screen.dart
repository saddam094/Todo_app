import 'dart:io';

import 'package:flutter/material.dart';
import 'package:todo/features/add_todo/controller/add_todo_controller.dart';
import 'package:todo/res/color/app_color.dart';
import 'package:get/get.dart';
import 'package:todo/res/common/common_button.dart';
import 'package:todo/res/constant/constant_data.dart';

class AddTodoScreen extends StatefulWidget {
  const AddTodoScreen({super.key});

  @override
  State<AddTodoScreen> createState() => _AddTodoScreenState();
}

class _AddTodoScreenState extends State<AddTodoScreen> {

  final addTodoController = Get.put(AddTodoController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Todo', style: TextStyle(fontSize: Constant.width * .05, fontWeight: FontWeight.bold, color: AppColors.whiteColor)),
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: Container(
            height: Constant.height * .04,
            width: Constant.width * .08,
            margin: EdgeInsets.symmetric(
              horizontal: Constant.width * .02,
              vertical: Constant.height * .01
            ),
            decoration: BoxDecoration(
              color: AppColors.transparent,
              border: Border.all(
                color: AppColors.whiteColor,
                width: Constant.width * .005
              ),
              borderRadius: BorderRadius.circular(Constant.width * .03)
            ),
            child: Center(
              child: Icon(Icons.chevron_left, size: Constant.width * .1, color: AppColors.whiteColor),
            ),
          ),
        ),

      ),
      backgroundColor: AppColors.whiteColor,
      body: Container(
        height: Constant.height * 1,
        width: Constant.width * 1,
        padding: EdgeInsets.symmetric(
          horizontal: Constant.width * .03
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: Constant.height * .03),
          
              TextField(
                controller: addTodoController.titleController,
                decoration: InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
              ),
          
              SizedBox(height: Constant.height * .02),
          
              /// Add Location
              Obx(() => Container(
                height: Constant.height * .07,
                width: Constant.width * 1,
                padding: EdgeInsets.only(
                  left: Constant.width * .03
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Constant.width * .015),
                  border: Border.all(
                    color: addTodoController.isLoadingLocation.value ? AppColors.primaryColor : AppColors.blackColor.withAlpha(150)
                  )
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(addTodoController.address.value.isEmpty ? "No Location Selected" : addTodoController.address.value,style: TextStyle(fontSize: Constant.width * .04, color: AppColors.blackColor), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
          
                    InkWell(
                      onTap: () {
                        addTodoController.getCurrentLocation();
                      },
                      child: Container(
                        height: Constant.height * .1,
                        width: Constant.width * .3,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withAlpha(50),
                          border: Border(
                            left: BorderSide(
                              color: addTodoController.isLoadingLocation.value ? AppColors.primaryColor : AppColors.blackColor.withAlpha(150)
                            )
                          ),
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(Constant.width * .015),
                            bottomRight: Radius.circular(Constant.width * .015)
                          )
                        ),
                        child: Center(
                          child: addTodoController.isLoadingLocation.value ? CircularProgressIndicator(color: AppColors.whiteColor) : Text('Get Location', style: TextStyle(fontSize: Constant.width * .04, fontWeight: FontWeight.w500, color: AppColors.primaryColor),),
                        ),
                      ),
                    )
                  ],
                ),
              )),
          
              SizedBox(height: Constant.height * .02),
          
              /// image picker
              Obx(() => Container(
                height: Constant.height * .12,
                width: Constant.width * 1,
                padding: EdgeInsets.only(
                    left: Constant.width * .03
                ),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Constant.width * .015),
                    border: Border.all(
                        color: AppColors.blackColor.withAlpha(150)
                    )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    addTodoController.imagePath.value.isEmpty
                        ? Text("No Image Selected")
                        : Padding(
                          padding: EdgeInsets.only(
                            bottom: Constant.height * .01,
                            top: Constant.height * .01
                          ),
                          child: Image.file(File(addTodoController.imagePath.value), height: 120),
                        ),
          
                    InkWell(
                      onTap: () {
                        addTodoController.pickImageFromCamera();
                      },
                      child: Container(
                        height: Constant.height * .12,
                        width: Constant.width * .3,
                        decoration: BoxDecoration(
                            color: AppColors.primaryColor.withAlpha(50),
                            border: Border(
                                left: BorderSide(
                                    color: AppColors.blackColor.withAlpha(150)
                                )
                            ),
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(Constant.width * .015),
                                bottomRight: Radius.circular(Constant.width * .015)
                            )
                        ),
                        child: Center(
                          child: Text('Take Photo', style: TextStyle(fontSize: Constant.width * .04, fontWeight: FontWeight.w500, color: AppColors.primaryColor),),
                        ),
                      ),
                    )
                  ],
                ),
              )),
          
              SizedBox(height: Constant.height * .02),
          
              TextField(
                controller: addTodoController.descriptionController,
                decoration: InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),

              SizedBox(height: Constant.height * .02),

              Visibility(
                visible: MediaQuery.of(context).viewInsets.bottom == 0,
                child: SizedBox(height: Constant.height * .255),
              ),

              CommonButton(
                  onTap: () {
                    addTodoController.addTodo();
                  },
                  title: 'Save Todo',
                  height: Constant.height * .055,
                  width: Constant.width * .9
              ),
          
              SizedBox(height: Constant.height * .07)
            ],
          ),
        ),
      ),
    );
  }
}
