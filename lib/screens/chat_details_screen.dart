import 'package:flutter/material.dart';
import 'package:whats_app_clone/models/chat_data_model.dart';

class ChatDetailsScreen extends StatefulWidget {
  const ChatDetailsScreen({super.key, required this.chatData});
  final ChatDataModel chatData;

  @override
  State<ChatDetailsScreen> createState() => _ChatDetailsScreenState();
}

class _ChatDetailsScreenState extends State<ChatDetailsScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool isDarkMode = true;
  bool isTyping = false;

  List<Map<String, dynamic>> messages = [];

  @override
  void initState() {
    super.initState();

    // 💬 رسائل البداية
    messages = [
      {"text": "مرحبا 👋", "isMe": false},
      {"text": "كيف حالك؟", "isMe": false},
    ];
  }

  // ================= SEND =================
  void sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      messages.add({
        "text": _controller.text,
        "isMe": true,
        "status": 3, // 🔵 صحين أزرق مباشرة
      });

      _controller.clear();
      isTyping = false;
    });

    _scrollBottom();
    _autoReply();
  }

  // ================= AUTO REPLY =================
  void _autoReply() {
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;

      setState(() {
        messages.add({
          "text": "تمام 👍",
          "isMe": false,
        });
      });

      _scrollBottom();
    });
  }

  void _scrollBottom() {
    Future.delayed(const Duration(milliseconds: 200), () {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(
          _scrollController.position.maxScrollExtent,
        );
      }
    });
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          isDarkMode ? const Color(0xFF0B141A) : const Color(0xFFECE5DD),

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF1F2C34) : Colors.green,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(widget.chatData.imagePath),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chatData.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  isTyping ? "يكتب الآن..." : "online",
                  style: TextStyle(
                    color: isDarkMode ? Colors.greenAccent : Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          // 📞 اتصال
          const Icon(Icons.call, color: Colors.white),
          const SizedBox(width: 10),

          // 🎥 فيديو
          const Icon(Icons.videocam, color: Colors.white),
          const SizedBox(width: 10),

          // 🌙☀️ تبديل الوضع
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() {
                isDarkMode = !isDarkMode;
              });
            },
          ),

          const Icon(Icons.more_vert, color: Colors.white),
          const SizedBox(width: 10),
        ],
      ),

      // ================= BODY =================
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    isDarkMode
                        ? "assets/images/image_5.jpg"
                        : "assets/images/image_6.jpg",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: ListView.builder(
                controller: _scrollController,
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];

                  return Align(
                    alignment: msg["isMe"]
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.all(6),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: msg["isMe"]
                            ? const Color(0xFFDCF8C6)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            msg["text"],
                            style: const TextStyle(
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (msg["isMe"])
                            Icon(
                              Icons.done_all,
                              size: 16,
                              color: msg["status"] == 3
                                  ? Colors.blue // 🔵 seen
                                  : Colors.grey,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // ================= INPUT =================
          Container(
            padding: const EdgeInsets.all(8),
            color: isDarkMode ? const Color(0xFF1F2C34) : Colors.white,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.attach_file),
                  color: Colors.grey,
                  onPressed: () {},
                ),

                IconButton(
                  icon: const Icon(Icons.camera_alt),
                  color: Colors.grey,
                  onPressed: () {},
                ),

                IconButton(
                  icon: const Icon(Icons.mic),
                  color: Colors.green,
                  onPressed: () {},
                ),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? Colors.grey.shade900
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      controller: _controller,
                      onChanged: (v) {
                        setState(() {
                          isTyping = v.trim().isNotEmpty;
                        });
                      },
                      style: TextStyle(
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                      decoration: const InputDecoration(
                        hintText: "اكتب رسالة...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 6),

                // 📩 زر الإرسال يظهر فقط عند الكتابة
                if (isTyping)
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: sendMessage,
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
