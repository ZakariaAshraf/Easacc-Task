import 'package:easacc_flutter_task/core/config/screen_util.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String title;
  final Color? color;
  final void Function()? onTap;
  const PrimaryButton({super.key, required this.title, this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 70.h(context),
        width: 350.w(context),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color:color ?? Colors.blue,
        ),
        child:Center(
          child: Text(
            title,
            style:theme.bodyMedium!.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
