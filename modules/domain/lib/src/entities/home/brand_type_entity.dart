import 'package:third_parties/data.dart';

class BrandTypeEntity extends Equatable {
  final int id;
  final String name;
  final int brandId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int isActive;

  const BrandTypeEntity({
    required this.id,
    required this.name,
    required this.brandId,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    brandId,
    createdAt,
    updatedAt,
    isActive,
  ];
}
