import 'package:flutter/material.dart';

void main() {
  runApp(const WhatsAppClone());
}

class WhatsAppClone extends StatelessWidget {
  const WhatsAppClone({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WhatsApp Clone',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B141A), // WhatsApp Dark BG
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF202C33), // WhatsApp Header
          foregroundColor: Color(0xFFE9EDEF),
        ),
        // Yahan TabBarTheme ki jagah TabBarThemeData kar diya gaya hai
        tabBarTheme: const TabBarThemeData(
          labelColor: Color(0xFF00A884), // WhatsApp Green
          unselectedLabelColor: Color(0xFF8696A0),
          indicatorColor: Color(0xFF00A884),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF00A884),
          foregroundColor: Colors.black,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'WhatsApp',
            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00A884)),
          ),
          actions: const [
            Icon(Icons.camera_alt_outlined),
            SizedBox(width: 20),
            Icon(Icons.more_vert),
            SizedBox(width: 10),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Chats'),
              Tab(text: 'Status'),
              Tab(text: 'Calls'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ChatList(),
            Center(child: Text("Status Screen")),
            Center(child: Text("Calls Screen")),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.chat),
        ),
      ),
    );
  }
}

class ChatList extends StatelessWidget {
  const ChatList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ChatTile(name: 'Ali Khan', message: 'Bhai kahan ho?', time: '10:30 AM', unread: 2),
        ChatTile(name: 'Hamza', message: 'Meeting 5 baje hai.', time: '9:15 AM', unread: 0),
        ChatTile(name: 'Fatima', message: 'Photo bhej dena.', time: 'Yesterday', unread: 1),
        ChatTile(name: 'Family Group', message: 'Ammi: Khana kha liya?', time: 'Yesterday', unread: 0),
        ChatTile(name: 'Office Group', message: 'Boss: Kal chutti hai.', time: 'Yesterday', unread: 5),
      ],
    );
  }
}

class ChatTile extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final int unread;

  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.unread,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey[700],
        child: Text(name[0], style: const TextStyle(color: Colors.white)),
      ),
      title: Text(
        name,
        style: const TextStyle(color: Color(0xFFE9EDEF), fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        message,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: unread > 0 ? const Color(0xFFE9EDEF) : const Color(0xFF8696A0)),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            time,
            style: TextStyle(
              color: unread > 0 ? const Color(0xFF00A884) : const Color(0xFF8696A0),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 5),
          if (unread > 0)
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Color(0xFF00A884),
                shape: BoxShape.circle,
              ),
              child: Text(
                unread.toString(),
                style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
    );
  }
}
