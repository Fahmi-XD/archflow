import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class AnimationWrapper extends StatelessWidget {
  const AnimationWrapper({ super.key, required this.child, required this.index, this.delayPerItem = 90, this.duration = 400 });

  final Widget child;
  final int index;
  final int delayPerItem;
  final int duration;

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      from: 30,
      delay: Duration(milliseconds: index * delayPerItem),
      duration: Duration(milliseconds: duration),
      child: child,
    );
  }
}