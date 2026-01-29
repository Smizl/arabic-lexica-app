class LearningCategory {
  final int? id;
  final String title;

  LearningCategory({this.id, required this.title});

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title};
  }

  factory LearningCategory.fromMap(Map<String, dynamic> map) {
    return LearningCategory(id: map['id'], title: map['title']);
  }
}
