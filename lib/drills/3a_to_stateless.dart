// Problem: nothing changes on this screen, but it has a State.
//          Make it stateless, by hand (no Ctrl/Cmd+.).
// Fix: Convert to stateless and copy the parameters and constructor from the stateful to stateless
//
// Nothing changes while it is shown -> no State.
//
// Back in the widget:  widget.title  ->  title

import 'package:flutter/material.dart';

class MovieCardState extends StatelessWidget {
  final String title;
  final int year;

  const MovieCardState({super.key, required this.title, required this.year});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Text(title),
          Text('${year}'),
        ],
      ),
    );
  }
}
