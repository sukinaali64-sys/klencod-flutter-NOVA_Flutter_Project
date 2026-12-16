/// نقطة ربط مستقبلية مع خادم AI آمن.
/// لا تضعي API key داخل تطبيق Flutter أو ملف APK.
class AiService {
  AiService({this.backendUrl});

  final Uri? backendUrl;

  Future<String> sendMessage({
    required String characterId,
    required String message,
    required List<Map<String, String>> conversationHistory,
  }) async {
    if (backendUrl == null) {
      throw UnimplementedError(
        'لم يتم ربط خادم الذكاء الاصطناعي بعد. أضيفي Backend آمن أولاً.',
      );
    }
    // أضيفي هنا طلب HTTPS إلى خادمك، وليس مباشرة إلى مزود AI بمفتاح مكشوف.
    throw UnimplementedError('تنفيذ اتصال Backend سيضاف بعد تجهيز الخادم.');
  }
}
