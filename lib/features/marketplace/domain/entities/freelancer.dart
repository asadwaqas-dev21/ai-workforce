import 'package:equatable/equatable.dart';

class Freelancer extends Equatable {
  final String id;
  final String name;
  final String title;
  final String bio;
  final double hourlyRate;
  final double rating;
  final int completedProjects;
  final int reviewCount;
  final List<String> skills;
  final List<SkillScore> skillScores;
  final String avatarInitials;
  final bool isOnline;
  final bool isVerified;
  final String location;
  final int responseTime; // in hours

  const Freelancer({
    required this.id,
    required this.name,
    required this.title,
    required this.bio,
    required this.hourlyRate,
    required this.rating,
    required this.completedProjects,
    required this.reviewCount,
    required this.skills,
    this.skillScores = const [],
    required this.avatarInitials,
    this.isOnline = false,
    this.isVerified = false,
    this.location = '',
    this.responseTime = 2,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        title,
        bio,
        hourlyRate,
        rating,
        completedProjects,
        reviewCount,
        skills,
        avatarInitials,
        isOnline,
        isVerified,
      ];
}

class SkillScore extends Equatable {
  final String skillName;
  final double score; // 0.0 to 1.0
  final String level; // 'Beginner', 'Intermediate', 'Expert', 'Master'

  const SkillScore({
    required this.skillName,
    required this.score,
    required this.level,
  });

  @override
  List<Object?> get props => [skillName, score, level];
}
