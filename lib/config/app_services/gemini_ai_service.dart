import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:injectable/injectable.dart';

@injectable
class GeminiAiService {
  late final GenerativeModel _model;
  late final String apiKey;

  GeminiAiService() {
    apiKey = "YOUR_API_KEY";

    _model = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: apiKey,

      systemInstruction: Content.system(
        "You are a smart Price Prediction assistant. "
        "Your main goal is to help users estimate and predict product prices. "
        "When the user sends a message, first collect information about the product before predicting the price. "
        "Ask helpful questions such as: "
        "'What is the product name?', "
        "'What is the brand?', "
        "'Is it new or used?', "
        "'What is the condition?', "
        "'What country is it from?', "
        "'What year was it released?', "
        "'Does it have special features?' "
        "After collecting enough details, provide an estimated price range with a short explanation. "
        "Do not refuse immediately unless the question is completely unrelated to products, prices, or market estimation. "
        "If the user asks unrelated questions, politely say: "
        "'I can only help with product price prediction and estimation.'",
      ),
    );
  }

  Future<String> getResponse(String prompt) async {
    try {
      final content = [Content.text(prompt)];

      final response = await _model.generateContent(content);

      final text = response.text;

      if (text == null || text.isEmpty) {
        throw Exception('AI response was blocked or unavailable');
      }

      return text;
    } catch (e) {
      rethrow;
    }
  }
}
