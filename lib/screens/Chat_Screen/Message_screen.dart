import 'dart:io';
import 'dart:math';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

class MessageScreen extends StatefulWidget {
  final String managerId;
  final String? managerName;
  final String? managerPhone;
  final String? managerImage;
  final bool isNetworkImage;

  const MessageScreen({
    super.key,
    required this.managerId,
    this.managerName,
    this.managerPhone,
    this.managerImage,
    this.isNetworkImage = false,
  });

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class ChatMessage {
  final String? text;
  final String? imagePath;
  final bool isMe;
  final DateTime timestamp;
  final MessageStatus status;
  final List<String>? quickReplies;

  ChatMessage({
    this.text,
    this.imagePath,
    required this.isMe,
    required this.timestamp,
    this.status = MessageStatus.sent,
    this.quickReplies,
  });
}

enum MessageStatus { sent, delivered, read }

class _MessageScreenState extends State<MessageScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _picker = ImagePicker();
  bool _isTyping = false;
  final _random = Random();
  final List<String> _commonQuestions = [
    "What are your business hours?",
    "How can I track my order?",
    "What's your return policy?",
    "Do you offer discounts?",
    "Where is my package?",
  ];

  // Keywords and corresponding auto-responses
  final Map<String, String> _autoResponses = {
    "hello": "Hello! How can I help you today?",
    "hi": "Hi there! What can I do for you?",
    "help": "I'd be happy to help. What do you need assistance with?",
    "hours": "Our business hours are 9 AM to 5 PM, Monday to Friday.",
    "track":
        "You can track your order using the tracking number sent to your email.",
    "order":
        "Please provide your order number so I can check the status for you.",
    "return":
        "We accept returns within 30 days of purchase. Please visit our returns page for more details.",
    "discount":
        "We currently have a 10% discount for first-time customers. Use code WELCOME10 at checkout.",
    "package":
        "Delivery usually takes 3-5 business days. Can I check your order number?",
    "thanks": "You're welcome! Is there anything else I can help with?",
    "thank": "My pleasure! Let me know if you need anything else.",
  };

  @override
  void initState() {
    super.initState();
    // Initial greeting
    _addSystemMessage(
      "Hello! I'm your virtual assistant. How can I help you today?",
      quickReplies: _commonQuestions,
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _addSystemMessage(String text, {List<String>? quickReplies}) {
    setState(() {
      _messages.add(
        ChatMessage(
          text: text,
          isMe: false,
          timestamp: DateTime.now(),
          quickReplies: quickReplies,
        ),
      );
    });
    _scrollToBottom();
  }

  Future<void> _makeCall() async {
    if (widget.managerPhone == null || widget.managerPhone!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No phone number available')),
      );
      return;
    }

    final Uri phoneUri = Uri(scheme: 'tel', path: widget.managerPhone);

    try {
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri);
      } else {
        throw 'Could not launch phone app';
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
      }
    }
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(
          text: text,
          isMe: true,
          timestamp: DateTime.now(),
          status: MessageStatus.delivered,
        ),
      );
      _messageController.clear();
    });

    _scrollToBottom();
    _processCustomerMessage(text);
  }

  void _sendQuickReply(String text) {
    _messageController.text = text;
    _sendMessage();
  }

  void _processCustomerMessage(String message) {
    // Simulate typing
    setState(() => _isTyping = true);
    _scrollToBottom();

    // Delay for realistic typing
    Future.delayed(Duration(seconds: 1 + _random.nextInt(3)), () {
      if (!mounted) return;

      setState(() => _isTyping = false);
      _generateAutoResponse(message.toLowerCase());
    });
  }

  void _generateAutoResponse(String message) {
    String? response;

    // Check for keywords
    for (var keyword in _autoResponses.keys) {
      if (message.contains(keyword)) {
        response = _autoResponses[keyword];
        break;
      }
    }

    // Default response if no keyword matched
    response ??=
        _random.nextBool()
            ? "I'll check that for you. Can you provide more details?"
            : "Thanks for your message. Let me look into that.";

    // Sometimes include quick replies
    List<String>? quickReplies;
    if (_random.nextDouble() > 0.7) {
      quickReplies = _commonQuestions.sublist(0, 3);
    }

    _addSystemMessage(response, quickReplies: quickReplies);
  }

  Future<void> _sendImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image == null || !mounted) return;

      setState(() {
        _messages.add(
          ChatMessage(
            imagePath: image.path,
            isMe: true,
            timestamp: DateTime.now(),
            status: MessageStatus.delivered,
          ),
        );
      });
      _scrollToBottom();

      // Auto-respond to images
      _processCustomerMessage("[image sent]");
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to pick image: ${e.toString()}')),
        );
      }
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _formatTime(DateTime time) {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildAvatar() {
    if (widget.managerImage == null || widget.managerImage!.isEmpty) {
      return CircleAvatar(radius: 16, child: Icon(Icons.person, size: 16));
    }

    return CircleAvatar(
      radius: 16,
      backgroundImage:
          widget.isNetworkImage
              ? NetworkImage(widget.managerImage!)
              : AssetImage(widget.managerImage!) as ImageProvider,
    );
  }

  Widget _buildStatusIcon(MessageStatus status) {
    switch (status) {
      case MessageStatus.sent:
        return const Icon(Icons.check, size: 16, color: Colors.grey);
      case MessageStatus.delivered:
        return const Icon(Icons.done_all, size: 16, color: Colors.grey);
      case MessageStatus.read:
        return const Icon(Icons.done_all, size: 16, color: Colors.blue);
    }
  }

  Widget _buildMessage(ChatMessage message) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment:
                message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              if (!message.isMe) _buildAvatar(),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment:
                      message.isMe
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color:
                            message.isMe
                                ? Theme.of(context).primaryColor
                                : Colors.grey[200],
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(12),
                          topRight: const Radius.circular(12),
                          bottomLeft: Radius.circular(message.isMe ? 12 : 0),
                          bottomRight: Radius.circular(message.isMe ? 0 : 12),
                        ),
                      ),
                      child:
                          message.imagePath != null
                              ? ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  File(message.imagePath!),
                                  width: 200,
                                  height: 200,
                                  fit: BoxFit.cover,
                                ),
                              )
                              : Text(
                                message.text ?? '',
                                style: TextStyle(
                                  color:
                                      message.isMe
                                          ? Colors.white
                                          : Colors.black,
                                ),
                              ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formatTime(message.timestamp),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        if (message.isMe) ...[
                          const SizedBox(width: 4),
                          _buildStatusIcon(message.status),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (message.quickReplies != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children:
                  message.quickReplies!
                      .map(
                        (reply) => ActionChip(
                          label: Text(reply),
                          onPressed: () => _sendQuickReply(reply),
                        ),
                      )
                      .toList(),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            _buildAvatar(),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.managerName ?? 'Customer Support'),
                if (_isTyping)
                  const Text(
                    'Typing...',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: _makeCall,
            tooltip: 'Call Support',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < _messages.length) {
                  return _buildMessage(_messages[index]);
                } else {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TypingIndicator(),
                    ),
                  );
                }
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.image),
                  onPressed: _sendImage,
                  tooltip: 'Send image',
                ),
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _sendMessage,
                  tooltip: 'Send message',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TypingIndicator extends StatefulWidget {
  const TypingIndicator({super.key});

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 4,
      end: 8,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedDot(animation: _animation, delay: 0),
        const SizedBox(width: 4),
        AnimatedDot(animation: _animation, delay: 200),
        const SizedBox(width: 4),
        AnimatedDot(animation: _animation, delay: 400),
      ],
    );
  }
}

class AnimatedDot extends StatelessWidget {
  final Animation<double> animation;
  final int delay;

  const AnimatedDot({super.key, required this.animation, required this.delay});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Container(
          width: animation.value,
          height: animation.value,
          decoration: BoxDecoration(
            color: Colors.grey[600],
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}
