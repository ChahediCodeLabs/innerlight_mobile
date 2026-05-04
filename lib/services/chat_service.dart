import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/chat_message.dart';
import 'gemini_service.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GeminiService _geminiService;

  ChatService(this._geminiService);

  /// Send a message and get AI response
  Future<String> sendMessage({
    required String uid,
    required String userMessage,
    required Map<String, dynamic>? personalityResults,
    required Map<String, dynamic>? intelligenceResults,
  }) async {
    // Save user message
    final userMessageId = _firestore.collection('users').doc(uid).collection('chats').doc().id;
    final userChatMessage = ChatMessage(
      id: userMessageId,
      uid: uid,
      content: userMessage,
      isUser: true,
      timestamp: DateTime.now(),
    );

    await _firestore
        .collection('users')
        .doc(uid)
        .collection('chats')
        .doc(userMessageId)
        .set(userChatMessage.toMap());

    // Get AI response from Gemini service
    final aiResponse = await _geminiService.sendChatMessage(
      userMessage: userMessage,
      personalityResults: personalityResults,
      intelligenceResults: intelligenceResults,
    );

    // Save AI response
    final aiMessageId = _firestore.collection('users').doc(uid).collection('chats').doc().id;
    final aiChatMessage = ChatMessage(
      id: aiMessageId,
      uid: uid,
      content: aiResponse,
      isUser: false,
      timestamp: DateTime.now(),
    );

    await _firestore
        .collection('users')
        .doc(uid)
        .collection('chats')
        .doc(aiMessageId)
        .set(aiChatMessage.toMap());

    return aiResponse;
  }

  /// Get chat history for a user
  Stream<List<ChatMessage>> getChatHistory(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('chats')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ChatMessage.fromMap(doc.data())).toList());
  }

  /// Clear chat history for a user
  Future<void> clearChatHistory(String uid) async {
    final batch = _firestore.batch();
    final chatDocs = await _firestore
        .collection('users')
        .doc(uid)
        .collection('chats')
        .get();

    for (final doc in chatDocs.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }
}