import 'package:flutter/material.dart';
import '../../Resource/colors.dart';

const Duration _kExpand = Duration(milliseconds: 200);

class ExpansionTileCustom extends StatefulWidget {
  const ExpansionTileCustom({
    Key? key,
    this.headerBackgroundColor,
    this.leading,
    required this.title,
    this.backgroundColor,
    this.iconColor,
    this.onExpansionChanged,
    this.children = const <Widget>[],
    this.initiallyExpanded = false,
  })  : assert(initiallyExpanded != null),
        super(key: key);

  final Widget? leading;
  final Widget title;
  final ValueChanged<bool>? onExpansionChanged;
  final List<Widget> children;
  final Color? backgroundColor;
  final Color? headerBackgroundColor;
  final Color? iconColor;
  final bool initiallyExpanded;

  @override
  _ExpansionTileCustomState createState() => _ExpansionTileCustomState();
}

class _ExpansionTileCustomState extends State<ExpansionTileCustom>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _iconTurns;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: _kExpand, vsync: this);
    _iconTurns = Tween<double>(begin: 0.0, end: 0.5).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    _isExpanded = PageStorage.of(context)?.readState(context) ?? widget.initiallyExpanded;
    if (_isExpanded) _controller.value = 1.0;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
      PageStorage.of(context)?.writeState(context, _isExpanded);
    });
    if (widget.onExpansionChanged != null) widget.onExpansionChanged!(_isExpanded);
  }

  Widget _buildChildren(BuildContext context, Widget? child) {
    return Container(
      padding: EdgeInsets.only(left: 10, right: 10, top: 10),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Container(
          color: Colors.white,
          margin: EdgeInsets.all(5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              GestureDetector(
                onTap: _handleTap,
                child: Stack(
                  children: [
                    Container(
                      color: Colors.white,
                      child: ListTile(
                        contentPadding: EdgeInsets.all(0),
                        minLeadingWidth: 0,
                        leading: widget.leading,
                        title: widget.title,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: RotationTransition(
                        turns: _iconTurns, // Use the animation for rotation
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _isExpanded ? colorPrimaryDark : Colors.transparent,
                            border: Border.all(color: colorPrimaryDark),
                          ),
                          child: Icon(
                            Icons.expand_more,
                            color: _isExpanded ? Colors.white : colorPrimaryDark,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ClipRect(
                child: Align(
                  heightFactor: _isExpanded ? 1.0 : 0.0, // Adjust based on expansion state
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final bool closed = !_isExpanded && _controller.isDismissed;
    return AnimatedBuilder(
      animation: _controller.view,
      builder: _buildChildren,
      child: closed ? null : Column(children: widget.children),
    );
  }
}
