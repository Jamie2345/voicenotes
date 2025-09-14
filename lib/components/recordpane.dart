import 'package:flutter/material.dart';
import 'dart:io' show Platform;

class RecordPane extends StatelessWidget {
  const RecordPane({
    super.key,
    required this.onRecordVoicePressed,
    required this.onRecordDesktopPressed,
  });

  final VoidCallback onRecordVoicePressed;
  final VoidCallback onRecordDesktopPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
          key: const ValueKey("rec-open"),
          color: Color.fromARGB(100, 20, 20, 20),
          padding: EdgeInsets.fromLTRB(24, 24, 24, 96),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 100,
              children: [
                TextButton(
                  onPressed: onRecordVoicePressed,
                  
                  style: TextButton.styleFrom(
                    splashFactory: NoSplash.splashFactory,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 16,
                      children: [
                        Icon(Icons.mic, size: 48),
                        Text(
                          "Capture Voice Note",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                if (Platform.isWindows)
                  TextButton(
                    onPressed: onRecordDesktopPressed,
                    style: TextButton.styleFrom(
                      splashFactory: NoSplash.splashFactory,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsetsGeometry.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 16,
                        children: [
                          Icon(Icons.desktop_mac, size: 48),
                          Text(
                            "Capture Mic + Desktop Audio",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
  }
}