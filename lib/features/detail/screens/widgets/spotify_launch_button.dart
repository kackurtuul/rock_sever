import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SpotifyLaunchButton extends StatelessWidget {
  final String spotifyUrl;

  const SpotifyLaunchButton({super.key, required this.spotifyUrl});

  Future<void> _open() async {
    final uri = Uri.parse(spotifyUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: _open,
      icon: const Icon(Icons.play_arrow),
      label: const Text("Spotify'da Aç"),
    );
  }
}
