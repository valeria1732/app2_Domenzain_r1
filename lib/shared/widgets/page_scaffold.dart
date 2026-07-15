import 'package:flutter/material.dart';

class PageScaffold extends StatelessWidget {

  final String? title;
  final IconData? titleIcon;
  final Color? iconColor;
  final Widget body;

  const PageScaffold({
    super.key,
    this.title,
    this.titleIcon,
    this.iconColor,
    required this.body
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (title != null)
              Padding(
                padding: EdgeInsetsGeometry.only(top: 10, bottom: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (titleIcon != null) ...[
                      Icon(titleIcon, size: 14, color: iconColor,),
                      SizedBox(width: 5,)
                    ],
                    Text(title!, textAlign: TextAlign.center,)
                  ],
                ),
              ),
              Expanded(child: body),
          ],
        )
      ),
    );
  }
}