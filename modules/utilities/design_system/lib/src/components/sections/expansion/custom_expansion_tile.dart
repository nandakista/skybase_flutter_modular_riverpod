import 'package:flutter/material.dart';

class CustomExpansionTile extends StatefulWidget {
  const CustomExpansionTile({
    super.key,
    required this.title,
    required this.trailing,
    this.leading,
    this.children = const <Widget>[],
    this.childrenPadding,
    this.initialExpand = false,
    this.expandedCrossAxisAlignment,
  });

  final Widget Function(bool isExpand) title;
  final Widget Function(bool isExpand)? leading;
  final Widget Function(bool isExpand) trailing;
  final List<Widget> children;
  final EdgeInsets? childrenPadding;
  final bool initialExpand;
  final CrossAxisAlignment? expandedCrossAxisAlignment;

  @override
  State<CustomExpansionTile> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  bool _isExpanded = false;

  @override
  void initState() {
    _isExpanded = widget.initialExpand;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
      child: ExpansionTile(
        childrenPadding: widget.childrenPadding,
        visualDensity: VisualDensity.compact,
        tilePadding: EdgeInsets.zero,
        title: widget.title(_isExpanded),
        trailing: widget.trailing(_isExpanded),
        leading: widget.leading != null ? widget.leading!(_isExpanded) : null,
        initiallyExpanded: widget.initialExpand,
        onExpansionChanged: (isExpand) {
          setState(() {
            _isExpanded = isExpand;
          });
        },
        // expandedAlignment: Alignment.centerLeft,
        expandedCrossAxisAlignment: widget.expandedCrossAxisAlignment,
        children: widget.children,
      ),
    );
  }
}

class Expandable extends StatefulWidget {
  final Widget? expandChild;
  final Widget Function(bool iExpand) builder;

  const Expandable({
    super.key,
    required this.builder,
    this.expandChild,
  });

  @override
  State<Expandable> createState() => _ExpandableState();
}

class _ExpandableState extends State<Expandable> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          child: widget.builder(_isExpanded),
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
        ),
        if (widget.expandChild != null)
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.all(16.0),
              child: widget.expandChild,
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
      ],
    );
  }
}
