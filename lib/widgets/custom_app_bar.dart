import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  String title;
  IconButton? iconButton;
  bool? center;
  bool? button;

  CustomAppBar({
    super.key,
    this.button,
    required this.title,
    this.iconButton,
    this.center,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      centerTitle: center ?? true,

      actions: button == true && iconButton != null ? [iconButton!] : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
