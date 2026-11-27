// Problem: 3 hard-coded buttons.
//          It must be one button per size, from the list.
// Fix: Add a for loop in the row.children to render all the buttons

import 'package:flutter/material.dart';

class SizePicker extends StatelessWidget {
  const SizePicker({super.key, required this.sizes});

  final List<String> sizes;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (String s in sizes) ElevatedButton(onPressed: () {}, child: Text(s))
      ],
    );
  }
}
