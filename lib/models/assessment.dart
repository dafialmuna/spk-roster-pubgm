class Assessment {
  int? id;
  int alternativeId;
  int criteriaId;
  double value;

  Assessment({
    this.id,
    required this.alternativeId,
    required this.criteriaId,
    required this.value,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'alternative_id': alternativeId,
      'criteria_id': criteriaId,
      'value': value,
    };
  }

  factory Assessment.fromMap(Map<String, dynamic> map) {
    return Assessment(
      id: map['id'],
      alternativeId: map['alternative_id'],
      criteriaId: map['criteria_id'],
      value: map['value'],
    );
  }
}
