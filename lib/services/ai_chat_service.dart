import 'package:google_generative_ai/google_generative_ai.dart';

class AiChatService {
  // Replace this with your actual Gemini API Key or pass it via --dart-define=GEMINI_API_KEY=your_key
  static const String _apiKey = String.fromEnvironment('GEMINI_API_KEY',
      defaultValue: 'YOUR_API_KEY_HERE');

  late final GenerativeModel _model;
  late ChatSession _chatSession;

  AiChatService() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: _apiKey,
      systemInstruction: Content.system(
          "You are a helpful, empathetic first-aid assistant. You provide concise, clear, and safe first aid instructions. "
          "Always advise the user to seek professional medical help immediately for serious conditions, emergencies, or if they are unsure. "
          "Use simple language and step-by-step formats where possible. Do not provide medical diagnoses, only first-aid guidance."),
    );

    _chatSession = _model.startChat();
  }

  Future<String> sendMessage(String text) async {
    if (_apiKey == 'YOUR_API_KEY_HERE' || _apiKey.isEmpty) {
      return "Please set your Gemini API Key in lib/services/ai_chat_service.dart to use this feature.";
    }

    try {
      final response = await _chatSession.sendMessage(Content.text(text));
      return response.text ?? "I'm sorry, I couldn't process that request.";
    } catch (e) {
      return "Error: Could not connect to the AI service. Please check your internet connection or API key.";
    }
  }

  void resetChat() {
    _chatSession = _model.startChat();
  }
}
