class AddTodoModel {
  int? id;
  String title;
  String description;
  bool isCompleted;
  String imagePath;
  double latitude;
  double longitude;
  String address;

  AddTodoModel({
    this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
    required this.imagePath,
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "isCompleted": isCompleted ? 1 : 0,
      "imagePath": imagePath,
      "latitude": latitude,
      "longitude": longitude,
      "address": address,
    };
  }

  factory AddTodoModel.fromMap(Map<String, dynamic> map) {
    return AddTodoModel(
      id: map["id"],
      title: map["title"],
      description: map["description"],
      isCompleted: map["isCompleted"] == 1,
      imagePath: map["imagePath"] ?? "",
      latitude: map["latitude"] ?? 0.0,
      longitude: map["longitude"] ?? 0.0,
      address: map["address"] ?? "",
    );
  }
}