import 'package:http/http.dart' as http;
import 'dart:convert';

class ChatbotService {
  static const String baseUrl =
      'https://ehinga-chatbot-api-k5qcd3bmma-uc.a.run.app';

  Future<String> sendMessage(String message) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/chat'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'message': message}),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is String) {
          return data;
        } else if (data is Map) {
          return data['response'] ??
              data['message'] ??
              'I could not process that.';
        }
        return 'I could not process that.';
      } else {
        throw Exception('Chatbot request failed (${response.statusCode})');
      }
    } catch (e) {
      throw Exception(
        'Sorry, I could not contact the chatbot service right now. Please try again in a moment.',
      );
    }
  }
}
