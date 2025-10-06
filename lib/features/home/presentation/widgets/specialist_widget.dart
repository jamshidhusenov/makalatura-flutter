import 'package:flutter/material.dart';

class CustomAccordion extends StatelessWidget {
  final List<CustomAccordionItem> items;
  final double spacing;
  final Color backgroundColor;

  const CustomAccordion({
    super.key,
    required this.items,
    this.spacing = 8.0,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(height: spacing),
      itemBuilder: (context, index) => items[index],
    );
  }
}

class CustomAccordionItem extends StatefulWidget {
  final Widget header;
  final Widget content;
  final Widget? leftIcon;
  final Widget? rightIcon;
  final bool initiallyExpanded;
  final Color headerBackgroundColor;
  final Color contentBackgroundColor;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final EdgeInsets contentPadding;
  final VoidCallback? onOpen;

  const CustomAccordionItem({
    super.key,
    required this.header,
    required this.content,
    this.leftIcon,
    this.rightIcon,
    this.initiallyExpanded = false,
    this.headerBackgroundColor = Colors.white,
    this.contentBackgroundColor = Colors.white,
    this.borderColor = Colors.grey,
    this.borderWidth = 1.0,
    this.borderRadius = 8.0,
    this.contentPadding = const EdgeInsets.all(8.0),
    this.onOpen,
  });

  @override
  State<CustomAccordionItem> createState() => _CustomAccordionItemState();
}

class _CustomAccordionItemState extends State<CustomAccordionItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _iconTurns;
  late Animation<double> _heightFactor;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _iconTurns = _controller.drive(Tween<double>(begin: 0.0, end: 0.5)
        .chain(CurveTween(curve: Curves.easeIn)));
    _heightFactor = _controller.drive(CurveTween(curve: Curves.easeIn));
    _isExpanded = widget.initiallyExpanded;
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
      if (_isExpanded) {
        widget.onOpen?.call();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: widget.borderColor,
          width: widget.borderWidth,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: _handleTap,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: widget.headerBackgroundColor,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(widget.borderRadius),
                  bottom:
                      Radius.circular(_isExpanded ? 0 : widget.borderRadius),
                ),
              ),
              child: Row(
                children: [
                  if (widget.leftIcon != null) ...[
                    widget.leftIcon!,
                    const SizedBox(width: 12),
                  ],
                  Expanded(child: widget.header),
                  RotationTransition(
                    turns: _iconTurns,
                    child: widget.rightIcon ?? const Icon(Icons.expand_more),
                  ),
                ],
              ),
            ),
          ),
          ClipRect(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return SizeTransition(
                  sizeFactor: _heightFactor,
                  child: child,
                );
              },
              child: Container(
                padding: widget.contentPadding,
                decoration: BoxDecoration(
                  color: widget.contentBackgroundColor,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(widget.borderRadius),
                  ),
                ),
                child: widget.content,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
