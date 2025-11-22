import 'dart:convert';
import 'dart:io';

import 'package:aid_chat/models/document_model.dart';
import 'package:aid_chat/services/api_service.dart';
import 'package:get/get.dart';

class AiController extends GetxController {
  RxList<DocumentModel> docs = RxList.empty();
  RxBool isLoading = RxBool(false);
  RxBool uploading = RxBool(false);

  final api = ApiService();

  Future<String> uploadDocs(File file) async {
    uploading(true);
    try {
      final res = await api.post("/documents/upload", {
        "file": file,
        "user_id": "abcd",
      }, isMultiPart: true);
      final body = jsonDecode(res.body);

      if (res.statusCode == 200 || res.statusCode == 201) {
        docs.add(DocumentModel.fromJson(body));
        return "success";
      } else {
        return "Something went wrong";
      }
    } catch (e) {
      return e.toString();
    } finally {
      uploading(false);
    }
  }

  Future<String> getDocs() async {
    isLoading(true);
    try {
      final res = await api.get("/documents");
      final body = jsonDecode(res.body);

      if (res.statusCode == 200 || res.statusCode == 201) {
        docs.clear();
        for (var i in body['documents']) {
          docs.add(DocumentModel.fromJson(i));
        }
        return "success";
      } else {
        return "Something went wrong";
      }
    } catch (e) {
      return e.toString();
    } finally {
      isLoading(false);
    }
  }

  Future<String> deleteDoc(String id) async {
    isLoading(true);
    try {
      final res = await api.delete("/documents/$id?user_id=abcd");

      if (res.statusCode == 200 || res.statusCode == 201) {
        docs.removeWhere((val) => val.docId == id);
        return "success";
      } else {
        return "Something went wrong";
      }
    } catch (e) {
      return e.toString();
    } finally {
      isLoading(false);
    }
  }
}
