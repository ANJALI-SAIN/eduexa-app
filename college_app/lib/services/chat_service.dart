// lib/services/chat_service.dart
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ChatService {
  /// Get answer from Gemini API
  static Future<String> getAnswer(String query) async {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? "";
    final baseUrl = dotenv.env['GEMINI_BASE_URL'] ??
        "https://generativelanguage.googleapis.com/v1beta/models";
    final model = dotenv.env['GEMINI_MODEL'] ?? "gemini-1.5-flash";

    if (apiKey.isEmpty) {
      return "❌ API key missing. Please check your .env file.";
    }

    try {
      final url = Uri.parse("$baseUrl/$model:generateContent?key=$apiKey");

      final body = jsonEncode({
        "contents": [
          {
            "role": "user",
            "parts": [
              {"text": query}
            ]
          }
        ]
      });

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"];

        if (text == null || text.isEmpty) {
          return "⚠️ No response from Gemini.";
        }
        return text.trim();
      } else {
        return "❌ Gemini API Error: ${response.statusCode}\n${response.body}";
      }
    } catch (e) {
      return "⚠️ Exception: $e";
    }
  }
}
