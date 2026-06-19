import 'package:dars1/provider/play_pause_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PlayPause extends StatefulWidget {
  const PlayPause({super.key});

  @override
  State<PlayPause> createState() => _PlayPauseState();
}

class _PlayPauseState extends State<PlayPause> {
  bool isPlaying = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        spacing: 30,
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          Row(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              IconButton(
                onPressed: () {
                  context.read<PlayPauseProvider>().play();
                },
                icon: context.watch<PlayPauseProvider>().isPlaying
                    ? CircularProgressIndicator.adaptive()
                    : Icon(Icons.not_started_sharp, size: 50),
              ),
              IconButton(onPressed: () {
               context.read<PlayPauseProvider>().pause();
              }, icon: Icon(Icons.stop, size: 50)),
            ],
          ),
          Row(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
               IconButton(
                onPressed: () {
                  context.read<PlayPauseProvider>().play2();
                },
                icon: context.watch<PlayPauseProvider>().isPlaying2
                    ? CircularProgressIndicator.adaptive()
                    : Icon(Icons.not_started_sharp, size: 50),
              ),
              IconButton(onPressed: () {
               context.read<PlayPauseProvider>().pause2();
              }, icon: Icon(Icons.stop, size: 50)),
            ],
          ),
          Row(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
               IconButton(
                onPressed: () {
                  context.read<PlayPauseProvider>().play3();
                },
                icon: context.watch<PlayPauseProvider>().isPlaying3
                    ? CircularProgressIndicator.adaptive()
                    : Icon(Icons.not_started_sharp, size: 50),
              ),
              IconButton(onPressed: () {
               context.read<PlayPauseProvider>().pause3();
              }, icon: Icon(Icons.stop, size: 50)),
            ],
          ),
        ],
      ),
    );
  }
}
