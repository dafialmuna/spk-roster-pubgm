class Alternative {
  int? id;
  String name;

  Alternative({
    this.id,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  factory Alternative.fromMap(Map<String, dynamic> map) {
    return Alternative(
      id: map['id'],
      name: map['name'],
    );
  }
}
