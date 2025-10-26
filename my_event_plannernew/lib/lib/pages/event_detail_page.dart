import 'dart:io';
import 'package:flutter/material.dart';
import '../models/event.dart';
import 'package:video_player/video_player.dart';

class EventDetailPage extends StatefulWidget {
  final Event event;
  const EventDetailPage({super.key, required this.event});

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  VideoPlayerController? _videoController;

  @override
  void initState() {
    super.initState();
    if (widget.event.videoPath != null) {
      _videoController =
          VideoPlayerController.file(File(widget.event.videoPath!))
            ..initialize().then((_) {
              _videoController!.setLooping(true);
              _videoController!.play();
              setState(() {});
            });
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Event")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.event.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Kategori: ${widget.event.category}"),
            const SizedBox(height: 8),
            Text("Tanggal & Waktu: ${widget.event.dateTime}"),
            const SizedBox(height: 12),
            Text(
              widget.event.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),
            if (widget.event.imagePath != null)
              Image.file(
                File(widget.event.imagePath!),
                width: 250,
                height: 150,
                fit: BoxFit.cover,
              ),
            const SizedBox(height: 12),
            if (_videoController != null &&
                _videoController!.value.isInitialized)
              SizedBox(
                width: 250,
                height: 150,
                child: VideoPlayer(_videoController!),
              ),
          ],
        ),
      ),
    );
  }
}
