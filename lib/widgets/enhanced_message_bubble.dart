import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/message_model.dart';
import 'package:intl/intl.dart';

class EnhancedMessageBubble extends StatefulWidget {
  final MessageModel message;
  final bool isMe;

  const EnhancedMessageBubble({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  State<EnhancedMessageBubble> createState() => _EnhancedMessageBubbleState();
}

class _EnhancedMessageBubbleState extends State<EnhancedMessageBubble> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return DateFormat('dd/MM HH:mm').format(timestamp);
    } else {
      return DateFormat('HH:mm').format(timestamp);
    }
  }

  Future<void> _playAudio() async {
    if (_isPlaying) {
      await _audioPlayer.stop();
      setState(() {
        _isPlaying = false;
      });
    } else {
      await _audioPlayer.play(UrlSource(widget.message.mediaUrl!));
      setState(() {
        _isPlaying = true;
      });

      _audioPlayer.onPlayerComplete.listen((event) {
        setState(() {
          _isPlaying = false;
        });
      });
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Widget _buildMessageContent() {
    switch (widget.message.type) {
      case MessageType.image:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.message.mediaUrl!,
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 200,
                    height: 200,
                    color: Colors.grey[800],
                    child: const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF00FF7F),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (widget.message.message.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                widget.message.message,
                style: TextStyle(
                  color: widget.isMe ? Colors.black : Colors.white,
                  fontSize: 14,
                ),
              ),
            ],
          ],
        );

      case MessageType.voice:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: widget.isMe
                    ? Colors.black.withOpacity(0.2)
                    : const Color(0xFF00FF7F).withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(
                  _isPlaying ? Icons.pause : Icons.play_arrow,
                  color: widget.isMe ? Colors.black : const Color(0xFF00FF7F),
                ),
                onPressed: _playAudio,
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.mic,
                      size: 16,
                      color: widget.isMe ? Colors.black54 : Colors.white54,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${widget.message.audioDuration ?? 0}s',
                      style: TextStyle(
                        color: widget.isMe ? Colors.black : Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Messaggio vocale',
                  style: TextStyle(
                    color: widget.isMe ? Colors.black54 : Colors.white54,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        );

      case MessageType.text:
      default:
        return Text(
          widget.message.message,
          style: TextStyle(
            color: widget.isMe ? Colors.black : Colors.white,
            fontSize: 14,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: widget.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        decoration: BoxDecoration(
          color: widget.isMe
              ? const Color(0xFF00FF7F)
              : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: widget.isMe
                ? const Color(0xFF00FF7F)
                : const Color(0xFF00FF7F).withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.isMe
                  ? const Color(0xFF00FF7F).withOpacity(0.3)
                  : Colors.transparent,
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: widget.isMe
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Text(
              '${widget.message.sender} (${widget.message.country})',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: widget.isMe ? Colors.black : const Color(0xFF00FF7F),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            _buildMessageContent(),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _formatTimestamp(widget.message.timestamp),
                  style: TextStyle(
                    color: widget.isMe ? Colors.black54 : Colors.white54,
                    fontSize: 10,
                  ),
                ),
                if (widget.isMe && widget.message.isRead == true) ...[
                  const SizedBox(width: 4),
                  const Icon(Icons.done_all, size: 14, color: Colors.blue),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

