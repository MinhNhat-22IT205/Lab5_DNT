import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Xylophone',
      home: const XylophonePage(),
    );
  }
}

class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key});

  @override
  State<XylophonePage> createState() => _XylophonePageState();
}

class _XylophonePageState extends State<XylophonePage> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Danh sách các màu và file âm thanh tương ứng
  final List<XylophoneKey> _keys = [
    XylophoneKey(color: Colors.red, soundFile: 'note1.wav'),
    XylophoneKey(color: Colors.orange, soundFile: 'note2.wav'),
    XylophoneKey(color: Colors.yellow, soundFile: 'note3.wav'),
    XylophoneKey(color: Colors.green, soundFile: 'note4.wav'),
    XylophoneKey(color: Colors.teal, soundFile: 'note5.wav'),
    XylophoneKey(color: Colors.blue, soundFile: 'note6.wav'),
    XylophoneKey(color: Colors.purple, soundFile: 'note7.wav'),
  ];

  Future<void> _playSound(String soundFile) async {
    try {
      await _audioPlayer.play(AssetSource('sounds/$soundFile'));
    } catch (e) {
      debugPrint('Error playing sound: $e');
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('XYLOPHONE'),
        centerTitle: true,
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: _keys.map((key) {
          return Expanded(
            child: _XylophoneKeyWidget(
              color: key.color,
              onTap: () => _playSound(key.soundFile),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class XylophoneKey {
  final Color color;
  final String soundFile;

  XylophoneKey({required this.color, required this.soundFile});
}

class _XylophoneKeyWidget extends StatefulWidget {
  final Color color;
  final VoidCallback onTap;

  const _XylophoneKeyWidget({
    required this.color,
    required this.onTap,
  });

  @override
  State<_XylophoneKeyWidget> createState() => _XylophoneKeyWidgetState();
}

class _XylophoneKeyWidgetState extends State<_XylophoneKeyWidget>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    setState(() {
      _isPressed = true;
    });
    _controller.forward();
    widget.onTap();
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() {
      _isPressed = false;
    });
    _controller.reverse();
  }

  void _handleTapCancel() {
    setState(() {
      _isPressed = false;
    });
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
          decoration: BoxDecoration(
            color: _isPressed
                ? widget.color.withOpacity(0.8)
                : widget.color,
            borderRadius: BorderRadius.circular(8.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              '',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
