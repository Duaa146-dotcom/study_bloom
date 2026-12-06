import 'plant_stages.dart';

/// Mood options for the Timer & Mood screen ("الحالة المزاجية").
enum StudyMood {
  calm(
    key: 'calm',
    arabicLabel: 'هادئ ومرتاح',
    emoji: '🌿',
    suggestedMinutes: 25,
    encouragement: 'مزاجك هادئ وجميل، جلسة ٢٥ دقيقة ستكون مثالية ولطيفة.',
  ),
  motivated(
    key: 'motivated',
    arabicLabel: 'متحمس للإنجاز',
    emoji: '✨',
    suggestedMinutes: 35,
    encouragement: 'طاقتك رائعة اليوم! لنجرب جلسة ٣٥ دقيقة مع استراحة دافئة بعدها.',
  ),
  tired(
    key: 'tired',
    arabicLabel: 'متعب قليلاً',
    emoji: '☕',
    suggestedMinutes: 10,
    encouragement: 'لا بأس أبداً بالتعب. عشر دقائق هادئة تكفي لتنمو بذرتك بلطف.',
  ),
  distracted(
    key: 'distracted',
    arabicLabel: 'مشتت الذهن',
    emoji: '🌤️',
    suggestedMinutes: 15,
    encouragement: 'خذ نفساً عميقاً، لنبدأ بـ ١٥ دقيقة بسيطة دون أي ضغط.',
  );

  const StudyMood({
    required this.key,
    required this.arabicLabel,
    required this.emoji,
    required this.suggestedMinutes,
    required this.encouragement,
  });

  final String key;
  final String arabicLabel;
  final String emoji;
  final int suggestedMinutes;
  final String encouragement;

  static StudyMood fromKey(String key) {
    return StudyMood.values.firstWhere(
      (mood) => mood.key == key,
      orElse: () => StudyMood.calm,
    );
  }
}

/// Warm, non-punishing Arabic encouragement messages.
abstract final class EncouragementMessages {
  static String forStage(PlantGrowthStage stage) {
    return switch (stage) {
      PlantGrowthStage.seed =>
        'كل حديقة عظيمة بدأت ببذرة صغيرة.. خذ وقتك وأنجز مهمة واحدة بلطف.',
      PlantGrowthStage.sprout =>
        'انظر! برعمك الصغير يبتسم لك مع كل مهمة تنجزها اليوم.',
      PlantGrowthStage.youngPlant =>
        'أوراقك تكبر يوماً بعد يوم، استمر بخطواتك الهادئة والمطمئنة.',
      PlantGrowthStage.blooming =>
        'ما شاء الله! نبتتك أزهرت بفضل صبرك واهتمامك، فخورون بك دائماً.',
    };
  }

  static const List<String> taskCompletedCheers = [
    'رائع! خطوة جميلة تضيف نوراً لحديقتك 🌱',
    'أحسنت! نبتتك ارتوت من إنجازك اللطيف ✨',
    'تقدم هادئ ومميز، خذ لحظة لتفخر بنفسك 🌿',
    'كل مهمة صغيرة تصنع فرقاً كبيراً في يومك 🌸',
  ];

  static const List<String> gentleReturnMessages = [
    'أهلاً بعودتك! حديقتك كانت تنتظرك بكل حب وهدوء.',
    'يوم جديد وبداية لطيفة، لا تقلق مما فات وابدأ من هنا.',
    'وجودك اليوم هو أجمل خطوة، لنتابع معاً بهدوء.',
  ];
}
