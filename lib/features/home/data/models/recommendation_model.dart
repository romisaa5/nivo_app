import 'package:flutter/material.dart';

/// Mock personalized recommendation shown in featured and daily rec cards.
class RecommendationModel {
  const RecommendationModel({
    required this.id,
    required this.title,
    required this.typeLabel,
    required this.lifeAreaLabel,
    required this.whyText,
    required this.benefitText,
    required this.howText,
    required this.durationMinutes,
    required this.categoryLabel,
    required this.icon,
    this.evidenceText,
  });

  final String id;
  final String title;
  final String typeLabel;
  final String lifeAreaLabel;
  final String whyText;
  final String benefitText;
  final String howText;
  final int durationMinutes;
  final String categoryLabel;
  final IconData icon;
  final String? evidenceText;
}
