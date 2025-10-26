import 'package:flutter/material.dart';
import 'dart:io';
import '../services/media_service.dart';

class EnhancedChatInput extends StatefulWidget {
  final Function(String) onSendText;
  final Function(File) onSendImage;
  final Function(File, int) onSendVoice;

  const EnhancedChatInput({
    super.key,
    required this.onSendText,
    required this.onSendImage,
    required this.onSendVoice,
  });

  @override
  State<EnhancedChatInput> createState() => _EnhancedChatInputState();
}

class _EnhancedChatInputState extends State<EnhancedChatInput> {
  final TextEditingController _controller = TextEditingController();
  final MediaService _mediaService = MediaService();
  bool _isRecording = false;
  int _recordingSeconds = 0;

  void _handleSendMessage() {
    if (_controller.text.trim().isNotEmpty) {
      widget.onSendText(_controller.text.trim());
      _controller.clear();
    }
  }

  Future<void> _handlePickImage() async {
    final File? image = await _mediaService.pickImage();
    if (image != null) {
      widget.onSendImage(image);
    }
  }

  Future<void> _handleTakePhoto() async {
    final File? photo = await _mediaService.takePhoto();
    if (photo != null) {
      widget.onSendImage(photo);
    }
  }

  void _showImageOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                  color: Color(0xFF00FF7F),
                ),
                title: const Text(
                  'Galleria',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _handlePickImage();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Color(0xFF00FF7F)),
                title: const Text(
                  'Fotocamera',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _handleTakePhoto();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _startRecording() async {
    final file = await _mediaService.recordVoiceMessage();
    if (file != null) {
      setState(() {
        _isRecording = true;
        _recordingSeconds = 0;
      });

      // Timer per durata
      Future.doWhile(() async {
        await Future.delayed(const Duration(seconds: 1));
        if (_isRecording) {
          setState(() {
            _recordingSeconds++;
          });
          return true;
        }
        return false;
      });
    }
  }

  Future<void> _stopRecording() async {
    final path = await _mediaService.stopRecording();
    setState(() {
      _isRecording = false;
    });

    if (path != null) {
      widget.onSendVoice(File(path), _recordingSeconds);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        border: Border(
          top: BorderSide(
            color: const Color(0xFF00FF7F).withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Pulsante Immagine
          IconButton(
            icon: const Icon(Icons.image, color: Color(0xFF00FF7F)),
            onPressed: _showImageOptions,
          ),

          // Campo testo
          Expanded(
            child: TextField(
              controller: _controller,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: _isRecording
                    ? 'Registrazione...'
                    : 'Scrivi un messaggio...',
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF2A2A2A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
              ),
              onSubmitted: (_) => _handleSendMessage(),
            ),
          ),

          const SizedBox(width: 8),

          // Pulsante Voice/Send
          if (_isRecording)
            Container(
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withOpacity(0.5),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: IconButton(
                icon: Text(
                  _recordingSeconds.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: _stopRecording,
              ),
            )
          else if (_controller.text.trim().isEmpty)
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF00FF7F),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00FF7F).withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.mic, color: Colors.black),
                onPressed: _startRecording,
              ),
            )
          else
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF00FF7F),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00FF7F).withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.black),
                onPressed: _handleSendMessage,
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

