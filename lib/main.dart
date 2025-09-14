import 'dart:io';
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'components/sidebar.dart';
import 'components/recordpane.dart';
import 'components/recordingmicrophonepane.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A181B),
          brightness: Brightness.dark,
        ),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final record = AudioRecorder();

  bool isRecording = false;
  bool _recordPaneOpen = false;
  bool _recordingMicPaneOpen = false;

  String _lastPath = "";
  //bool _recordingAudio = false;
  //bool _capturingAudioPageOpen = false;

  @override
  Widget build(BuildContext context) {
    mainPageSelector() {
      if (_recordPaneOpen) {
        return RecordPane(
          onRecordVoicePressed: setRecordingVoicePane,
          onRecordDesktopPressed: onRecordDesktopPressed,
        );
      } else if (_recordingMicPaneOpen) {
        return RecordingMicrophonePane(
          stopRecordingPressed: stopRecording,
          startRecordingPressed: startRecording,
          isRecording: isRecording,
          lastRecordPath: _lastPath,
        );
      } else {
        return Container(
          key: const ValueKey("rec-closed"),
          color: Color.fromARGB(99, 189, 24, 24),
        );
      }
    }

    return Scaffold(
      body: SafeArea(
        child: Row(
          children: <Widget>[
            SidebarWidget(
              onNewNote: setRecordPaneOpen,
              onNewFolder: createNewFolder,
            ),
            const VerticalDivider(thickness: 1, width: 1),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 100),
                child: mainPageSelector(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void setRecordPaneOpen() {
    setState(() {
      _recordPaneOpen = true;
    });
  }

  Future<Directory> _ensureRecordingsDir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(base.path, 'VoiceNoteRecordings'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<void> startRecording() async {
    setState(() => isRecording = true);

    final dir = await _ensureRecordingsDir();
    final ts = DateFormat('yyyy-MM-dd_HH-mm-ss').format(DateTime.now());
    final filePath = p.join(
      dir.path,
      'recording_$ts.m4a',
    );

    // (Optional) permissions check — desktop usually returns true
    if (await record.hasPermission()) {
      await record.start(
        const RecordConfig(encoder: AudioEncoder.aacLc),
        path: filePath,
      );
      debugPrint('Recording to: $filePath');
    }
  }

  Future<void> stopRecording() async {
    final saved = await record.stop(); // returns the final path
    setState(() => isRecording = false);
    debugPrint('Saved file: $saved');
    if (!mounted || saved == null) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Recording has been saved')));
    setState(() => _lastPath = saved);
  }

  void setRecordingVoicePane() {
    setState(() {
      _recordingMicPaneOpen = true;
      _recordPaneOpen = false;
    });
  }

  void onRecordDesktopPressed() {
    return;
  }

  void createNewFolder() {
    return;
  }

  void recordVoiceNotePressed() {
    return;
  }
}
