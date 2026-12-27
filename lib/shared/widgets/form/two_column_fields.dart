import '../../../core/manager/app_imports.dart';

/// A field that can take the whole row on wide screens.
abstract interface class WideField {
  bool get fullWidth;
}

/// Lays fields out in two columns, or in one column on mobile.
class TwoColumnFields extends StatelessWidget {
  const TwoColumnFields({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columnWidth = (constraints.maxWidth - 24.wd) / 2;
        return Wrap(
          spacing: 24.wd,
          runSpacing: 22.hg,
          children: children.map((child) {
            final fullWidth =
                isMobile ||
                (child is WideField && (child as WideField).fullWidth);
            return SizedBox(
              width: fullWidth ? constraints.maxWidth : columnWidth,
              child: child,
            );
          }).toList(),
        );
      },
    );
  }
}
