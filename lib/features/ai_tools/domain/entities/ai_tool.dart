import 'package:equatable/equatable.dart';

class AITool extends Equatable {
  final String id;
  final String name;
  final String description;
  final String category;
  final String iconName;
  final bool isPremium;
  final List<String> capabilities;
  final double monthlyPrice;

  const AITool({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.iconName,
    this.isPremium = false,
    this.capabilities = const [],
    this.monthlyPrice = 0,
  });

  @override
  List<Object?> get props => [id, name, category, isPremium];
}
