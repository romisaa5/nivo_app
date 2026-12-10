import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

/// Core recommendation categories (`a`, `t`, `e`, plus `growthArea`).
enum RecCategory { personalAction, studyMethod, educationalContent, growthArea }

/// Filter chips at top of [RecommendationsView].
enum RecFilterCategory {
  all,
  personalAction,
  studyMethod,
  educationalContent,
  growthArea,
}

extension RecFilterCategoryX on RecFilterCategory {
  String label(S s) => switch (this) {
        RecFilterCategory.all => s.recsFilterAll,
        RecFilterCategory.personalAction => s.recsFilterPersonalAction,
        RecFilterCategory.studyMethod => s.recsFilterStudyMethod,
        RecFilterCategory.educationalContent => s.recsFilterEducational,
        RecFilterCategory.growthArea => s.recsFilterGrowth,
      };
}

extension RecCategoryX on RecCategory {
  String label(S s) => switch (this) {
        RecCategory.personalAction => s.recsFilterPersonalAction,
        RecCategory.studyMethod => s.recsFilterStudyMethod,
        RecCategory.educationalContent => s.recsFilterEducational,
        RecCategory.growthArea => s.recsFilterGrowth,
      };

  bool get prefersHeartAction =>
      this == RecCategory.educationalContent ||
      this == RecCategory.growthArea;
}

/// Content delivery formats shown in metadata chips.
enum RecFormat { video, article, exercise, guide, course }

extension RecFormatX on RecFormat {
  String label(S s) => switch (this) {
        RecFormat.video => s.recsFormatVideo,
        RecFormat.article => s.recsFormatArticle,
        RecFormat.exercise => s.recsFormatExercise,
        RecFormat.guide => s.recsFormatGuide,
        RecFormat.course => s.recsFormatCourse,
      };
}

/// Difficulty levels selectable optionally in [InterestsBottomSheet].
enum RecLevel { beginner, intermediate, advanced }

extension RecLevelX on RecLevel {
  String label(S s) => switch (this) {
        RecLevel.beginner => s.recsLevelBeginner,
        RecLevel.intermediate => s.recsLevelIntermediate,
        RecLevel.advanced => s.recsLevelAdvanced,
      };
}

/// User interactions recorded on a recommendation item.
enum RecInteractionType { liked, done, saved, skipped }

extension RecInteractionTypeX on RecInteractionType {
  String label(S s) => switch (this) {
        RecInteractionType.liked => s.recsActionLike,
        RecInteractionType.done => s.recsActionDone,
        RecInteractionType.saved => s.recsActionSave,
        RecInteractionType.skipped => s.recsActionSkip,
      };

  NvioChipVariant get chipVariant => switch (this) {
        RecInteractionType.liked => NvioChipVariant.experimental,
        RecInteractionType.done => NvioChipVariant.ok,
        RecInteractionType.saved => NvioChipVariant.warning,
        RecInteractionType.skipped => NvioChipVariant.neutral,
      };
}
