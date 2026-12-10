import 'package:flutter/material.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_message.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_mode.dart';
import 'package:nivo/features/nevo_chat/data/models/nlu_proposal_model.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';

/// Rule-based NLU parser and response generator for Nevo Companion Chat.
class MockNevoChatData {
  const MockNevoChatData._();

  static NevoChatMessage buildReply({
    required String input,
    required NevoChatMode mode,
    required bool isArabic,
    List<PlannerItemModel> todayTasks = const [],
    List<String> currentPriorityTitles = const [],
  }) {
    final normalized = input.toLowerCase();
    final msgId = 'nevo_${DateTime.now().microsecondsSinceEpoch}';
    final pendingToday = todayTasks.where((t) => !t.isDone).toList();

    // 1. Organize day proposal
    if (_containsAny(normalized, ['ارتب', 'رتب', 'ترتيب', 'organize', 'sort'])) {
      final sortedPreview = List<PlannerItemModel>.from(pendingToday)
        ..sort((a, b) {
          if (a.isImportant != b.isImportant) return a.isImportant ? -1 : 1;
          return 0;
        });
      final orderedLabels = sortedPreview.isNotEmpty
          ? sortedPreview
              .map(
                (t) => isArabic
                    ? '${t.title} (${t.isImportant ? "مهم • " : ""}${t.durationMinutes} د)'
                    : '${t.title} (${t.isImportant ? "Important • " : ""}${t.durationMinutes}m)',
              )
              .toList()
          : (isArabic
              ? const ['لا توجد مهام نشطة اليوم حاليًا — أضف نشاطًا للبدء']
              : const ['No active tasks scheduled today yet — add one to begin']);

      return NevoChatMessage(
        id: msgId,
        sender: NevoMessageSender.nevo,
        text: isArabic
            ? 'جمعتلك مهام النهارده ورتبتها حسب الأهمية والأولوية والوقت:'
            : 'I grouped today\'s tasks and sorted them by importance, priority, and time:',
        proposal: NluProposalModel(
          id: 'prop_$msgId',
          type: NluProposalType.org,
          orderedTasks: orderedLabels,
        ),
      );
    }

    // 2. Lighten plan proposal
    if (_containsAny(normalized, ['خفف', 'تخفيف', 'زحمة', 'lighten', 'reduce'])) {
      final nonImportant = pendingToday.where((t) => !t.isImportant).toList();
      final postponeLabels = nonImportant.isNotEmpty
          ? nonImportant
              .map(
                (t) => isArabic
                    ? '${t.title} (${t.durationMinutes} د)'
                    : '${t.title} (${t.durationMinutes}m)',
              )
              .toList()
          : (isArabic
              ? const ['لا توجد مهام غير أساسية لتخفيفها الآن']
              : const ['No non-priority tasks to postpone right now']);
      final totalMinutes =
          pendingToday.fold<int>(0, (s, t) => s + t.durationMinutes);

      return NevoChatMessage(
        id: msgId,
        sender: NevoMessageSender.nevo,
        text: isArabic
            ? 'مفيش داعي تضغط نفسك النهارده. اقترحت أأجل المهام غير الأساسية لبكره:'
            : 'No need to overload today. Here are non-priority tasks I can trim:',
        proposal: NluProposalModel(
          id: 'prop_$msgId',
          type: NluProposalType.light,
          postponeTasks: postponeLabels,
          warningText: totalMinutes > 240
              ? (isArabic
                  ? 'إجمالي خطتك الحالية معدي 4 ساعات — التخفيف هيحافظ على تركيزك.'
                  : 'Today\'s plan exceeds 4 hours — lightening keeps focus sustainable.')
              : null,
        ),
      );
    }

    // 3. Reschedule / Move proposal
    if (_containsAny(normalized, ['عدّل', 'عدل', 'انقل', 'أجل', 'reschedule', 'move'])) {
      final targetTitle = pendingToday.isNotEmpty
          ? pendingToday.first.title
          : (isArabic ? 'نشاط المخطط' : 'Planner activity');
      return NevoChatMessage(
        id: msgId,
        sender: NevoMessageSender.nevo,
        text: isArabic
            ? 'تمام، جهّزت تعديل الميعاد ده — حدّد اليوم واضغط نفّذ لو مناسب:'
            : 'Got it, I drafted this reschedule — confirm the day and tap Execute:',
        proposal: NluProposalModel(
          id: 'prop_$msgId',
          type: NluProposalType.move,
          targetActivity: targetTitle,
          dateLabel: '',
          startTime: const TimeOfDay(hour: 18, minute: 0),
          endTime: const TimeOfDay(hour: 19, minute: 0),
          needsDateResolution: true,
        ),
      );
    }

    // 4. Delete / Mark important proposals
    if (_containsAny(normalized, ['امسح', 'احذف', 'شيل', 'delete', 'remove'])) {
      final options = pendingToday.take(3).map((t) => t.title).toList();
      return NevoChatMessage(
        id: msgId,
        sender: NevoMessageSender.nevo,
        text: options.isEmpty
            ? (isArabic
                ? 'خطتك اليوم فاضية حاليًا ومفيش أنشطة للحذف.'
                : 'Your plan for today has no tasks to remove right now.')
            : (isArabic
                ? 'عايز تحذف أنهي نشاط بالظبط؟ اختره وبعدها أكّد الحذف:'
                : 'Which activity should I remove? Pick it below and confirm:'),
        proposal: options.isEmpty
            ? null
            : NluProposalModel(
                id: 'prop_$msgId',
                type: NluProposalType.del,
                ambiguousTaskOptions: options,
              ),
      );
    }

    if (_containsAny(normalized, ['أولوية', 'اولوية', 'مجال', 'priority', 'priorities'])) {
      final hasTwo = currentPriorityTitles.length >= 2;
      return NevoChatMessage(
        id: msgId,
        sender: NevoMessageSender.nevo,
        text: hasTwo
            ? (isArabic
                ? 'عندك أولويتين فعالين حاليًا. اختار أنهي واحدة تتبدل:'
                : 'You already have 2 active priorities. Choose which one to replace:')
            : (isArabic
                ? 'أضف المجال ده لقائمة أولوياتك الحالية:'
                : 'Add this area to your active priorities:'),
        proposal: NluProposalModel(
          id: 'prop_$msgId',
          type: NluProposalType.parea,
          areaName: isArabic ? 'الصحة والرياضة' : 'Physical Health',
          currentPriorities: currentPriorityTitles,
          priorityReplaceOptions: hasTwo ? currentPriorityTitles : const [],
        ),
      );
    }

    // 5. Add activity proposal (e.g. "عايز أذاكر يوم الجمعة من الساعة 5 لـ 7")
    if (_containsAny(normalized, ['ذاكر', 'أذاكر', 'اذاكر', 'ضيف', 'أضف', 'study', 'friday', 'add'])) {
      final hasAmbiguousHour =
          _containsAny(normalized, ['5', '٥']) &&
          !_containsAny(normalized, ['مساء', 'صباح', 'pm', 'am']);

      return NevoChatMessage(
        id: msgId,
        sender: NevoMessageSender.nevo,
        text: isArabic
            ? 'فهمت قصدك! جهّزتلك النشاط ده للمراجعة قبل ما أضيفه للمخطط:'
            : 'Got it! I prepared this activity for your review before adding it:',
        proposal: NluProposalModel(
          id: 'prop_$msgId',
          type: NluProposalType.add,
          activityTitle: isArabic ? 'جلسة مذاكرة — الجمعة' : 'Friday Study Session',
          dateLabel: isArabic ? 'الجمعة' : 'Friday',
          selectedDate: _nextFriday(),
          startTime: const TimeOfDay(hour: 17, minute: 0),
          endTime: const TimeOfDay(hour: 19, minute: 0),
          durationMinutes: 120,
          isImportant: true,
          needsAmPmResolution: hasAmbiguousHour,
          assumptionsNote: isArabic
              ? 'افترضت إن المدة ساعتين حسب الميعاد المذكور — عدّلها لو غلط.'
              : 'Assumed a 2-hour block from the time range — edit if needed.',
          warningText: isArabic
              ? 'خلي بالك: فيه جلسة مراجعة قريبة من الميعاد ده في نفس اليوم.'
              : 'Heads up: there is another review block close to this time.',
        ),
      );
    }

    // 6. Resources / Atomic Habits
    if (mode == NevoChatMode.resources ||
        _containsAny(normalized, ['atomic', 'كتاب', 'مصدر', 'مصادر', 'book', 'resource'])) {
      return NevoChatMessage(
        id: msgId,
        sender: NevoMessageSender.nevo,
        text: isArabic
            ? 'كتاب Atomic Habits بيقول إن العادات الصغيرة (تحسّن 1% يوميًا) بتتراكم لنتايج ضخمة. ابدأ بعادة واضحة جدًا مدتها دقيقتين بس، وحط خطوة التحضير قدّامك.'
            : 'Atomic Habits highlights how 1% daily micro-habits compound over time. Make the cue obvious and shrink the start down to a 2-minute version.',
        primaryActions: const [
          NevoMessageActionType.saveLibrary,
          NevoMessageActionType.addToPlan,
        ],
        modeSwitchOptions: const [
          NevoChatMode.guide,
          NevoChatMode.organize,
        ],
      );
    }

    // 7. Listen / Reflect / Talk & Vent
    if (mode == NevoChatMode.listen ||
        _containsAny(normalized, ['أفضفض', 'افضفض', 'vent', 'listen'])) {
      return NevoChatMessage(
        id: msgId,
        sender: NevoMessageSender.nevo,
        text: isArabic
            ? 'أنا سامعك كويس ومش مستعجلين خالص. احكيلي إيه أكتر حاجة تقيلة على بالك دلوقتي، ومن غير أي حلول غير لما تطلب.'
            : 'I\'m listening with zero rush. Tell me what feels heaviest right now — no advice unless you ask for it.',
        modeSwitchOptions: const [
          NevoChatMode.reflect,
          NevoChatMode.guide,
        ],
      );
    }

    if (_containsAny(normalized, ['تايه', 'مشتت', 'تعبان', 'lost', 'overwhelmed', 'stuck'])) {
      return NevoChatMessage(
        id: msgId,
        sender: NevoMessageSender.nevo,
        text: isArabic
            ? 'إحساس التوهان بيحصل لما كل حاجة تبقى مفتوحة في دماغك مرة واحدة. خلّينا نختار حاجة واحدة بس صغيرة تكسر بيها الزحمة النهارده.'
            : 'Feeling lost usually happens when everything demands attention at once. Let\'s isolate just one small priority to break the fog today.',
        primaryActions: const [
          NevoMessageActionType.addToPlan,
          NevoMessageActionType.choosePriorities,
        ],
        modeSwitchOptions: const [
          NevoChatMode.listen,
          NevoChatMode.reflect,
          NevoChatMode.organize,
        ],
      );
    }

    // 8. Default empathetic response based on active mode
    return NevoChatMessage(
      id: msgId,
      sender: NevoMessageSender.nevo,
      text: isArabic
          ? 'سمعتك. تحب نكمّل كلام في الموضوع ده، ولا أحولهولك لخطوة عملية بسيطة في المخطط؟'
          : 'I hear you. Would you like to explore this further, or turn it into one small step in your Planner?',
      primaryActions: const [NevoMessageActionType.addToPlan],
      modeSwitchOptions: const [
        NevoChatMode.listen,
        NevoChatMode.reflect,
        NevoChatMode.guide,
        NevoChatMode.organize,
        NevoChatMode.resources,
      ],
    );
  }

  static DateTime _nextFriday() {
    final now = DateTime.now();
    final daysUntilFriday = (DateTime.friday - now.weekday + 7) % 7;
    return now.add(Duration(days: daysUntilFriday == 0 ? 7 : daysUntilFriday));
  }

  static bool _containsAny(String source, List<String> keywords) {
    return keywords.any(source.contains);
  }
}
