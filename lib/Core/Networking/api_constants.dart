class ApiConstants {
  // الرابط الأساسي (سنستخدم OpenAI كمثال)
  static const String baseUrl = "https://api.openai.com/v1";

  // نقاط الوصول (Endpoints)
  static const String generateImage = "/images/generations";

  // هنا نضع المفتاح مؤقتاً (في الإنتاج نستخدم .env file)
  // لا تقلق بشأن المفتاح الآن، سنضيفه لاحقاً
  static const String authHeader = "Authorization";
}
