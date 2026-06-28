import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class MusicTherapyPage extends StatefulWidget {
  @override
  _MusicTherapyPageState createState() => _MusicTherapyPageState();
}

class _MusicTherapyPageState extends State<MusicTherapyPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  String currentTrack = 'Relaxing Ocean';
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  final List<Map<String, String>> _playlist = [
    {'title': 'Relaxing Ocean', 'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3'},
    {'title': 'Calm Piano', 'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3'},
    {'title': 'Soft Rain', 'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3'},
  ];

  void _playPauseMusic(String url) async {
    if (isPlaying) {
      await _audioPlayer.pause();
    } else {
      await _audioPlayer.play(UrlSource(url));
    }
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  @override
  void initState() {
    super.initState();
    _audioPlayer.onDurationChanged.listen((d) {
      setState(() => _duration = d);
    });
    _audioPlayer.onPositionChanged.listen((p) {
      setState(() => _position = p);
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Music Therapy')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('Now Playing: $currentTrack', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Slider(
              value: _position.inSeconds.toDouble(),
              max: _duration.inSeconds.toDouble(),
              onChanged: (value) async {
                await _audioPlayer.seek(Duration(seconds: value.toInt()));
              },
            ),
            Text('${_position.inMinutes}:${_position.inSeconds % 60} / ${_duration.inMinutes}:${_duration.inSeconds % 60}'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _playPauseMusic(_playlist.first['url']!),
              child: Text(isPlaying ? 'Pause' : 'Play'),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _playlist.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_playlist[index]['title']!),
                    onTap: () {
                      setState(() {
                        currentTrack = _playlist[index]['title']!;
                      });
                      _playPauseMusic(_playlist[index]['url']!);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
