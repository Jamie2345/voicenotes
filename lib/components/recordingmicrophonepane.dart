import 'package:flutter/material.dart';

class RecordingMicrophonePane extends StatelessWidget {
  const RecordingMicrophonePane({
    super.key,
    required this.stopRecordingPressed,
    required this.startRecordingPressed,
    required this.isRecording,
    this.lastRecordPath,
  });

  final VoidCallback stopRecordingPressed;
  final VoidCallback startRecordingPressed;
  final String? lastRecordPath;

  final bool isRecording;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color.fromARGB(100, 20, 20, 20),
      padding: EdgeInsets.fromLTRB(24, 24, 24, 96),
      child: Column(
        children: [
          (isRecording)
              ? Text("Microphone is being captured")
              : Text("Microphone is not being captured"),
          Row(
            children: [
              Text(lastRecordPath ?? ''),
              (isRecording)
                  ? IconButton(
                      onPressed: stopRecordingPressed,
                      icon: Icon(Icons.stop),
                      iconSize: 32,
                    )
                  : IconButton(
                      onPressed: startRecordingPressed,
                      icon: Icon(Icons.play_arrow),
                      iconSize: 32,
                    ),
            ],
          ),
        ],
      ),
    );
  }
}
