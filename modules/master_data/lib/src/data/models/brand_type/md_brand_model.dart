import 'package:master_data/master_data.dart';

class MdBrandModel {
  final int? id;
  final String? name;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? isActive;

  MdBrandModel({
    this.id,
    this.name,
    this.createdAt,
    this.updatedAt,
    this.isActive,
  });

  factory MdBrandModel.fromJson(Map<String, dynamic> json) => MdBrandModel(
    id: json["id"],
    name: json["name"],
    createdAt: DateTime.parse(json["created_at"]).toLocal(),
    updatedAt: DateTime.parse(json["updated_at"]).toLocal(),
    isActive: json["is_active"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "is_active": isActive,
  };
}

extension BrandModelExtension on MdBrandModel {
  MdBrandEntity toEntity() {
    return MdBrandEntity(
      id: id ?? 0,
      isActive: isActive ?? 0,
      name: name ?? '',
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}