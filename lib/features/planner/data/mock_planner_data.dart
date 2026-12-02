import 'package:flutter/material.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/planner/data/models/planner_deadline_model.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';

/// Locale-aware mock tasks and deadlines seeding the Planner ("المخطط") tab.
class MockPlannerData {
  const MockPlannerData._();

  static List<PlannerItemModel> initialTasks(bool isArabic) {
    final now = DateTime.now();
    final today = PlannerItemModel.dateOnly(now);

    if (isArabic) {
      return [
        PlannerItemModel(
          id: 'plan_1',
          title: 'مراجعة ملخص شبكات الحاسب',
          durationMinutes: 45,
          scheduledDate: today,
          areaId: LifeAreaId.learn,
          isImportant: true,
          startTime: const TimeOfDay(hour: 17, minute: 0),
          endTime: const TimeOfDay(hour: 17, minute: 45),
        ),
        PlannerItemModel(
          id: 'plan_2',
          title: 'بريك تنفّس وفصل ذهن دقيقتين',
          durationMinutes: 15,
          scheduledDate: today,
          areaId: LifeAreaId.well,
        ),
        PlannerItemModel(
          id: 'plan_3',
          title: 'تسليم تاسك خوارزميات',
          durationMinutes: 30,
          scheduledDate: today,
          isOverdue: true,
          dueLabel: 'النهارده',
        ),
        PlannerItemModel(
          id: 'plan_4',
          title: 'حل مسائل على الـ Trees',
          durationMinutes: 45,
          scheduledDate: today.add(const Duration(days: 1)),
          areaId: LifeAreaId.learn,
          isImportant: true,
          startTime: const TimeOfDay(hour: 18, minute: 0),
          endTime: const TimeOfDay(hour: 18, minute: 45),
        ),
        PlannerItemModel(
          id: 'plan_5',
          title: 'تمشية خفيفة بره الشاشة',
          durationMinutes: 30,
          scheduledDate: today.add(const Duration(days: 3)),
          areaId: LifeAreaId.fit,
          startTime: const TimeOfDay(hour: 10, minute: 30),
          endTime: const TimeOfDay(hour: 11, minute: 0),
        ),
      ];
    }

    return [
      PlannerItemModel(
        id: 'plan_1',
        title: 'Review Computer Networks summary',
        durationMinutes: 45,
        scheduledDate: today,
        areaId: LifeAreaId.learn,
        isImportant: true,
        startTime: const TimeOfDay(hour: 17, minute: 0),
        endTime: const TimeOfDay(hour: 17, minute: 45),
      ),
      PlannerItemModel(
        id: 'plan_2',
        title: 'Mindful reset & slow breathing break',
        durationMinutes: 15,
        scheduledDate: today,
        areaId: LifeAreaId.well,
      ),
      PlannerItemModel(
        id: 'plan_3',
        title: 'Algorithms worksheet submission',
        durationMinutes: 30,
        scheduledDate: today,
        isOverdue: true,
        dueLabel: 'Today',
      ),
      PlannerItemModel(
        id: 'plan_4',
        title: 'Solve Tree traversal problems',
        durationMinutes: 45,
        scheduledDate: today.add(const Duration(days: 1)),
        areaId: LifeAreaId.learn,
        isImportant: true,
        startTime: const TimeOfDay(hour: 18, minute: 0),
        endTime: const TimeOfDay(hour: 18, minute: 45),
      ),
      PlannerItemModel(
        id: 'plan_5',
        title: 'Light walk away from screens',
        durationMinutes: 30,
        scheduledDate: today.add(const Duration(days: 3)),
        areaId: LifeAreaId.fit,
        startTime: const TimeOfDay(hour: 10, minute: 30),
        endTime: const TimeOfDay(hour: 11, minute: 0),
      ),
    ];
  }

  static List<PlannerDeadlineModel> initialDeadlines(bool isArabic) {
    final now = DateTime.now();
    final today = PlannerItemModel.dateOnly(now);

    if (isArabic) {
      return [
        PlannerDeadlineModel(
          id: 'dl_1',
          title: 'تسليم مشروع هندسة البرمجيات',
          dueDate: today.add(const Duration(days: 1)),
        ),
        PlannerDeadlineModel(
          id: 'dl_2',
          title: 'كويز شبكات الحاسب',
          dueDate: today.add(const Duration(days: 5)),
        ),
        PlannerDeadlineModel(
          id: 'dl_3',
          title: 'اختبار الخوارزميات النصفي',
          dueDate: today.add(const Duration(days: 11)),
        ),
      ];
    }

    return [
      PlannerDeadlineModel(
        id: 'dl_1',
        title: 'Software Engineering Project Submission',
        dueDate: today.add(const Duration(days: 1)),
      ),
      PlannerDeadlineModel(
        id: 'dl_2',
        title: 'Computer Networks Quiz',
        dueDate: today.add(const Duration(days: 5)),
      ),
      PlannerDeadlineModel(
        id: 'dl_3',
        title: 'Algorithms Midterm Exam',
        dueDate: today.add(const Duration(days: 11)),
      ),
    ];
  }
}
