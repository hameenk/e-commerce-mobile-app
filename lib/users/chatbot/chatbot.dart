import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const chatbot());
}

class chatbot extends StatelessWidget {
  const chatbot({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = []; // Stores Chat History
  final String _apiUrl = "https://api.openai.com/v1/chat/completions";
  final String _apiKey = "YOUR_API_KEY"; // Replace with your API Key

  // Function to send user message and get bot reply
  Future<void> _sendMessage(String message) async {
    setState(() {
      _messages.add({"role": "user", "content": message});
    });

    final response = await http.post(
      Uri.parse(_apiUrl),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $_apiKey",
      },
      body: jsonEncode({
        "model": "gpt-3.5-turbo",
        "messages": [
          {"role": "system", "content": "You are a helpful assistant."},
          ..._messages
        ],
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final botReply = data['choices'][0]['message']['content'];

      setState(() {
        _messages.add({"role": "bot", "content": botReply});
      });
    } else {
      setState(() {
        _messages.add(
            {"role": "bot", "content": "Error: Unable to connect to chatbot."});
      });
    }
  }

  // Chat UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 255, 255, 255),
        title: Row(
          children: [
            ClipOval(
              child: SizedBox(
                height: 48,
                width: 48,
                child: Image.asset(
                  "assets/images/istockphoto-1010001882-612x612.jpg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 10),
            Text(
              "Chatbot",
              style: TextStyle(
                color: Color.fromARGB(255, 47, 102, 115),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.black,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/1c27d7cff2c7263ea6d14d875bcc9394.jpg',
            ), // Path to your image
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              // ignore: deprecated_member_use
              const Color.fromARGB(255, 232, 232, 242)
                  .withOpacity(0.1), // Adjust opacity and color
              BlendMode.modulate, // Blend to enhance colors
            ), // Ensures the image covers the entire screen
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return ListTile(
                    title: Align(
                      alignment: message['role'] == 'user'
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: message['role'] == 'user'
                              ? const Color.fromARGB(255, 174, 215, 248)
                              : const Color.fromARGB(255, 215, 208, 208),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          message['content']!,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            _buildUserInput(),
          ],
        ),
      ),
    );
  }

  // Message Input Area
  Widget _buildUserInput() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 94, 188, 228),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: "Type a message...",
                  hintStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.send,
                color: const Color.fromARGB(255, 0, 0, 0),
              ),
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  _sendMessage(_controller.text); // Send message
                  _controller.clear(); // Clear text field
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
