import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mindtrack/UploadReport.dart';
import 'package:mindtrack/reportscreen.dart';
import 'package:mindtrack/Report.dart';

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<String> _questions = [];
  int _currentQuestionIndex = 0;
  bool isBotTyping = false;
  String _currentTypingText = "";
  String _finalTypingText = "";
  int _typingIndex = 0;

  @override
  void initState() {
    super.initState();
    _fetchQuestionsFromFirestore();
    _startAutomatedConversation();
  }

  void _fetchQuestionsFromFirestore() async {
    try {
      final querySnapshot = await _firestore.collection('questions').get();
      if (querySnapshot.docs.isNotEmpty) {
        final docSnapshot = querySnapshot.docs.first;
        setState(() {
          _questions = List.generate(26, (index) {
            return docSnapshot.data()?['q${index + 1}'] as String;
          });
        });
      }
    } catch (e) {
      print("Error fetching questions: $e");
    }
  }

  void _startAutomatedConversation() {
    _messages.add({
      "text": "Hello! I'm here to help with your mental health assessment. Let's start.",
      "isUser": false,
    });

    Future.delayed(Duration(seconds: 2), () {
      _askNextQuestion();
    });
  }

  void _askNextQuestion() {
    if (_currentQuestionIndex < _questions.length) {
      setState(() {
        _finalTypingText = _questions[_currentQuestionIndex];
        _currentTypingText = "";
        _typingIndex = 0;
        isBotTyping = true;
      });
      _startTypingEffect();
      _currentQuestionIndex++;
    } else {
      Navigator.pop(context);
      UploadReport().upload();
    }
  }

  void _startTypingEffect() {
    const duration = Duration(milliseconds: 20);
    Future.doWhile(() async {
      await Future.delayed(duration);
      if (_typingIndex < _finalTypingText.length) {
        setState(() {
          _currentTypingText += _finalTypingText[_typingIndex];
          _typingIndex++;
        });
        return true;
      } else {
        setState(() {
          isBotTyping = false;
          _messages.add({
            "text": _finalTypingText,
            "isUser": false,
          });
        });
        return false;
      }
    });
  }

  void _sendMessage() {
    String userResponse = _messageController.text.trim().toLowerCase();
    List<String> validResponses = ["yes", "no", "very low", "moderate", "high"];

    if (validResponses.contains(userResponse)) {
      Report().count(userResponse);
      setState(() {
        _messages.add({
          "text": userResponse,
          "isUser": true,
        });
      });
      _messageController.clear();
      _askNextQuestion();
    } else {
      setState(() {
        _messages.add({
          "text": "Please give a correct response (yes, no, very low, moderate, high).",
          "isUser": false,
        });
      });
    }
  }

  Widget _buildMessageBubble(String text, bool isUser) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 6, horizontal: 14),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isUser ? Colors.blueAccent : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(2, 2),
            )
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isUser ? Colors.white : Colors.black87,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 6, horizontal: 14),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          _currentTypingText,
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FB),
      appBar: AppBar(
        title: Text("MindTrack"),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                reverse: true,
                padding: EdgeInsets.symmetric(vertical: 10),
                itemCount: _messages.length + (isBotTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (isBotTyping && index == 0) {
                    return _buildTypingIndicator();
                  }
                  final message = _messages[_messages.length - 1 - (index - (isBotTyping ? 1 : 0))];
                  return _buildMessageBubble(message['text'], message['isUser']);
                },
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: TextStyle(color: Colors.black87),
                      decoration: InputDecoration(
                        hintText: "Type your message...",
                        hintStyle: TextStyle(color: Colors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        fillColor: Colors.grey.shade200,
                        filled: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
