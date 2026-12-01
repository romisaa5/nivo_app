import 'package:nivo/core/widgets/nvio_chip.dart';

/// Mock completed or sample study session entry for [RecentSessionsCard].
class StudySessionModel {
  const StudySessionModel({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.actualDurationLabel,
    required this.outcomeLabel,
    required this.outcomeVariant,
    required this.focusScore,
    this.isMock = true,
  });

  final String id;
  final String title;
  final String dateLabel;
  final String actualDurationLabel;
  final String outcomeLabel;
  final NvioChipVariant outcomeVariant;
  final int focusScore;
  final bool isMock;
}
