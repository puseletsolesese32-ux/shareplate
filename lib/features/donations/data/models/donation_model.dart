class DonationModel {
  final String id;
  final String foodName;
  final String description;
  final String quantity;
  final String location;
  final DateTime availableUntil;

  const DonationModel({
    required this.id,
    required this.foodName,
    required this.description,
    required this.quantity,
    required this.location,
    required this.availableUntil,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'foodName': foodName,
      'description': description,
      'quantity': quantity,
      'location': location,
      'availableUntil': availableUntil.toIso8601String(),
    };
  }

  factory DonationModel.fromMap(Map<String, dynamic> map) {
    return DonationModel(
      id: map['id'] as String,
      foodName: map['foodName'] as String,
      description: map['description'] as String,
      quantity: map['quantity'] as String,
      location: map['location'] as String,
      availableUntil: DateTime.parse(map['availableUntil'] as String),
    );
  }
}
