import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:dio/dio.dart';
import '../../../core/constants/app_constants.dart';

class AIService {
  late GenerativeModel _geminiModel;
  final Dio _dio = Dio();
  
  AIService() {
    _initializeGemini();
  }
  
  void _initializeGemini() {
    _geminiModel = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: AppConstants.geminiApiKey,
    );
  }
  
  // Send message to Gemini
  Future<String> sendToGemini(String message, {File? imageFile}) async {
    try {
      if (imageFile != null) {
        final imageBytes = await imageFile.readAsBytes();
        final content = [
          Content.multi([
            TextPart(message),
            DataPart('image/jpeg', imageBytes),
          ])
        ];
        
        final response = await _geminiModel.generateContent(content);
        return response.text ?? 'No response from Gemini';
      } else {
        final content = [Content.text(message)];
        final response = await _geminiModel.generateContent(content);
        return response.text ?? 'No response from Gemini';
      }
    } catch (e) {
      print('Error sending to Gemini: $e');
      return 'Error: Unable to get response from Gemini. Please check your API key.';
    }
  }
  
  // Send message to Copilot (Azure OpenAI)
  Future<String> sendToCopilot(String message) async {
    try {
      final response = await _dio.post(
        '${AppConstants.azureOpenAIEndpoint}/openai/deployments/gpt-4/chat/completions?api-version=2024-02-15-preview',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'api-key': AppConstants.azureOpenAIKey,
          },
        ),
        data: {
          'messages': [
            {
              'role': 'system',
              'content': 'You are a helpful AI assistant powered by Copilot.',
            },
            {
              'role': 'user',
              'content': message,
            },
          ],
          'max_tokens': 1000,
          'temperature': 0.7,
        },
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        return data['choices'][0]['message']['content'] ?? 'No response from Copilot';
      } else {
        return 'Error: Unable to get response from Copilot';
      }
    } catch (e) {
      print('Error sending to Copilot: $e');
      return 'Error: Unable to get response from Copilot. Please check your API configuration.';
    }
  }
  
  // Send message based on selected model
  Future<String> sendMessage(String message, String model, {File? imageFile}) async {
    if (model == AppConstants.modelGemini) {
      return await sendToGemini(message, imageFile: imageFile);
    } else if (model == AppConstants.modelCopilot) {
      return await sendToCopilot(message);
    } else {
      return 'Error: Unknown AI model';
    }
  }
  
  // Stream response from Gemini (for real-time streaming)
  Stream<String> streamGeminiResponse(String message) async* {
    try {
      final content = [Content.text(message)];
      final response = _geminiModel.generateContentStream(content);
      
      await for (final chunk in response) {
        if (chunk.text != null) {
          yield chunk.text!;
        }
      }
    } catch (e) {
      print('Error streaming from Gemini: $e');
      yield 'Error: Unable to stream response from Gemini';
    }
  }
}
