import 'package:material_ui/material_ui.dart';

import '../models/data/side_menu_item.dart';

class SideMenuTitle extends StatelessWidget {
  const SideMenuTitle({super.key, required this.data, required this.color});
  final TitleData data;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final TextStyle? defaultStyle = TextTheme.of(context).bodySmall;

    return Padding(
      padding: data.padding ?? .zero,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: color, fontSize: defaultStyle?.fontSize, fontWeight: defaultStyle?.fontWeight),
        child: Text(
          data.title,
          style: data.titleStyle,
          maxLines: 1,
          textAlign: data.textAlign,
          overflow: data.titleStyle?.overflow ?? .ellipsis,
        ),
      ),
    );
  }
}
