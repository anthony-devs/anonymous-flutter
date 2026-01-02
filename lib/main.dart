import 'dart:async';
import 'package:anonymous_app/home.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'auth/model/auth.dart';
import 'package:anonymous_app/auth/view/login.dart';
import 'messages/controller/messages_operations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Anonymous',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.spaceGroteskTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      home: const Root(),
    );
  }
}

// ------------------- ROOT WIDGET -------------------
class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  bool _loading = true;
  bool _isAuthenticated = false;
  List<Message> _messages = [];

  Timer? _pollingTimer;

  @override
  void initState() {
    super.initState();
    _initApp();
  }

  Future<void> _initApp() async {
    try {
      _isAuthenticated = await isAuthenticated();

      if (_isAuthenticated) {
        await _fetchMessages();

        // 🔁 Start polling every 5 seconds
        _pollingTimer = Timer.periodic(
          const Duration(seconds: 5),
          (_) => _fetchMessages(),
        );
      }
    } catch (e) {
      debugPrint('Init error: $e');
      _isAuthenticated = false;
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _fetchMessages() async {
    try {
      final newMessages = await Message.fetchMessages();

      if (mounted && newMessages.length != _messages.length) {
        setState(() {
          _messages = newMessages;
        });
      }
    } catch (e) {
      debugPrint('Polling error: $e');
    }
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_isAuthenticated) {
      return Home(messagesCount: _messages.length, messages: _messages);
    } else {
      return const Login();
    }
  }
}
