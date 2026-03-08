import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

class AvatarWidget extends StatefulWidget {
  final String avatarPath;
  final double size;
  final VoidCallback onTap;

  const AvatarWidget({
    Key? key,
    required this.avatarPath,
    this.size = 100,
    required this.onTap,
  }) : super(key: key);

  @override
  _AvatarWidgetState createState() => _AvatarWidgetState();
}

class _AvatarWidgetState extends State<AvatarWidget> {
  Artboard? _artboard;

  @override
  void initState() {
    super.initState();
    _loadRiveFile();
  }

  void _loadRiveFile() async {
    try {
      final data = await DefaultAssetBundle.of(context).load(widget.avatarPath);
      final file = RiveFile.import(data);
      setState(() {
        _artboard = file.mainArtboard;
      });
    } catch (e) {
      print('Error loading Rive file: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.cyan.withOpacity(0.5),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: _artboard != null
            ? Rive(artboard: _artboard!)
            : CircularProgressIndicator(color: Colors.cyan),
      ),
    );
  }
}
