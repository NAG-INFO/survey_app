import 'package:flutter/material.dart';

class DottedDivider extends StatelessWidget {
  final double height;
  final Color color;
  final double dashWidth;
  final double spacing;

  DottedDivider({
    this.height = 1,
    this.color = Colors.black,
    this.dashWidth = 6,
    this.spacing = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final int dashCount =
              ((constraints.maxWidth + spacing) / (dashWidth + spacing))
                  .floor();

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(dashCount, (index) {
                return Container(
                  width: dashWidth,
                  height: height,
                  color: color,
                  margin: EdgeInsets.only(right: spacing),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}
