import 'package:flutter/material.dart';
import 'app_colors.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final TextEditingController _textController = TextEditingController();
  bool _isListening = false;

  final List<_ChatMessage> _messages = [
    _ChatMessage(
      text: "Namaste! Ask me anything about your crops, weather, "
          "or government schemes. You can type or tap the mic to speak.",
      isUser: false,
    ),
  ];

  void _toggleListening() {
    setState(() => _isListening = !_isListening);

    // TODO: Wire up real speech-to-text here (e.g. speech_to_text package)
    // and call your AI backend with the transcribed text.
    if (!_isListening) return;

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        _isListening = false;
        _messages.add(_ChatMessage(
          text: "How do I control aphids on my chilli crop?",
          isUser: true,
        ));
        _messages.add(_ChatMessage(
          text: "Spray neem oil solution (5ml per litre of water) early "
              "morning or evening. Repeat every 7 days. Avoid spraying "
              "during flowering hours to protect pollinators.",
          isUser: false,
        ));
      });
    });
  }

  void _sendText() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _textController.clear();
      // TODO: Replace with real AI backend call.
      _messages.add(_ChatMessage(
        text: "Got it — let me look into that for you.",
        isUser: false,
      ));
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgLight,
      appBar: AppBar(
        backgroundColor: kBgLight,
        elevation: 0,
        foregroundColor: kTextDark,
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: kTintClay,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(child: Text("🤖", style: TextStyle(fontSize: 16))),
            ),
            const SizedBox(width: 10),
            const Text(
              "AI Assistant",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              itemCount: _messages.length,
              itemBuilder: (context, index) =>
                  _MessageBubble(message: _messages[index]),
            ),
          ),

          if (_isListening) _ListeningIndicator(),

          Container(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
            decoration: BoxDecoration(
              color: kBgLight,
              border: Border(top: BorderSide(color: kLine)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: kLine, width: 1.6),
                    ),
                    child: TextField(
                      controller: _textController,
                      decoration: const InputDecoration(
                        hintText: "Type your question...",
                        border: InputBorder.none,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      ),
                      onSubmitted: (_) => _sendText(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                GestureDetector(
                  onTap: _toggleListening,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: _isListening ? kPrimaryGreenDark : kPrimaryGreen,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: kPrimaryGreen.withValues(alpha: 0.35),
                          blurRadius: _isListening ? 16 : 8,
                          spreadRadius: _isListening ? 4 : 0,
                        ),
                      ],
                    ),
                    child: Icon(
                      _isListening ? Icons.mic : Icons.mic_none,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;
  _ChatMessage({required this.text, required this.isUser});
}

class _MessageBubble extends StatelessWidget {
  final _ChatMessage message;
  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
          message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        decoration: BoxDecoration(
          color: message.isUser ? kPrimaryGreenDark : Colors.white,
          borderRadius: BorderRadius.circular(18).copyWith(
            bottomRight: message.isUser
                ? const Radius.circular(4)
                : const Radius.circular(18),
            bottomLeft: message.isUser
                ? const Radius.circular(18)
                : const Radius.circular(4),
          ),
          border: message.isUser ? null : Border.all(color: kLine, width: 1.2),
        ),
        child: Text(
          message.text,
          style: TextStyle(
            fontSize: 14.5,
            height: 1.4,
            color: message.isUser ? Colors.white : kTextDark,
          ),
        ),
      ),
    );
  }
}

class _ListeningIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: kPrimaryGreen,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "Listening...",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: kPrimaryGreenDark,
            ),
          ),
        ],
      ),
    );
  }
}
