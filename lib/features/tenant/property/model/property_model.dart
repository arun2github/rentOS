/// Property model - plain Dart class holding property data
class PropertyModel {
  final String id;
  final String name;
  final String address;
  final String roomType;
  final String bedInfo;
  final String leaseStartDate;
  final String leaseEndDate;
  final List<String> amenities;
  final int moveInPhotosCount;

  PropertyModel({
    required this.id,
    required this.name,
    required this.address,
    required this.roomType,
    required this.bedInfo,
    required this.leaseStartDate,
    required this.leaseEndDate,
    required this.amenities,
    this.moveInPhotosCount = 0,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      roomType: json['roomType'] ?? '',
      bedInfo: json['bedInfo'] ?? '',
      leaseStartDate: json['leaseStartDate'] ?? '',
      leaseEndDate: json['leaseEndDate'] ?? '',
      amenities: List<String>.from(json['amenities'] ?? []),
      moveInPhotosCount: json['moveInPhotosCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'roomType': roomType,
      'bedInfo': bedInfo,
      'leaseStartDate': leaseStartDate,
      'leaseEndDate': leaseEndDate,
      'amenities': amenities,
      'moveInPhotosCount': moveInPhotosCount,
    };
  }
}
