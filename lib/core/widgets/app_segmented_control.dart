import 'package:material_ui/material_ui.dart';

import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import 'pressable.dart';

class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    required this.segments,
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final Map<T, String> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final keys = segments.keys.toList();
    final index = keys.indexOf(selected);
    return Container(
      height: 38,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: c.fill,
        borderRadius: BorderRadius.circular(Radii.m),
      ),
      child: Stack(
        children: [
          if (index >= 0)
            AnimatedAlign(
              duration: Motion.normal,
              curve: Motion.curve,
              alignment: Alignment(
                keys.length == 1 ? 0 : -1 + 2 * index / (keys.length - 1),
                0,
              ),
              child: FractionallySizedBox(
                widthFactor: 1 / keys.length,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.light
                        ? c.surface
                        : c.fillStrong,
                    borderRadius: BorderRadius.circular(Radii.m - 3),
                    boxShadow: const [
                      BoxShadow(color: Color(0x1A000000), blurRadius: 5, offset: Offset(0, 1)),
                    ],
                  ),
                ),
              ),
            ),
          Row(
            children: [
              for (final key in keys)
                Expanded(
                  child: Pressable(
                    onPressed: () => onChanged(key),
                    radius: Radii.m - 3,
                    selected: key == selected,
                    semanticLabel: segments[key],
                    builder: (context, {required hovered, required pressed}) => Container(
                      height: double.infinity,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ExcludeSemantics(
                        child: Text(
                          segments[key]!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.footnote.copyWith(
                            color: key == selected ? c.label : c.label2,
                            fontWeight: key == selected ? FontWeight.w600 : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
