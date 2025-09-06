import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:image_picker/image_picker.dart';

class SmartSearchBar extends StatefulWidget {
  final Function(String) onSearch;
  final Function(XFile) onImageSearch;

  const SmartSearchBar({
    Key? key,
    required this.onSearch,
    required this.onImageSearch,
  }) : super(key: key);

  @override
  _SmartSearchBarState createState() => _SmartSearchBarState();
}

class _SmartSearchBarState extends State<SmartSearchBar> {
  final TextEditingController _controller = TextEditingController();
  late stt.SpeechToText _speech;
  bool _isListening = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          localeId: "hi-IN", // Change for Gujarati: "gu-IN"
          onResult: (val) {
            setState(() {
              _controller.text = val.recognizedWords;
            });
            widget.onSearch(val.recognizedWords);
          },
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      widget.onImageSearch(image);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              hintText: 'Search (type or speak in Hindi/other)',
            ),
            onSubmitted: widget.onSearch,
          ),
        ),
        IconButton(
          icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
          onPressed: _listen,
        ),
        IconButton(
          icon: const Icon(Icons.camera_alt),
          onPressed: _pickImage,
        ),
      ],
    );
  }
}
