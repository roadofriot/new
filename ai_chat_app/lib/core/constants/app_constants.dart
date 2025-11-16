class AppConstants {
  static const String appName = 'AI Chat';
  static const String appVersion = '1.0.0';
  
  // AI Model Types
  static const String modelGemini = 'gemini';
  static const String modelCopilot = 'copilot';
  
  // Storage Keys
  static const String keyThemeMode = 'theme_mode';
  static const String keySelectedModel = 'selected_model';
  static const String keyUserId = 'user_id';
  static const String keyUserEmail = 'user_email';
  static const String keyIsGuest = 'is_guest';
  
  // API Keys (Replace with your actual keys)
  static const String geminiApiKey = 'YOUR_GEMINI_API_KEY_HERE';
  static const String azureOpenAIKey = 'YOUR_AZURE_OPENAI_KEY_HERE';
  static const String azureOpenAIEndpoint = 'YOUR_AZURE_ENDPOINT_HERE';
  
  // Message Types
  static const String messageTypeText = 'text';
  static const String messageTypeAudio = 'audio';
  static const String messageTypeImage = 'image';
  static const String messageTypeFile = 'file';
  
  // Auth Types
  static const String authTypeGoogle = 'google';
  static const String authTypePhone = 'phone';
  static const String authTypeEmail = 'email';
  static const String authTypeGuest = 'guest';
}
