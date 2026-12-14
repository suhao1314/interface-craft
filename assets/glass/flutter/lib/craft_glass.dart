import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

class CraftGlass extends StatelessWidget {
  final Widget child;
  final bool blur;
  const CraftGlass({super.key, required this.child, this.blur = false});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final enabled =
        blur &&
        !MediaQuery.highContrastOf(context) &&
        !MediaQuery.disableAnimationsOf(context);
    final panel = Material(
      color: scheme.surface.withAlpha(enabled ? 212 : 255),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: child,
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: enabled
          ? BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: panel,
            )
          : panel,
    );
  }

  static Widget button(String label, VoidCallback? onTap) => CraftGlass(
    blur: true,
    child: TextButton(onPressed: onTap, child: Text(label)),
  );
  static Widget tabs(
    List<String> labels,
    int index,
    ValueChanged<int> change,
  ) => CraftGlass(
    blur: true,
    child: SegmentedButton<int>(
      segments: [
        for (var i = 0; i < labels.length; i++)
          ButtonSegment(value: i, label: Text(labels[i])),
      ],
      selected: {index},
      onSelectionChanged: (v) => change(v.first),
    ),
  );
  static Widget nav(
    List<NavigationDestination> items,
    int index,
    ValueChanged<int> change,
  ) => CraftGlass(
    blur: true,
    child: NavigationBar(
      backgroundColor: Colors.transparent,
      selectedIndex: index,
      destinations: items,
      onDestinationSelected: change,
    ),
  );
  static Widget toggle(String label, bool value, ValueChanged<bool>? change) =>
      CraftGlass(
        child: SwitchListTile(
          title: Text(label),
          value: value,
          onChanged: change,
        ),
      );
  static Widget input(
    String label,
    ValueChanged<String> change, {
    TextEditingController? controller,
    bool search = false,
  }) => CraftGlass(
    child: TextField(
      controller: controller,
      onChanged: change,
      textInputAction: search ? TextInputAction.search : TextInputAction.done,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: search ? const Icon(Icons.search) : null,
        border: InputBorder.none,
        contentPadding: const EdgeInsets.all(16),
      ),
    ),
  );
  static Widget search(String label, ValueChanged<String> change) =>
      input(label, change, search: true);
  static Future<bool> confirm(BuildContext context, String question) async =>
      await showDialog<bool>(
        context: context,
        builder: (ctx) => Dialog(
          backgroundColor: Colors.transparent,
          child: CraftGlass(
            blur: true,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(question),
                  Wrap(
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('取消'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: const Text('确认'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ) ??
      false;
}
