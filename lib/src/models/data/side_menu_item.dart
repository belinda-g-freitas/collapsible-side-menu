import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart' show Divider, EdgeInsetsGeometry, TextAlign, TextStyle, Widget;

import '../../utils/types.dart';
import '../styles/menu_tile_style.dart';
import '../styles/sub_menu_tile_style.dart';

typedef TileBadgeBuilder = Widget? Function(Widget tile);

mixin _BaseSideMenuData {
  /// Tile title
  String get title;

  /// Leading widget to show before title
  Widget? get leading;

  /// Leading widget to show when tile is selected
  Widget? get selectedLeading;

  /// Trailing widget to show after title
  Widget? get trailing;

  /// Use it to show your custom badge
  TileBadgeBuilder? get badgeBuilder;

  /// Action when user taps the tile
  VoidCallback? get onTap;
}

//
sealed class SideMenuItem {
  const SideMenuItem();
  // SideMenuItem({int? id}) : _id = _nextId();
  // final int _id;

  // String get id => 'sidemenuitem_$_id';

  // static int _counter = 0;
  // static int _nextId() => _counter++;

  // @internal
  // int get rawId => _id; // exposed internally so subclasses can pass it through copyWith
}

class const TitleData({
  required final String title,
  final TextStyle? titleStyle,
  final TextAlign? textAlign,
  final EdgeInsetsGeometry? padding,
}) extends SideMenuItem {
  // TitleData copyWith({String? title, TextStyle? titleStyle, TextAlign? textAlign, EdgeInsetsGeometry? padding}) {
  //   return TitleData(
  //     title: title ?? this.title,
  //     titleStyle: titleStyle ?? this.titleStyle,
  //     textAlign: textAlign ?? this.textAlign,
  //     padding: padding ?? this.padding,
  //   );
  // }
}

class const DividerData({final Widget divider = const Divider(), final EdgeInsetsGeometry? padding}) extends SideMenuItem;

class const TileData({
  /// Tile title
  @override required final title,

  /// Leading widget to show before title
  @override final leading,

  /// Leading widget to show when tile is selected
  @override final selectedLeading,

  /// Trailing widget to show after title
  @override final trailing,

  /// Tile style
  final MenuTileStyle? style,

  /// Tile subtiles
  final List<SubTileData> subTiles = const [],

  /// Use it to show your custom badge
  @override final badgeBuilder,

  /// Action when user taps the tile
  @override final onTap,

  /// Should tile show a selection indicator
  final bool hasSelectedIndicator = true,

  /// Override the default tooltip (which is [title])
  final String? tooltip,

  /// Should tile with subtiles be expanded by default
  // final bool initiallyExpanded = false,
}) extends SideMenuItem with _BaseSideMenuData {
  TileData resolveWith([MenuTileStyle? style]) {
    return TileData(
      title: title,
      leading: leading,
      trailing: trailing,
      selectedLeading: selectedLeading,
      style: this.style ?? style,
      subTiles: subTiles,
      badgeBuilder: badgeBuilder,
      onTap: onTap,
      hasSelectedIndicator: hasSelectedIndicator,
      // initiallyExpanded: initiallyExpanded,
      tooltip: tooltip,
    );
  }

  TileData copyWith({
    String? title,
    Widget? leading,
    Widget? selectedLeading,
    Widget? trailing,
    String? tooltip,
    List<SubTileData>? subTiles,
    TileBadgeBuilder? badgeBuilder,
    MenuTileStyle? style,
    VoidCallback? onTap,
    bool? hasSelectedIndicator,
    bool? initiallyExpanded,
  }) {
    return TileData(
      title: title ?? this.title,
      leading: leading ?? this.leading,
      selectedLeading: selectedLeading ?? this.selectedLeading,
      trailing: trailing ?? this.trailing,
      tooltip: tooltip ?? this.tooltip,
      subTiles: subTiles ?? this.subTiles,
      badgeBuilder: badgeBuilder ?? this.badgeBuilder,
      style: style ?? this.style,
      onTap: onTap ?? this.onTap,
      hasSelectedIndicator: hasSelectedIndicator ?? this.hasSelectedIndicator,
      // initiallyExpanded: initiallyExpanded ?? this.initiallyExpanded,
    );
  }

  @override
  bool operator ==(covariant TileData other) {
    if (identical(this, other)) return true;

    return other.hasSelectedIndicator == hasSelectedIndicator &&
        other.style == style &&
        listEquals(other.subTiles, subTiles) &&
        other.tooltip == tooltip &&
        // other.initiallyExpanded == initiallyExpanded &&
        other.title == title &&
        other.leading == leading &&
        other.selectedLeading == selectedLeading &&
        other.trailing == trailing &&
        other.badgeBuilder == badgeBuilder &&
        other.onTap == onTap;
  }

  @override
  int get hashCode => Object.hash(
    hasSelectedIndicator,
    style,
    Object.hashAll(subTiles),
    tooltip,
    // initiallyExpanded,
    title,
    leading,
    selectedLeading,
    trailing,
    badgeBuilder,
    onTap,
  );
}

/// Must only be called from [TileData.subTiles]
///
/// Will be ignored if called directly inside [CollapsibleSideMenu.items]
class const SubTileData({
  @override required final title,
  @override final leading,
  @override final selectedLeading,
  @override final trailing,
  @override final badgeBuilder,
  @override final onTap,
  final List<SubTileData> subTiles = const [],
  final SubMenuTileStyle? style,
}) extends SideMenuItem with _BaseSideMenuData {
  SubTileData resolveWith([SubMenuTileStyle? style]) {
    return SubTileData(
      title: title,
      leading: leading,
      trailing: trailing,
      selectedLeading: selectedLeading,
      style: this.style?.resolveWith(style) ?? style,
      subTiles: subTiles,
      badgeBuilder: badgeBuilder,
      onTap: onTap,
    );
  }

  SubTileData copyWith({
    List<SubTileData>? subTiles,
    SubMenuTileStyle? style,
    String? title,
    Widget? leading,
    Widget? selectedLeading,
    Widget? trailing,
    TileBadgeBuilder? badgeBuilder,
    VoidCallback? onTap,
  }) {
    return SubTileData(
      subTiles: subTiles ?? this.subTiles,
      style: style ?? this.style,
      title: title ?? this.title,
      leading: leading ?? this.leading,
      selectedLeading: selectedLeading ?? this.selectedLeading,
      trailing: trailing ?? this.trailing,
      badgeBuilder: badgeBuilder ?? this.badgeBuilder,
      onTap: onTap ?? this.onTap,
    );
  }

  @override
  bool operator ==(covariant SubTileData other) {
    if (identical(this, other)) return true;

    return listEquals(other.subTiles, subTiles) &&
        other.style == style &&
        other.title == title &&
        other.leading == leading &&
        other.selectedLeading == selectedLeading &&
        other.trailing == trailing &&
        other.badgeBuilder == badgeBuilder &&
        other.onTap == onTap;
  }

  @override
  int get hashCode =>
      Object.hash(Object.hashAll(subTiles), style, title, leading, selectedLeading, trailing, badgeBuilder, onTap);
}
