import 'package:flutter/material.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

/// Filter options shown in the segmented filter bar inside [LibraryView].
enum ResourceStatusFilter { all, toExplore, inProgress, done }

extension ResourceStatusFilterX on ResourceStatusFilter {
  String label(S s) => switch (this) {
        ResourceStatusFilter.all => s.libraryFilterAll,
        ResourceStatusFilter.toExplore => s.libraryStatusToExplore,
        ResourceStatusFilter.inProgress => s.libraryStatusInProgress,
        ResourceStatusFilter.done => s.libraryStatusDone,
      };
}

/// Interactive reading/exploration progress status of a [LibraryResourceModel].
enum ResourceStatus { toExplore, inProgress, done }

extension ResourceStatusX on ResourceStatus {
  ResourceStatus get next => switch (this) {
        ResourceStatus.toExplore => ResourceStatus.inProgress,
        ResourceStatus.inProgress => ResourceStatus.done,
        ResourceStatus.done => ResourceStatus.toExplore,
      };

  String label(S s) => switch (this) {
        ResourceStatus.toExplore => s.libraryStatusToExplore,
        ResourceStatus.inProgress => s.libraryStatusInProgress,
        ResourceStatus.done => s.libraryStatusDone,
      };

  NvioChipVariant get chipVariant => switch (this) {
        ResourceStatus.toExplore => NvioChipVariant.neutral,
        ResourceStatus.inProgress => NvioChipVariant.neutral,
        ResourceStatus.done => NvioChipVariant.ok,
      };

  IconData get icon => switch (this) {
        ResourceStatus.toExplore => Icons.explore_outlined,
        ResourceStatus.inProgress => Icons.timelapse_rounded,
        ResourceStatus.done => Icons.check_circle_outline_rounded,
      };
}

/// Content categories supported in the Library sheet and resource cards.
enum ResourceType { book, article, video, course, tool, note }

extension ResourceTypeX on ResourceType {
  String label(S s) => switch (this) {
        ResourceType.book => s.libraryTypeBook,
        ResourceType.article => s.libraryTypeArticle,
        ResourceType.video => s.libraryTypeVideo,
        ResourceType.course => s.libraryTypeCourse,
        ResourceType.tool => s.libraryTypeTool,
        ResourceType.note => s.libraryTypeNote,
      };

  IconData get icon => switch (this) {
        ResourceType.book => Icons.menu_book_outlined,
        ResourceType.article => Icons.article_outlined,
        ResourceType.video => Icons.play_circle_outline_rounded,
        ResourceType.course => Icons.school_outlined,
        ResourceType.tool => Icons.build_outlined,
        ResourceType.note => Icons.sticky_note_2_outlined,
      };
}
