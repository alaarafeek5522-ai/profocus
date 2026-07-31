class AppConstants {
  static const String appName = 'ProFocus';
  static const String appVersion = '1.0.0';
  static const String defaultUserName = 'يوسف';
  
  // Pomodoro defaults
  static const int defaultPomodoroMinutes = 25;
  static const int defaultShortBreak = 5;
  static const int defaultLongBreak = 15;
  static const int defaultSessions = 4;

  // Categories
  static const List<String> categories = [
    'دراسة',
    'مشروع',
    'قراءة',
    'أفكار',
    'أخرى',
  ];

  // Motivational quotes
  static const List<Map<String, String>> quotes = [
    {'text': 'النجاح هو محصلة الجهود الصغيرة يومياً.', 'author': '— مجهول'},
    {'text': 'لا تتوقف عندما تتعب. توقف عندما تنتهي.', 'author': '— بريان تريسي'},
    {'text': 'كل يوم هو فرصة جديدة لتصبح نسخة أفضل من نفسك.', 'author': '— مجهول'},
    {'text': 'التركيز هو مفتاح النجاح.', 'author': '— ستيف جوبز'},
    {'text': 'الثبات على الهدف يصنع المعجزات.', 'author': '— نابليون هيل'},
    {'text': 'الطريق إلى النجاح يبدو بخطوة واحدة.', 'author': '— مارك توين'},
    {'text': 'لا تنتظر الفرصة. اصنعها.', 'author': '— جورج برنارد شو'},
    {'text': 'التفوق ليس حدثاً. إنه عادة.', 'author': '— أرسطو'},
    {'text': 'أحلامك لا تنتهي عندما تكبر. تنتهي عندما تتوقف.', 'author': '— مجهول'},
    {'text': 'الوقت أثمن ما تملك. لا تضيعه.', 'author': '— بنيامين فرانكلين'},
    {'text': 'النجاح يأتي للذين يستيقظون مبكراً.', 'author': '— مجهول'},
    {'text': 'لا شيء مستحيل لمن يحاول.', 'author': '— الإسكندر الأكبر'},
  ];

  static Map<String, String> getDailyQuote() {
    final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
    final index = dayOfYear % quotes.length;
    return quotes[index];
  }
}
