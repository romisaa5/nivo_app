import 'package:nivo/features/growth/data/models/growth_recommendation_model.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/data/models/mood_day_entry.dart';
import 'package:nivo/features/growth/data/models/reflection_note_model.dart';

/// Realistic mock data seeding the Growth ("رحلتي") feature.
class MockGrowthData {
  const MockGrowthData._();

  static Set<LifeAreaId> get defaultActiveAreas => const {
        LifeAreaId.learn,
        LifeAreaId.well,
        LifeAreaId.hab,
        LifeAreaId.fit,
      };

  static List<LifeAreaId> get defaultPriorities => const [
        LifeAreaId.learn,
        LifeAreaId.well,
      ];

  static Map<LifeAreaId, List<DateTime>> initialCompletions() {
    final now = DateTime.now();
    return {
      LifeAreaId.learn: [
        now.subtract(const Duration(days: 5)),
        now.subtract(const Duration(days: 3)),
        now.subtract(const Duration(days: 1)),
      ],
      LifeAreaId.well: [
        now.subtract(const Duration(days: 4)),
        now.subtract(const Duration(days: 2)),
      ],
      LifeAreaId.hab: [
        now.subtract(const Duration(days: 2)),
      ],
      LifeAreaId.fit: [
        now.subtract(const Duration(days: 1)),
      ],
    };
  }

  static List<MoodDayEntry> initialMoodHistory() {
    final now = DateTime.now();
    return [
      MoodDayEntry(
        date: now.subtract(const Duration(days: 6)),
        mood: 3,
        energy: 3,
        stress: 3,
        mentalLoad: 3,
      ),
      MoodDayEntry(
        date: now.subtract(const Duration(days: 5)),
        mood: 2,
        energy: 2,
        stress: 4,
        mentalLoad: 4,
      ),
      MoodDayEntry(
        date: now.subtract(const Duration(days: 4)),
        mood: 4,
        energy: 4,
        stress: 2,
        mentalLoad: 2,
      ),
      MoodDayEntry(
        date: now.subtract(const Duration(days: 3)),
        mood: null,
      ),
      MoodDayEntry(
        date: now.subtract(const Duration(days: 2)),
        mood: 2,
        energy: 2,
        stress: 4,
        mentalLoad: 5,
      ),
      MoodDayEntry(
        date: now.subtract(const Duration(days: 1)),
        mood: 4,
        energy: 4,
        stress: 2,
        mentalLoad: 2,
      ),
      MoodDayEntry(
        date: now,
        mood: 5,
        energy: 4,
        stress: 1,
        mentalLoad: 2,
      ),
    ];
  }

  static List<ReflectionNoteModel> initialReflections(bool isArabic) {
    final now = DateTime.now();
    if (isArabic) {
      return [
        ReflectionNoteModel(
          id: 'ref_1',
          text:
              'لما ببدأ بـ ١٠ دقايق من غير ما أفتح التليفون، التوتر بيهدى لوحده.',
          createdAt: now.subtract(const Duration(days: 1)),
        ),
        ReflectionNoteModel(
          id: 'ref_2',
          text:
              'مش لازم أخلص كل المهام في يوم واحد؛ الأهم أخرج منه بتركيز صافي.',
          createdAt: now.subtract(const Duration(days: 3)),
        ),
      ];
    }
    return [
      ReflectionNoteModel(
        id: 'ref_1',
        text:
            'Starting with 10 calm minutes away from my phone drops my stress quickly.',
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      ReflectionNoteModel(
        id: 'ref_2',
        text:
            'Finishing everything at once isn’t the goal — steady focus feels much lighter.',
        createdAt: now.subtract(const Duration(days: 3)),
      ),
    ];
  }

  static List<GrowthRecommendationModel> get catalog => const [
        GrowthRecommendationModel(
          id: 'grec_learn_1',
          areaId: LifeAreaId.learn,
          kind: GrowthRecKind.technique,
          titleAr: 'الاستذكار النشط بملخص ٣ سطور',
          titleEn: '3-Line Active Recall Summary',
          whyAr: 'تسميع الفكرة بكلماتك بيثبّت الفهم أكتر من القراءة المتكررة.',
          whyEn: 'Recalling ideas in your own words locks them in deeper.',
          benefitAr: 'مراجعة أسرع ووضوح أعلى',
          benefitEn: 'Faster review & stronger retention',
          howAr: 'اقفل الملخص واكتب ٣ سطور من دماغك بعد الجلسة.',
          howEn: 'Close your notes and write 3 quick lines from memory.',
          durationMinutes: 5,
          tags: ['تركيز', 'مذاكرة'],
        ),
        GrowthRecommendationModel(
          id: 'grec_well_1',
          areaId: LifeAreaId.well,
          kind: GrowthRecKind.habit,
          titleAr: 'فصل ذهني دقيقتين بين الجلسات',
          titleEn: '2-Minute Mental Reset Between Sessions',
          whyAr: 'الانتقال المباشر من مهمة لمهمة بيزوّد الحِمل الذهني.',
          whyEn: 'Switching immediately stacks mental fatigue across tasks.',
          benefitAr: 'توتر أقل وصفاء أهدى',
          benefitEn: 'Lower stress and clearer headspace',
          howAr: 'قوم اتمدد أو بص من الشباك دقيقتين قبل ما تمسك الموبايل.',
          howEn: 'Stand, stretch, or look outside before checking your phone.',
          durationMinutes: 2,
          tags: ['هدوء', 'صحة_نفسية'],
        ),
        GrowthRecommendationModel(
          id: 'grec_hab_1',
          areaId: LifeAreaId.hab,
          kind: GrowthRecKind.book,
          titleAr: 'العادات الذرية — فصل قاعدة الدقيقتين',
          titleEn: 'Atomic Habits — The 2-Minute Rule',
          whyAr: 'البداية الصغيرة بتكسر التسويف من غير ما تستنزف طاقتك.',
          whyEn: 'Tiny starts beat procrastination without draining willpower.',
          benefitAr: 'استمرارية يومية بهدوء',
          benefitEn: 'Calm daily consistency',
          howAr: 'اختار نسخة دقيقتين لأي عادة تقيلة النهارده.',
          howEn: 'Scale down one heavy habit into a 2-minute entry today.',
          durationMinutes: 8,
          tags: ['عادات'],
        ),
        GrowthRecommendationModel(
          id: 'grec_fit_1',
          areaId: LifeAreaId.fit,
          kind: GrowthRecKind.habit,
          titleAr: 'مشي خفيف ١٠ دقايق بعد المذاكرة',
          titleEn: '10-Minute Light Walk After Studying',
          whyAr: 'الحركة الخفيفة بتفك شد الجسم وتجدد الانتباه.',
          whyEn: 'Gentle movement relieves tension and refreshes focus.',
          benefitAr: 'طاقة أنضف ونوم أريح',
          benefitEn: 'Cleaner energy and better rest',
          howAr: 'امشي جوا البيت أو حوالين الشارع من غير سماعات.',
          howEn: 'Take a short walk indoors or outside without notifications.',
          durationMinutes: 10,
          tags: ['حركة', 'طاقة'],
        ),
        GrowthRecommendationModel(
          id: 'grec_mind_1',
          areaId: LifeAreaId.mind,
          kind: GrowthRecKind.article,
          titleAr: 'مراقبة التشتت من غير لوم النفس',
          titleEn: 'Noticing Distraction Without Self-Blame',
          whyAr: 'ملاحظة اللحظة اللي سرحت فيها بتدرّب وعيك مش بتحكم عليك.',
          whyEn: 'Spotting mind-wandering trains awareness without judgment.',
          benefitAr: 'رجوع أسرع للمهمة',
          benefitEn: 'Faster gentle return to work',
          howAr: 'لما تسرح، اكتب السبب في سطر وارجع.',
          howEn: 'When distracted, jot a 3-word note and gently resume.',
          durationMinutes: 4,
          tags: ['وعي'],
        ),
        GrowthRecommendationModel(
          id: 'grec_rel_1',
          areaId: LifeAreaId.rel,
          kind: GrowthRecKind.habit,
          titleAr: 'رسالة اطمئنان لصاحب أو قريب',
          titleEn: 'Quick Check-In Message to Someone',
          whyAr: 'التواصل البسيط بيقلل إحساس العزلة أيام الضغط.',
          whyEn: 'Light genuine connection eases isolation during busy weeks.',
          benefitAr: 'دعم نفسي دافئ',
          benefitEn: 'Warm emotional support',
          howAr: 'ابعت رسالة قصيرة تسأل فيها عن يوم حد قريب.',
          howEn: 'Send a brief message asking how a friend’s day is going.',
          durationMinutes: 2,
          tags: ['علاقات'],
        ),
        GrowthRecommendationModel(
          id: 'grec_spi_1',
          areaId: LifeAreaId.spi,
          kind: GrowthRecKind.technique,
          titleAr: 'لحظة امتنان قبل النوم',
          titleEn: 'Quiet Gratitude Before Sleep',
          whyAr: 'تقدير حاجة بسيطة عدّت بيهدّي الدماغ آخر اليوم.',
          whyEn: 'Noticing one good moment settles your mind at night.',
          benefitAr: 'سكينة وهدوء داخلي',
          benefitEn: 'Inner calm & gentler wind-down',
          howAr: 'افتكر حاجة واحدة ممتن لها النهارده.',
          howEn: 'Reflect silently on one moment you appreciated today.',
          durationMinutes: 3,
          tags: ['سكينة'],
        ),
      ];
}
