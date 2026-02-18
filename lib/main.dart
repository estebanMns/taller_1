import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: AudioPlayerScreen()));

class AudioPlayerScreen extends StatefulWidget {
  const AudioPlayerScreen({super.key});

  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  // 1. Definición del Estado
  bool _isPlaying = false;
  double _currentProgress = 0.0; // Rango de 0.0 a 1.0
  Timer? _timer;

  // 2. Lógica de Control de Estado
  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });

    if (_isPlaying) {
      _startProgress();
    } else {
      _timer?.cancel();
    }
  }

  void _startProgress() {
    // Simulamos el avance de una canción
    _timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      setState(() {
        if (_currentProgress < 1.0) {
          _currentProgress += 0.01;
        } else {
          _isPlaying = false;
          _currentProgress = 0.0;
          _timer?.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Limpieza de recursos (Práctica de Ingeniería)
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Reproductor Local'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Arte de álbum dinámico (escala según el estado)
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                height: _isPlaying ? 240 : 200,
                width: _isPlaying ? 240 : 200,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: _isPlaying 
                    ? [BoxShadow(color: Colors.blue.withOpacity(0.5), blurRadius: 20)] 
                    : [],
                ),
                child: const Icon(Icons.music_note, size: 80, color: Colors.white),
              ),
              const SizedBox(height: 50),
              
              // Barra de progreso vinculada al estado _currentProgress
              LinearProgressIndicator(
                value: _currentProgress,
                backgroundColor: Colors.white12,
                color: Colors.blueAccent,
              ),
              const SizedBox(height: 10),
              Text(
                "${(_currentProgress * 100).toInt()}% completado",
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 40),
              
              // Botón de acción principal
              FloatingActionButton.large(
                onPressed: _togglePlayPause,
                backgroundColor: Colors.blueAccent,
                child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
              ),
            ],
          ),
        ),
      ),
    );
  }
}