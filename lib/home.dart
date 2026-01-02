import 'package:anonymous_app/auth/model/auth.dart';
import 'package:anonymous_app/main.dart';
import 'package:anonymous_app/messages/controller/messages_operations.dart';
import 'package:anonymous_app/messages/view/messages.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  int messagesCount;
  List<Message> messages;
  Home({super.key, required this.messagesCount, required this.messages});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 48.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [

            SizedBox(height: 64),
            
            //Icons
            Container(
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () async{
                      // Handle back button tap
                      await logout(). then((_) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => Root(),
                          ),
                        );
                      });
                      
                    },
                    child: Icon(Icons.logout, size: 24),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => MessagesListPage(messages: widget.messages),
    ),
  );
},
                    child: Icon(Icons.mail_outline, size: 24),
                  ),
                ],
              ),
            ),

            SizedBox(height: 148), 
            
            Text("You Have", style: GoogleFonts.spaceGrotesk(fontSize: 16),),
            SizedBox(height: 8),
            Text(widget.messagesCount.toString(), style: GoogleFonts.spaceGrotesk(fontSize: 64, fontWeight: FontWeight.bold),),
            Text("Anonymous Messages", style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w600),),
            SizedBox(height: 24),
            GestureDetector(
              onTap: (){

              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                decoration: BoxDecoration(
                  border: BoxBorder.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "Share Link",
                  style: GoogleFonts.spaceGrotesk(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ),

            Spacer()
        
          ],
        ),
      ),
    );
  }
}