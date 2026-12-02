import 'package:nivo/features/growth/data/models/life_area_model.dart';

/// Recommendation content type used cleanly across Growth and Library.
enum GrowthRecKind { habit, article, video, book, technique }

/// Tailored Growth recommendation linked to a specific [LifeAreaId].
class GrowthRecommendationModel {
  const GrowthRecommendationModel({
    required this.id,
    required this.areaId,
    required this.kind,
    required this.titleAr,
    required this.titleEn,
    required this.whyAr,
    required this.whyEn,
    required this.benefitAr,
    required this.benefitEn,
    required this.howAr,
    required this.howEn,
    required this.durationMinutes,
    required this.tags,
  });

  final String id;
  final LifeAreaId areaId;
  final GrowthRecKind kind;
  final String titleAr;
  final String titleEn;
  final String whyAr;
  final String whyEn;
  final String benefitAr;
  final String benefitEn;
  final String howAr;
  final String howEn;
  final int durationMinutes;
  final List<String> tags;

  String localizedTitle(bool isArabic) => isArabic ? titleAr : titleEn;
  String localizedWhy(bool isArabic) => isArabic ? whyAr : whyEn;
  String localizedBenefit(bool isArabic) => isArabic ? benefitAr : benefitEn;
  String localizedHow(bool isArabic) => isArabic ? howAr : howEn;
}
