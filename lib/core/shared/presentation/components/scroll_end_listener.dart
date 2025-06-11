import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class ScrollEndListener extends StatelessWidget {
  const ScrollEndListener({required this.child, super.key, this.onReachEnd});

  final Widget child;
  final VoidCallback? onReachEnd;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.atEdge &&
            notification.metrics.pixels ==
                notification.metrics.maxScrollExtent) {
          onReachEnd?.call();
        }
        return true;
      },
      child: child,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      ObjectFlagProperty<VoidCallback?>.has('onReachEnd', onReachEnd),
    );
  }
}
