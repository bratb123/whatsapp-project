import 'package:flutter/material.dart';
import '../chat_summary_widget.dart';
import '../models/chat_data_model.dart';
import 'chat_details_screen.dart';

class ChatsScreen extends StatelessWidget {
  ChatsScreen({super.key});

  final List<ChatDataModel> chatList = [
    ChatDataModel(
      name: "Ahmed",
      imagePath: "assets/images/image_1.jpg",
      time: "2:30",
      lastMessage: "السلام عليكم",
      mssgCount: 2,
    ),
    ChatDataModel(
      name: "Saeed",
      imagePath: "assets/images/image_2.jpg",
      time: "3:15",
      lastMessage: "كيف حالك؟",
      mssgCount: 1,
    ),
    ChatDataModel(
      name: "Ali",
      imagePath: "assets/images/image_3.jpg",
      time: "4:20",
      lastMessage: "تمام الحمد لله",
      mssgCount: 4,
    ),
    ChatDataModel(
      name: "Khalid",
      imagePath: "assets/images/image_4.jpg",
      time: "5:00",
      lastMessage: "وينك؟",
      mssgCount: 3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: chatList.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChatDetailsScreen(
                  chatData: chatList[index],
                ),
              ),
            );
          },
          child: ChatSummaryWidget(
            name: chatList[index].name,
            imagePath: chatList[index].imagePath,
            lastMessage: chatList[index].lastMessage,
            time: chatList[index].time,
            mssgCount: chatList[index].mssgCount,
          ),
        );
      },
    );
  }
}
