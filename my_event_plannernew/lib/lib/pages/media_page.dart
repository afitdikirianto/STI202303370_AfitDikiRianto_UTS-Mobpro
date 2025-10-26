import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';

class MediaPage extends StatefulWidget {
  const MediaPage({super.key});

  @override
  State<MediaPage> createState() => _MediaPageState();
}

class _MediaPageState extends State<MediaPage> {
  CameraController? _cameraController;
  Future<void>? _initCameraFuture;
  VideoPlayerController? _videoController;
  XFile? _capturedPhoto;
  XFile? _recordedVideo;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    final camera = cameras.first;
    _cameraController = CameraController(camera, ResolutionPreset.medium);
    _initCameraFuture = _cameraController!.initialize();
    setState(() {});
  }

  Future<void> _takePhoto() async {
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      _capturedPhoto = await _cameraController!.takePicture();
      setState(() {});
    }
  }

  Future<void> _recordVideo() async {
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      await _cameraController!.startVideoRecording();
      await Future.delayed(const Duration(seconds: 5));
      _recordedVideo = await _cameraController!.stopVideoRecording();
      _videoController = VideoPlayerController.file(File(_recordedVideo!.path))
        ..initialize().then((_) {
          _videoController!.setLooping(true);
          _videoController!.play();
          setState(() {});
        });
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text("Camera Preview"),
          const SizedBox(height: 10),
          _cameraController == null
              ? const CircularProgressIndicator()
              : FutureBuilder(
                  future: _initCameraFuture,
                  builder: (_, snap) {
                    if (snap.connectionState == ConnectionState.done) {
                      return SizedBox(
                        width: 250,
                        height: 200,
                        child: CameraPreview(_cameraController!),
                      );
                    } else {
                      return const CircularProgressIndicator();
                    }
                  },
                ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _takePhoto,
            child: const Text("Ambil Foto"),
          ),
          ElevatedButton(
            onPressed: _recordVideo,
            child: const Text("Rekam Video 5 detik"),
          ),
          const SizedBox(height: 10),
          if (_capturedPhoto != null)
            Image.file(
              File(_capturedPhoto!.path),
              width: 200,
              height: 150,
              fit: BoxFit.cover,
            ),
          if (_videoController != null && _videoController!.value.isInitialized)
            SizedBox(
              width: 250,
              height: 150,
              child: VideoPlayer(_videoController!),
            ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, {
                'photo': _capturedPhoto?.path,
                'video': _recordedVideo?.path,
              });
            },
            child: const Text("Selesai"),
          ),
        ],
      ),
    );
  }
}
