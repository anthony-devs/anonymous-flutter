import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controller/messages_operations.dart';
import 'message_detail.dart';

class MessagesListPage extends StatelessWidget {
  final List<Message> messages;
  //Function onRefresh;

  MessagesListPage({super.key, required this.messages});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Messages',
          style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: messages.isEmpty
          ? Center(
              child: Text(
                'No messages yet',
                style: GoogleFonts.spaceGrotesk(),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final msg = messages[index];
          
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MessageDetailPage(message: msg),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _preview(msg.content),
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _formatTime(msg.timestamp),
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 11,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  String _preview(String text) {
    return text.length > 60 ? '${text.substring(0, 60)}…' : text;
  }

  String _formatTime(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}
