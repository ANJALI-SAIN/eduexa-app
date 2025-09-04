// lib/services/ai_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AiService {
  static const String _systemPrompt = '''
You are "EDUEXA Study Assistant" – explain concepts simply, step-by-step, with short examples.
''';

  static Future<String> sendMessage({
    required String userMessage,
    List<Map<String, String>> history = const [],
  }) async {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? "";
    final baseUrl = dotenv.env['GEMINI_BASE_URL'] ??
        'https://generativelanguage.googleapis.com/v1beta/models';
    final model = dotenv.env['GEMINI_MODEL'] ?? 'gemini-1.5-flash';

    if (apiKey.isEmpty) {
      return "⚠️ API key missing! Please check your .env file.";
    }

    final url = Uri.parse("$baseUrl/$model:generateContent?key=$apiKey");

    final contents = <Map<String, dynamic>>[];

    contents.add({
      "role": "user",
      "parts": [
        {"text": _systemPrompt}
      ]
    });

    for (var msg in history) {
      contents.add({
        "role": msg["role"] == "user" ? "user" : "model",
        "parts": [
          {"text": msg["content"]}
        ]
      });
    }

    contents.add({
      "role": "user",
      "parts": [
        {"text": userMessage}
      ]
    });

    final body = jsonEncode({"contents": contents});

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"];
        if (text == null || text.isEmpty) {
          return "⚠️ No response from model.";
        }
        return text.trim();
      } else {
        return "⚠️ Gemini API error ${response.statusCode}: ${response.body}";
      }
    } catch (e) {
      return "⚠️ Network/API error: $e";
    }
  }
}
