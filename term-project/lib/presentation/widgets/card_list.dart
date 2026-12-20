import 'package:flutter/material.dart';

import '../../app/spacing.dart';

/// One column on phones, two above 600px and three above 900px.
class CardList extends StatelessWidget {
  const CardList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    required this.cardHeight,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  /// Used by the grid only; a single column lets each card size itself.
  final double cardHeight;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (constraints.maxWidth <= 600) {
        return ListView.builder(
          padding: const EdgeInsets.all(Gap.m),
          itemCount: itemCount,
          itemBuilder: itemBuilder,
        );
      }
      return GridView.builder(
        padding: const EdgeInsets.all(Gap.m),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: constraints.maxWidth > 900 ? 3 : 2,
          crossAxisSpacing: Gap.m,
          mainAxisSpacing: Gap.s,
          mainAxisExtent: MediaQuery.textScalerOf(context).scale(cardHeight),
        ),
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      );
    },
  );
}
