
import 'package:flutter/material.dart';

class ChatbotScreen extends StatefulWidget {
  @override
  _ChatbotScreenState createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  String? _userName;
  bool _waitingForName = true; // Tracks if the bot is waiting for the user's name

  // Predefined responses
  final Map<String, String> _responses = {
    "1": "We are an organized platform where auctions on specific arts take place. Users upload their artworks with prices, and we help them sell their work.",
    "2": "We deal with 4 categories as of now: Paintings, Photography, Sculptures, Digital Art.",
    "3": "The auction details will be provided according to an uploaded artwork. We will send notifications for auctions that you are interested in at specific intervals.",
    "4": "You get an upload button at the bottom of the home screen. Just enter all the details and BINGO! 🎉",
    "5": "You can mail to chinmayeebc1@gmail.com for any inquiries.",
  };

  @override
  void initState() {
    super.initState();
    // Start the conversation with an introduction
    _messages.add({"bot": "Hi! What is your name?"});
  }

  void _sendMessage(String userMessage) {
    if (userMessage.isEmpty) return;

    setState(() {
      _messages.add({"user": userMessage});
    });

    // If waiting for user's name, set it and ask the next question
    if (_waitingForName) {
      _userName = userMessage;
      _waitingForName = false;

      Future.delayed(const Duration(milliseconds: 500), () {
        setState(() {
          _messages.add({"bot": "Nice to meet you, $_userName! Here are some common questions I can help with:"});
          _messages.add({"bot": _getQuestionList()});
        });
      });
    } else {
      // Process bot response after a short delay
      Future.delayed(const Duration(milliseconds: 500), () {
        String botResponse = _responses[userMessage] ??
            "Invalid choice. Please select a number between 1 and 5 from the list above.";

        setState(() {
          _messages.add({"bot": botResponse});
        });
      });
    }

    _controller.clear();
  }

  String _getQuestionList() {
    return "1️⃣ What is AuctiArts?\n"
        "2️⃣ How many categories are there?\n"
        "3️⃣ When does an auction take place?\n"
        "4️⃣ How to upload?\n"
        "5️⃣ How can I contact the authorities?\n\n"
        "👉 Please reply with the corresponding number (1-5).";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark theme
      appBar: AppBar(
        title: const Text(
          "Chatbot",
          style: TextStyle(color: Colors.white), // Make "Chatbot" text white
        ),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white), // Back button white
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isUser = message.containsKey("user");
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.blueAccent : Colors.grey[800], // Dark chat bubbles
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(10),
                        topRight: const Radius.circular(10),
                        bottomLeft: isUser ? const Radius.circular(10) : Radius.zero,
                        bottomRight: isUser ? Radius.zero : const Radius.circular(10),
                      ),
                    ),
                    child: Text(
                      isUser ? message["user"]! : message["bot"]!,
                      style: const TextStyle(
                        color: Colors.white, // White text for visibility
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Input Field
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.grey[900], // Dark input area
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.white), // White text input
                    decoration: InputDecoration(
                      hintText: _waitingForName ? "Enter your name..." : "Type a number (1-5)...",
                      hintStyle: TextStyle(color: Colors.grey[400]), // Light hint text
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.white), // White send button
                  onPressed: () {
                    _sendMessage(_controller.text.trim());
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
