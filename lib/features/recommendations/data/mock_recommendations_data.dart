import 'package:flutter/material.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/data/models/rich_recommendation_model.dart';

/// Rich mock catalog and user profile affinity signals for Recommendations.
class MockRecommendationsData {
  const MockRecommendationsData._();

  static const Set<String> defaultInterests = {'math', 'stats', 'os'};

  static const List<RecInterestTopic> allTopics = [
    RecInterestTopic(id: 'math', labelAr: 'الرياضة', labelEn: 'Mathematics'),
    RecInterestTopic(id: 'stats', labelAr: 'الإحصاء', labelEn: 'Statistics'),
    RecInterestTopic(id: 'os', labelAr: 'نظم التشغيل', labelEn: 'Operating Systems'),
    RecInterestTopic(id: 'chem', labelAr: 'الكيمياء', labelEn: 'Chemistry'),
    RecInterestTopic(id: 'prog', labelAr: 'البرمجة', labelEn: 'Programming'),
    RecInterestTopic(id: 'writing', labelAr: 'اللغة والكتابة', labelEn: 'Writing'),
  ];

  static const List<RecSignalBarData> currentNeeds = [
    RecSignalBarData(
      labelAr: 'الموبايل بيشتتك',
      labelEn: 'Phone distractions',
      strength: 0.84,
      sourceAr: 'تحليلاتي',
      sourceEn: 'Analytics',
    ),
    RecSignalBarData(
      labelAr: 'توتر بداية الجلسة',
      labelEn: 'Pre-session stress',
      strength: 0.62,
      sourceAr: 'تقدير اليوم',
      sourceEn: 'Check-in',
    ),
  ];

  static const List<RichRecommendationModel> catalog = [
    RichRecommendationModel(
      id: 'rec_a_phone',
      category: RecCategory.personalAction,
      format: RecFormat.exercise,
      level: RecLevel.beginner,
      titleAr: 'ابعد الموبايل بره الأوضة ٣٠ دقيقة',
      titleEn: 'Place Phone Outside Room for 30m',
      descriptionAr:
          'خطوة سريعة بتقلل مرات القطع لأكثر من النص وتديك دخول أهدى في التركيز.',
      descriptionEn:
          'Cuts mid-session interruptions by more than half with zero extra effort.',
      durationMinutes: 30,
      baseMatchPercent: 93,
      topicIds: [],
      icon: Icons.phone_android_rounded,
      evidence: [
        RecEvidenceItem(
          textAr: 'المشتتات نزلت من 3.4 إلى 1.1 لما الموبايل كان بعيد',
          textEn: 'Distractions dropped from 3.4 to 1.1 when phone stayed away',
          sourceAr: 'تحليلاتي',
          sourceEn: 'Analytics',
        ),
        RecEvidenceItem(
          textAr: 'ارتباط قوي بين التشتت ونقص التركيز (r = -0.71)',
          textEn: 'Strong negative link between distractions and focus (r = -0.71)',
          sourceAr: 'جلساتك',
          sourceEn: 'Sessions',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_t_10min',
      category: RecCategory.studyMethod,
      format: RecFormat.guide,
      level: RecLevel.beginner,
      titleAr: 'ابدأ بقاعدة الـ ١٠ دقايق على أصغر جزء',
      titleEn: 'Start With the 10-Minute Micro-Sprint',
      descriptionAr:
          'لما طاقتك قليلة أو متردد تبدأ، التزم بـ ١٠ دقايق بس من غير شرط تكمل ساعة.',
      descriptionEn:
          'Lower starting resistance on low-energy days by committing to just 10 minutes.',
      durationMinutes: 10,
      baseMatchPercent: 90,
      topicIds: [],
      icon: Icons.timer_outlined,
      evidence: [
        RecEvidenceItem(
          textAr: 'التزامك في الجلسات القصيرة يوصل لـ 98%',
          textEn: 'Your short-block completion adherence reaches 98%',
          sourceAr: 'تحليلاتي',
          sourceEn: 'Analytics',
        ),
        RecEvidenceItem(
          textAr: 'بيقلل توتر البداية الملحوظ في تقدير اليوم',
          textEn: 'Helps calm pre-study friction captured in today’s check-in',
          sourceAr: 'تقدير اليوم',
          sourceEn: 'Check-in',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_e_os',
      category: RecCategory.educationalContent,
      format: RecFormat.video,
      level: RecLevel.intermediate,
      titleAr: 'شرح بصري: جدولة المعالج (CPU Scheduling)',
      titleEn: 'Visual Guide: CPU Scheduling Algorithms',
      descriptionAr:
          'مقارنة واضحة بالرسوم بين Round Robin و SJF بأمثلة محلولة في ١٨ دقيقة.',
      descriptionEn:
          'Clear visual breakdown comparing Round Robin vs SJF with worked timelines.',
      durationMinutes: 18,
      baseMatchPercent: 89,
      topicIds: ['os', 'prog'],
      icon: Icons.memory_rounded,
      evidence: [
        RecEvidenceItem(
          textAr: 'مناسب لاهتمامك بموضوع نظم التشغيل',
          textEn: 'Matches your interest in Operating Systems',
          sourceAr: 'اهتماماتك',
          sourceEn: 'Interests',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_e_stats',
      category: RecCategory.educationalContent,
      format: RecFormat.article,
      level: RecLevel.beginner,
      titleAr: 'فهم التوزيع الطبيعي والانحراف المعياري ببساطة',
      titleEn: 'Intuitive Guide to Normal Distribution & SD',
      descriptionAr:
          'مقال بصري خفيف يشرح معنى التشتت والـ Z-score من غير حشو نظري.',
      descriptionEn:
          'Visual walkthrough of variance and Z-scores without heavy formal notation.',
      durationMinutes: 12,
      baseMatchPercent: 88,
      topicIds: ['stats', 'math'],
      icon: Icons.bar_chart_rounded,
      evidence: [
        RecEvidenceItem(
          textAr: 'متوافق مع اختيارك لموضوع الإحصاء والرياضة',
          textEn: 'Matched to your Statistics & Mathematics topics',
          sourceAr: 'اهتماماتك',
          sourceEn: 'Interests',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_g_recall',
      category: RecCategory.growthArea,
      format: RecFormat.exercise,
      level: RecLevel.beginner,
      areaId: LifeAreaId.learn,
      titleAr: 'ملخص ٣ سطور بعد قفل الملزمة',
      titleEn: 'Closed-Book 3-Line Recap',
      descriptionAr:
          'تدريب بسيط في مجال التعلّم والمعرفة يختبر فهمك الفعلي في ٥ دقايق.',
      descriptionEn:
          'Gentle Learning & Knowledge step to verify real understanding in 5 minutes.',
      durationMinutes: 5,
      baseMatchPercent: 87,
      topicIds: [],
      icon: Icons.menu_book_outlined,
      evidence: [
        RecEvidenceItem(
          textAr: 'أولوية نشطة عندك في رحلتي',
          textEn: 'Matches your active priority inside My Growth',
          sourceAr: 'رحلتي',
          sourceEn: 'My Growth',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_a_breath',
      category: RecCategory.personalAction,
      format: RecFormat.exercise,
      level: RecLevel.beginner,
      areaId: LifeAreaId.well,
      titleAr: 'فصل ذهني دقيقتين وتنفّس ٤-٧-٨',
      titleEn: '2-Min 4-7-8 Breathing Reset',
      descriptionAr:
          'يهدّي الجهاز العصبي قبل ما تبدأ جلسة تقيلة ويقلل شرود الذهن.',
      descriptionEn:
          'Settles mental static before starting a dense block.',
      durationMinutes: 2,
      baseMatchPercent: 86,
      topicIds: [],
      icon: Icons.air_rounded,
      evidence: [
        RecEvidenceItem(
          textAr: 'أعلى فاعلية لما التوتر يبقى ٤ أو أكتر',
          textEn: 'Most helpful whenever pre-session stress feels elevated',
          sourceAr: 'تقدير اليوم',
          sourceEn: 'Check-in',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_t_feynman',
      category: RecCategory.studyMethod,
      format: RecFormat.guide,
      level: RecLevel.intermediate,
      titleAr: 'طريقة فاينمان لتبسيط المفاهيم المعقّدة',
      titleEn: 'Feynman Method for Dense Concepts',
      descriptionAr:
          'اشرح الفكرة كأنك بتحكيها لحد مش متخصص عشان تكتشف الفجوات بسرعة.',
      descriptionEn:
          'Explain one tricky concept in plain everyday language to spot gaps fast.',
      durationMinutes: 15,
      baseMatchPercent: 85,
      topicIds: ['math', 'chem', 'prog'],
      icon: Icons.lightbulb_outline_rounded,
      evidence: [
        RecEvidenceItem(
          textAr: 'مناسب لجلسات الصبح 30–59 دقيقة عالية التركيز',
          textEn: 'Pairs well with high-focus 30–59m morning sessions',
          sourceAr: 'تحليلاتي',
          sourceEn: 'Analytics',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_e_python',
      category: RecCategory.educationalContent,
      format: RecFormat.course,
      level: RecLevel.beginner,
      titleAr: 'تمارين عملية: هياكل البيانات بـ Python',
      titleEn: 'Hands-On Python Data Structures',
      descriptionAr:
          'سلسلة تطبيقات قصيرة على الـ Lists والـ Dictionaries بأمثلة مرتّبة.',
      descriptionEn:
          'Bite-sized practice drills for Lists & Dictionaries with clean examples.',
      durationMinutes: 25,
      baseMatchPercent: 84,
      topicIds: ['prog', 'math'],
      icon: Icons.code_rounded,
      evidence: [
        RecEvidenceItem(
          textAr: 'مناسب لاهتماماتك التقنية وبمدة قصيرة (25 د)',
          textEn: 'Sized neatly to a focused 25-minute block',
          sourceAr: 'اهتماماتك',
          sourceEn: 'Interests',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_e_chem',
      category: RecCategory.educationalContent,
      format: RecFormat.video,
      level: RecLevel.intermediate,
      titleAr: 'خرائط الاتزان الكيميائي والتفاعلات',
      titleEn: 'Chemical Equilibrium Visual Maps',
      descriptionAr:
          'تبسيط مبدأ لوشاتيلييه بأمثلة سريعة وحالات امتحانات متكررة.',
      descriptionEn:
          'Le Chatelier principles mapped out clearly with exam-style cases.',
      durationMinutes: 20,
      baseMatchPercent: 82,
      topicIds: ['chem'],
      icon: Icons.science_outlined,
      evidence: [
        RecEvidenceItem(
          textAr: 'متوافق مع اختيار موضوع الكيمياء',
          textEn: 'Matches Chemistry topic selection',
          sourceAr: 'اهتماماتك',
          sourceEn: 'Interests',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_e_writing',
      category: RecCategory.educationalContent,
      format: RecFormat.article,
      level: RecLevel.advanced,
      titleAr: 'كتابة ملخصات أكاديمية مركّزة في سطور',
      titleEn: 'Crisp Academic Summarization Framework',
      descriptionAr:
          'قالب من ٣ أسئلة يختصر أي فصل نظري في ورقة واحدة واضحة.',
      descriptionEn:
          'A 3-question template compressing dense reading into one clear page.',
      durationMinutes: 10,
      baseMatchPercent: 81,
      topicIds: ['writing'],
      icon: Icons.edit_note_rounded,
      evidence: [
        RecEvidenceItem(
          textAr: 'متوافق مع اختيار اللغة والكتابة',
          textEn: 'Matches your Writing interest',
          sourceAr: 'اهتماماتك',
          sourceEn: 'Interests',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_g_walk',
      category: RecCategory.growthArea,
      format: RecFormat.exercise,
      level: RecLevel.beginner,
      areaId: LifeAreaId.fit,
      titleAr: 'تمشية خفيفة ١٠ دقايق بين فترتين مذاكرة',
      titleEn: '10-Minute Screen-Free Movement Break',
      descriptionAr:
          'بتفك تيبّس الرقبة وترجع الانتباه للجلسة الجاية بدون كافيين زيادة.',
      descriptionEn:
          'Eases stiffness and restores attention without adding extra caffeine.',
      durationMinutes: 10,
      baseMatchPercent: 80,
      topicIds: [],
      icon: Icons.directions_walk_rounded,
      evidence: [
        RecEvidenceItem(
          textAr: 'مرتبط بمجال الصحة والرياضة في رحلتي',
          textEn: 'Connected to your Health & Fitness area',
          sourceAr: 'رحلتي',
          sourceEn: 'My Growth',
        ),
      ],
    ),
    RichRecommendationModel(
      id: 'rec_t_45split',
      category: RecCategory.studyMethod,
      format: RecFormat.guide,
      level: RecLevel.intermediate,
      titleAr: 'قسّم جلسة الـ ٩٠ دقيقة لـ ٤٥ + ٤٥',
      titleEn: 'Split 90-Minute Marathons into 45 + 45',
      descriptionAr:
          'الجلسات الأطول من ساعة عندك بتقل فيها نسبة الأهداف؛ التقسيم بيحافظ على الجودة.',
      descriptionEn:
          'Your goal rate stays 88% in 45m blocks versus 55% in 90+m marathons.',
      durationMinutes: 45,
      baseMatchPercent: 89,
      topicIds: [],
      icon: Icons.splitscreen_rounded,
      evidence: [
        RecEvidenceItem(
          textAr: 'التزام 93% في جلسات ٤٥ د مقابل 68% في ٩٠ د',
          textEn: '93% adherence in 45m sessions vs 68% in 90m blocks',
          sourceAr: 'تحليلاتي',
          sourceEn: 'Analytics',
        ),
      ],
    ),
  ];
}
