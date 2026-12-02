import 'package:flutter/material.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';

/// Evidence bullet explaining why NVIO matched this recommendation.
class RecEvidenceItem {
  const RecEvidenceItem({
    required this.textAr,
    required this.textEn,
    required this.sourceAr,
    required this.sourceEn,
  });

  final String textAr;
  final String textEn;
  final String sourceAr;
  final String sourceEn;

  String text(bool isAr) => isAr ? textAr : textEn;
  String source(bool isAr) => isAr ? sourceAr : sourceEn;
}

/// Complete categorized recommendation displayed on [RecommendationCard].
class RichRecommendationModel {
  const RichRecommendationModel({
    required this.id,
    required this.category,
    required this.format,
    required this.level,
    required this.titleAr,
    required this.titleEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.durationMinutes,
    required this.baseMatchPercent,
    required this.topicIds,
    required this.evidence,
    required this.icon,
    this.areaId,
  });

  final String id;
  final RecCategory category;
  final RecFormat format;
  final RecLevel level;
  final String titleAr;
  final String titleEn;
  final String descriptionAr;
  final String descriptionEn;
  final int durationMinutes;
  final int baseMatchPercent;
  final List<String> topicIds;
  final List<RecEvidenceItem> evidence;
  final IconData icon;
  final LifeAreaId? areaId;

  String title(bool isAr) => isAr ? titleAr : titleEn;
  String description(bool isAr) => isAr ? descriptionAr : descriptionEn;

  int computedMatchPercent({
    required Set<String> activeInterests,
    required RecLevel? preferredLevel,
  }) {
    var score = baseMatchPercent;
    if (topicIds.any(activeInterests.contains)) {
      score += 6;
    }
    if (preferredLevel != null && preferredLevel == level) {
      score += 5;
    }
    return score.clamp(60, 99);
  }
}

/// Selectable topic model for [InterestsBottomSheet] and profile affinity bars.
class RecInterestTopic {
  const RecInterestTopic({
    required this.id,
    required this.labelAr,
    required this.labelEn,
  });

  final String id;
  final String labelAr;
  final String labelEn;

  String label(bool isAr) => isAr ? labelAr : labelEn;
}

/// Signal bar item rendered in [RecsProfileSummaryCard].
class RecSignalBarData {
  const RecSignalBarData({
    required this.labelAr,
    required this.labelEn,
    required this.strength,
    required this.sourceAr,
    required this.sourceEn,
  });

  final String labelAr;
  final String labelEn;
  final double strength;
  final String sourceAr;
  final String sourceEn;

  String label(bool isAr) => isAr ? labelAr : labelEn;
  String source(bool isAr) => isAr ? sourceAr : sourceEn;
}
