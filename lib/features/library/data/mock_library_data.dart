import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/data/models/library_resource_model.dart';

/// Realistic mock items seeding the Library ("مكتبتي") feature.
class MockLibraryData {
  const MockLibraryData._();

  static List<LibraryResourceModel> initialItems(bool isArabic) {
    if (isArabic) {
      return const [
        LibraryResourceModel(
          id: 'lib_deep_work',
          title: 'Deep Work — Cal Newport',
          type: ResourceType.book,
          areaId: LifeAreaId.learn,
          status: ResourceStatus.inProgress,
          tags: ['تركيز', 'عادات'],
          note: 'الفصل الثاني عن جدولة فترات العمل العميق من غير إشعارات.',
          url: 'https://calnewport.com/writing/',
          isSample: true,
        ),
        LibraryResourceModel(
          id: 'lib_python_intro',
          title: 'كورس Python مقدمة عملية',
          type: ResourceType.course,
          areaId: LifeAreaId.learn,
          status: ResourceStatus.toExplore,
          tags: ['برمجة', 'تعلم'],
          note: 'بداية خفيفة بالتمارين من غير استعجال.',
          url: 'https://docs.python.org/3/tutorial/',
          isSample: true,
        ),
        LibraryResourceModel(
          id: 'lib_reset_breath',
          title: 'تهدئة الجهاز العصبي قبل المذاكرة',
          type: ResourceType.article,
          areaId: LifeAreaId.well,
          status: ResourceStatus.done,
          tags: ['هدوء', 'صحة_نفسية'],
          note: 'تنفّس ٤-٧-٨ دقيقتين لما التوتر يعلى.',
          url: 'https://www.healthline.com/health/4-7-8-breathing',
          isSample: true,
        ),
        LibraryResourceModel(
          id: 'lib_tiny_habits',
          title: 'ليه الخطوات الصغيرة بتكمل؟',
          type: ResourceType.video,
          areaId: LifeAreaId.hab,
          status: ResourceStatus.toExplore,
          tags: ['عادات', 'تركيز'],
          note: 'ملخص بصري ٨ دقايق وقت البريك.',
          isSample: true,
        ),
        LibraryResourceModel(
          id: 'lib_pomodoro_tool',
          title: 'تنظيم جلسات هادية من غير ضغط',
          type: ResourceType.note,
          areaId: LifeAreaId.mind,
          status: ResourceStatus.done,
          tags: ['وعي', 'تركيز'],
          note: 'مفيش مشكلة لو الجلسة خلصت بدري — المهم الصفاء الذهني.',
          isSample: true,
        ),
      ];
    }

    return const [
      LibraryResourceModel(
        id: 'lib_deep_work',
        title: 'Deep Work — Cal Newport',
        type: ResourceType.book,
        areaId: LifeAreaId.learn,
        status: ResourceStatus.inProgress,
        tags: ['focus', 'habits'],
        note: 'Chapter 2 on scheduling distraction-free blocks.',
        url: 'https://calnewport.com/writing/',
        isSample: true,
      ),
      LibraryResourceModel(
        id: 'lib_python_intro',
        title: 'Python Intro Practical Course',
        type: ResourceType.course,
        areaId: LifeAreaId.learn,
        status: ResourceStatus.toExplore,
        tags: ['python', 'learning'],
        note: 'Calm hands-on basics at your own pace.',
        url: 'https://docs.python.org/3/tutorial/',
        isSample: true,
      ),
      LibraryResourceModel(
        id: 'lib_reset_breath',
        title: 'Calming Your Nervous System Before Study',
        type: ResourceType.article,
        areaId: LifeAreaId.well,
        status: ResourceStatus.done,
        tags: ['calm', 'wellbeing'],
        note: '2 minutes of 4-7-8 breathing whenever stress rises.',
        url: 'https://www.healthline.com/health/4-7-8-breathing',
        isSample: true,
      ),
      LibraryResourceModel(
        id: 'lib_tiny_habits',
        title: 'Why Tiny Habits Stick Over Time',
        type: ResourceType.video,
        areaId: LifeAreaId.hab,
        status: ResourceStatus.toExplore,
        tags: ['habits', 'focus'],
        note: '8-minute visual recap for break time.',
        isSample: true,
      ),
      LibraryResourceModel(
        id: 'lib_pomodoro_tool',
        title: 'Keeping Sessions Gentle & Pressure-Free',
        type: ResourceType.note,
        areaId: LifeAreaId.mind,
        status: ResourceStatus.done,
        tags: ['mindset', 'focus'],
        note: 'Stopping early is fine — clarity matters more than force.',
        isSample: true,
      ),
    ];
  }
}
