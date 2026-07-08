import 'package:third_parties/data.dart';

class MdBrandEntity extends Equatable {
  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int isActive;

  const MdBrandEntity({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
  });

  @override
  List<Object?> get props => [id, name, createdAt, updatedAt, isActive];
}
