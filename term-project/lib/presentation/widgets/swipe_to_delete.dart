import 'package:flutter/material.dart';

import '../../app/spacing.dart';
import 'write_feedback.dart';

/// Swipe a card away to delete it, with an Undo message.
///
/// Give it a [ValueKey] with the item's id.
class SwipeToDelete extends StatefulWidget {
  const SwipeToDelete({
    super.key,
    required this.label,
    required this.onDelete,
    required this.onUndo,
    required this.child,
  });

  final String label;
  final Future<void> Function() onDelete;
  final Future<void> Function() onUndo;
  final Widget child;

  @override
  State<SwipeToDelete> createState() => _SwipeToDeleteState();
}

class _SwipeToDeleteState extends State<SwipeToDelete> {
  // A swiped card must leave the tree at once, but the list only shrinks when
  // the database answers. This hides the card in between.
  bool _gone = false;

  Future<void> _delete() async {
    final messenger = ScaffoldMessenger.of(context);
    final label = widget.label;
    final onUndo = widget.onUndo;
    setState(() => _gone = true);

    if (!await tryWrite(messenger, widget.onDelete)) {
      if (mounted) setState(() => _gone = false);
      return;
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          persist: false,
          content: Text('$label · حذف ہو گیا'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => tryWrite(messenger, onUndo),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    if (_gone) return const SizedBox.shrink();
    final colors = Theme.of(context).colorScheme;
    return Dismissible(
      key: const ValueKey('swipe'),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: Gap.s),
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsets.symmetric(horizontal: Gap.m),
        decoration: BoxDecoration(
          color: colors.errorContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.delete_outline, color: colors.onErrorContainer),
      ),
      onDismissed: (_) => _delete(),
      child: widget.child,
    );
  }
}
