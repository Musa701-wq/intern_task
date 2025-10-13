class ListModel {
  final int uid;
  final int id;
  final String title;
  final String body;

  ListModel({
    required this.uid,
    required this.id,
    required this.title,
    required this.body,
  });

  Map<String, dynamic> toJson() {
    return {"userId": uid, "id": id, "title": title, "body": body};
  }

  factory ListModel.fromJson(Map<String, dynamic> json) {
    return ListModel(
      uid: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
