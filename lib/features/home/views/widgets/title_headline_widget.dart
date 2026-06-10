import 'package:flutter/material.dart';




class TitleHeadlineWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const TitleHeadlineWidget({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w600),
          ),
          TextButton(
            onPressed: onTap,
            child: Text(
              "View All",
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Theme.of(context).primaryColor,fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
