import 'package:material_ui/material_ui.dart' show Widget, Spacer;

import '../../enums/custom_child_position.dart';

class const CustomMenuChild({
  required final Widget child,
  final int childFlex = 1,
  final Spacer? spacerAfterChild,
  final CustomChildPosition childPosition = CustomChildPosition.aboveItems,
}) {
  @override
  bool operator ==(covariant CustomMenuChild other) {
    if (identical(this, other)) return true;

    return other.child == child &&
        other.childFlex == childFlex &&
        other.spacerAfterChild == spacerAfterChild &&
        other.childPosition == childPosition;
  }

  @override
  int get hashCode => Object.hash(child, childFlex, spacerAfterChild, childPosition);
}
