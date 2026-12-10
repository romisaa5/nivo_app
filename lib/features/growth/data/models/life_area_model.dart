import 'package:flutter/material.dart';
import 'package:nivo/generated/l10n.dart';

/// Identifiers for NVIO's 7 personal life areas.
enum LifeAreaId { well, mind, hab, learn, rel, fit, spi }

/// Metadata helpers mapping each [LifeAreaId] to localized calm copy, icon,
/// and micro-step suggestion.
extension LifeAreaMetadataX on LifeAreaId {
  bool get isOptional => this == LifeAreaId.spi;

  IconData get icon => switch (this) {
        LifeAreaId.well => Icons.favorite_border_rounded,
        LifeAreaId.mind => Icons.psychology_outlined,
        LifeAreaId.hab => Icons.track_changes_rounded,
        LifeAreaId.learn => Icons.menu_book_outlined,
        LifeAreaId.rel => Icons.people_outline_rounded,
        LifeAreaId.fit => Icons.directions_walk_rounded,
        LifeAreaId.spi => Icons.auto_awesome_outlined,
      };

  int get microStepMinutes => switch (this) {
        LifeAreaId.well => 3,
        LifeAreaId.mind => 5,
        LifeAreaId.hab => 2,
        LifeAreaId.learn => 10,
        LifeAreaId.rel => 2,
        LifeAreaId.fit => 10,
        LifeAreaId.spi => 3,
      };

  String title(S s) => switch (this) {
        LifeAreaId.well => s.areaWellTitle,
        LifeAreaId.mind => s.areaMindTitle,
        LifeAreaId.hab => s.areaHabTitle,
        LifeAreaId.learn => s.areaLearnTitle,
        LifeAreaId.rel => s.areaRelTitle,
        LifeAreaId.fit => s.areaFitTitle,
        LifeAreaId.spi => s.areaSpiTitle,
      };

  String description(S s) => switch (this) {
        LifeAreaId.well => s.areaWellDesc,
        LifeAreaId.mind => s.areaMindDesc,
        LifeAreaId.hab => s.areaHabDesc,
        LifeAreaId.learn => s.areaLearnDesc,
        LifeAreaId.rel => s.areaRelDesc,
        LifeAreaId.fit => s.areaFitDesc,
        LifeAreaId.spi => s.areaSpiDesc,
      };

  String microStep(S s) => switch (this) {
        LifeAreaId.well => s.areaWellMicroStep,
        LifeAreaId.mind => s.areaMindMicroStep,
        LifeAreaId.hab => s.areaHabMicroStep,
        LifeAreaId.learn => s.areaLearnMicroStep,
        LifeAreaId.rel => s.areaRelMicroStep,
        LifeAreaId.fit => s.areaFitMicroStep,
        LifeAreaId.spi => s.areaSpiMicroStep,
      };
}
