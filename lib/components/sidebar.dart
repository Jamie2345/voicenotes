import 'package:flutter/material.dart';
import 'togglelist.dart';

class SidebarWidget extends StatefulWidget {
  const SidebarWidget({
    super.key,
    required this.onNewNote,
    required this.onNewFolder,
  });

  final VoidCallback onNewNote;
  final VoidCallback onNewFolder;

  static const int defaultNotesShownInList = 5;

  @override
  State<SidebarWidget> createState() => _SidebarWidgetState();
}

class _SidebarWidgetState extends State<SidebarWidget>
    with AutomaticKeepAliveClientMixin {
  late final ScrollController _scrollController;

  // 1) Persist expansion state here
  final Map<String, bool> _expanded = {
    'Voice Notes': true,
    'Spanish Practice': false,
  };

  // (Optional) Don’t recreate data in build; keep it here or in your model.
  final Map<String, Map<String, dynamic>> _folders = {
    'Voice Notes': {
      'notes': List<String>.generate(100, (i) => 'Voice Note $i'),
    },
    'Spanish Practice': {
      'notes': List<String>.generate(25, (i) => 'Spanish Note $i'),
    },
  };

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Helps keep the subtree alive in tab views, etc.
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return SizedBox(
      width: 200,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 16),
                  child: FilledButton.icon(
                    onPressed: widget.onNewFolder,
                    icon: const Icon(Icons.create_new_folder),
                    label: const Text("New Folder"),
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(2),
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  child: const TextField(
                    style: TextStyle(fontSize: 12),
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search, size: 18),
                      hintText: 'Search Notes',
                      hintStyle: TextStyle(fontSize: 12),
                      border: OutlineInputBorder(),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 8,
                      ),
                    ),
                  ),
                ),
                const Divider(height: 48, thickness: 1),
              ],
            ),
          ),

          Expanded(
            child: Scrollbar(
              controller: _scrollController,
              thumbVisibility: true,
              interactive: true,
              child: ListView(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  for (final entry in _folders.entries)
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      child: FastExpansionTile(
                        // 2) Give each tile a stable key so PageStorage can help
                        key: PageStorageKey('folder-${entry.key}'),
                        title: Text(
                          entry.key,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        // 3) Drive expanded state from our State
                        initiallyExpanded: _expanded[entry.key] ?? false,
                        // 4) Update our State when user toggles
                        onExpansionChanged: (isOpen) {
                          setState(() => _expanded[entry.key] = isOpen);
                        },
                        tilePadding: const EdgeInsets.fromLTRB(4, 6, 4, 6),
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 4, bottom: 12),
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: widget.onNewNote,
                              label: const Text("New Note"),
                              icon: const Icon(Icons.note_alt_sharp),
                              style: FilledButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(2),
                                ),
                                alignment: Alignment.centerLeft,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 6,
                                ),
                              ),
                            ),
                          ),
                          Column(
                            children: List.generate(
                              (entry.value['notes'] as List<String>).length,
                              (index) {
                                final noteTitle =
                                    (entry.value['notes'] as List<String>)[index];
                                return Container(
                                  margin: const EdgeInsets.only(top: 1),
                                  child: TextButton(
                                    onPressed: _noteClicked,
                                    style: TextButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                      alignment: Alignment.centerLeft,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 6,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.voicemail, size: 20),
                                        const SizedBox(width: 8),
                                        Text(
                                          noteTitle,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),

          SafeArea(
            top: false,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              color: const Color.fromRGBO(200, 200, 200, 100),
              child: const Text('Footer goes here'),
            ),
          ),
        ],
      ),
    );
  }

  void _noteClicked() {}
}
