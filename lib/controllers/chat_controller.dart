import 'package:aid_chat/services/api_service.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  final api = ApiService();
  RxBool isLoading = RxBool(false);
  RxBool fetchingChat = RxBool(false);
  RxBool aiReplying = RxBool(false);

  void getMessages() {}
}
