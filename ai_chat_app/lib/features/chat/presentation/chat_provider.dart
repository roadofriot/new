import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';
import '../domain/message_model.dart';
import '../data/ai_service.dart';

class ChatProvider extends ChangeNotifier {
  final AIService _aiService = AIService();
  final List<MessageModel> _messages = [];
  String _selectedModel = AppConstants.modelGemini;
  bool _isLoading = false;
  
  List<MessageModel> get messages => _messages;
  String get selectedModel => _selectedModel;
  bool get isLoading => _isLoading;
  
  ChatProvider() {
    _loadSelectedModel();
  }
  
  Future<void> _loadSelectedModel() async {
    final prefs = await SharedPreferences.getInstance();
    _selectedModel = prefs.getString(AppConstants.keySelectedModel) ?? AppConstants.modelGemini;
    notifyListeners();
  }
  
  Future<void> setSelectedModel(String model) async {
    _selectedModel = model;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.keySelectedModel, model);
    notifyListeners();
  }
  
  Future<void> sendMessage(String content, {File? imageFile}) async {
    if (content.trim().isEmpty && imageFile == null) return;
    
    final userMessage = MessageModel(
      content: content,
      isUser: true,
      messageType: imageFile != null ? AppConstants.messageTypeImage : AppConstants.messageTypeText,
      filePath: imageFile?.path,
      aiModel: _selectedModel,
    );
    
    _messages.add(userMessage);
    _isLoading = true;
    notifyListeners();
    
    try {
      final response = await _aiService.sendMessage(
        content,
        _selectedModel,
        imageFile: imageFile,
      );
      
      final aiMessage = MessageModel(
        content: response,
        isUser: false,
        aiModel: _selectedModel,
      );
      
      _messages.add(aiMessage);
    } catch (e) {
      final errorMessage = MessageModel(
        content: 'Error: ${e.toString()}',
        isUser: false,
        aiModel: _selectedModel,
      );
      _messages.add(errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }
  
  void deleteMessage(String messageId) {
    _messages.removeWhere((msg) => msg.id == messageId);
    notifyListeners();
  }
}
