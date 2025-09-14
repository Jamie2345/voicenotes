import 'package:flutter/material.dart';

class FastExpansionTile extends StatefulWidget {
  const FastExpansionTile({
    super.key,
    required this.title,
    this.children = const <Widget>[],
    this.initiallyExpanded = false,
    this.duration = const Duration(milliseconds: 120),
    this.curve = Curves.linear,
    this.tilePadding = EdgeInsets.zero,
    this.onExpansionChanged,
  });

  final Widget title;
  final List<Widget> children;
  final bool initiallyExpanded;
  final Duration duration;
  final Curve curve;
  final EdgeInsetsGeometry tilePadding;

  /// Called with the *new* expanded state whenever it changes.
  final ValueChanged<bool>? onExpansionChanged;

  @override
  State<FastExpansionTile> createState() => _FastExpansionTileState();
}

class _FastExpansionTileState extends State<FastExpansionTile>
    with TickerProviderStateMixin {
  late bool _open;

  @override
  void initState() {
    super.initState();
    _open = widget.initiallyExpanded;
  }

  // If the parent changes `initiallyExpanded`, reflect that here.
  @override
  void didUpdateWidget(covariant FastExpansionTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initiallyExpanded != widget.initiallyExpanded) {
      setState(() => _open = widget.initiallyExpanded);
    }
  }

  void _toggle() {
    setState(() => _open = !_open);
    // Notify parent with the NEW state
    widget.onExpansionChanged?.call(_open);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: _toggle,
          splashFactory: NoSplash.splashFactory,
          child: Padding(
            padding: widget.tilePadding,
            child: Row(
              children: [
                Expanded(child: widget.title),
                AnimatedRotation(
                  duration: widget.duration,
                  turns: _open ? 0.5 : 0.0, // 0→180°
                  child: const Icon(Icons.expand_more),
                ),
              ],
            ),
          ),
        ),
        ClipRect(
          child: AnimatedSize(
            duration: widget.duration,
            curve: widget.curve,
            alignment: Alignment.topCenter,
            child: _open
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: widget.children,
                  )
                : const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}
