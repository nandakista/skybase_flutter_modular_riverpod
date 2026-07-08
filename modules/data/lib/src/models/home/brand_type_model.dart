import 'package:domain/domain.dart';

class BrandTypeModel {
  final int? id;
  final String? name;
  final int? brandId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? isActive;

  BrandTypeModel({
    this.id,
    this.name,
    this.brandId,
    this.createdAt,
    this.updatedAt,
    this.isActive,
  });

  factory BrandTypeModel.fromJson(Map<String, dynamic> json) => BrandTypeModel(
    id: json["id"],
    name: json["name"],
    brandId: json["brand_id"],
    createdAt: DateTime.parse(json["created_at"]).toLocal(),
    updatedAt: DateTime.parse(json["updated_at"]).toLocal(),
    isActive: json["is_active"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "brand_id": brandId,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "is_active": isActive,
  };
}

extension GithubUserModelExtension on BrandTypeModel {
  BrandTypeEntity toEntity() {
    return BrandTypeEntity(
      id: id ?? 0,
      isActive: isActive ?? 0,
      brandId: brandId ?? 0,
      name: name ?? '',
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}
