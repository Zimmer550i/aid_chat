import 'dart:convert';
import 'package:aid_chat/models/message_model.dart';
import 'package:aid_chat/models/session_model.dart';
import 'package:aid_chat/services/api_service.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  final api = ApiService();

  RxMap<String, List<MessageModel>> messages = RxMap({});
  RxList<SessionModel> sessions = RxList.empty();
  Rxn<MessageModel> temporaryMessage = Rxn();
  RxnString sessionId = RxnString();

  RxBool isLoading = RxBool(false);
  RxBool fetchingChat = RxBool(false);
  RxBool aiReplying = RxBool(false);

  Future<String> getSessions() async {
    fetchingChat(true);
    try {
      final response = await api.get("/sessions/1");
      final body = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        sessions.clear();

        for (var i in body['sessions']) {
          sessions.add(SessionModel.fromJson(i));
        }

        return "success";
      } else {
        return "Something went wrong";
      }
    } catch (e) {
      return e.toString();
    } finally {
      fetchingChat(false);
    }
  }

  Future<String> sendMessage(String message) async {
    aiReplying(true);
    try {
      addMessage(message, "user", sessionId.value);
      final response = await api.post("/chat", {
        "message": message,
        "session_id": sessionId.value,
        "user_id": "1",
      });
      final body = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        addMessage(body['response'], "assistant", body['session_id']);

        return "success";
      } else {
        return "Something went wrong";
      }
    } catch (e) {
      return e.toString();
    } finally {
      aiReplying(false);
    }
  }

  void addMessage(String message, String role, String? session) {
    // If it's a new chat keep it temporarily
    if (session == null) {
      temporaryMessage.value = MessageModel(
        role: role,
        content: message,
        timestamp: DateTime.now(),
      );

      return;
    }

    if (messages.containsKey(session)) {
      messages[session]!.add(
        MessageModel(role: role, content: message, timestamp: DateTime.now()),
      );
    } else {
      if (temporaryMessage.value != null) {
        messages.addAll({
          session: [temporaryMessage.value!],
        });
        temporaryMessage.value = null;
        sessionId.value = session;
      }

      messages.addAll({
        session: [
          MessageModel(role: role, content: message, timestamp: DateTime.now()),
        ],
      });
    }
  }
}
