import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  final TextEditingController controller = TextEditingController();
  final RxList<Map<String, String>> messages = <Map<String, String>>[].obs;
  final RxBool isLoading = false.obs;
  void sendMessage() async {
    final intputText = controller.text.trim();
    if (intputText.isEmpty) return;
    // final chatHistory = messages.map((m) {
    //   final role = m['sender'] == 'user' ? 'user' : 'model';
    //   return Part.text(m['text']!, role: role);
    // }).toList();
    messages.add({'sender': 'user', 'text': intputText});
    controller.clear();
    isLoading.value = true;
    try {
      final parts = [Part.text(intputText)];

      final response = await Gemini.instance.prompt(parts: parts);
      // setState(() {
      messages.add({
        'sender': 'bot',
        'text':
            response?.output ?? 'No response generated', // Handle null response
        // });
      });
    } catch (e) {
      messages.add({
        'sender': 'bot',
        'text': 'Error $e',
        // });
      });
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    controller.dispose();
    super.onClose();
  }
}
