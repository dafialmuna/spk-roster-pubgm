class Criteria {
  int? id;
  String name;
  String type; // 'Benefit' or 'Cost'
  double weight;

  Criteria({
    this.id,
    required this.name,
    required this.type,
    required this.weight,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'weight': weight,
    };
  }

  factory Criteria.fromMap(Map<String, dynamic> map) {
    return Criteria(
      id: map['id'],
      name: map['name'],
      type: map['type'],
      weight: map['weight'],
    );
  }
}
