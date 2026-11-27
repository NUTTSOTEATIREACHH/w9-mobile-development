// Problem: 4 buttons, 4 red lines, 4 different mistakes.
// Fix: first has no () =>, second has no () => and doesn't pass the string argument, third has no (), fourth has no () and no ; at the end of print('Bye')

import 'package:flutter/material.dart';

void sayHello() {
  print('Hello');
}

void order(String drink) {
  print('One $drink, please');
}

class OrderButtons extends StatelessWidget {
  const OrderButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => sayHello(),
          child: const Text('Say hello'),
        ),
        GestureDetector(
          onTap: () => order('latte'),
          child: const Text('Order a latte'),
        ),
        GestureDetector(
          onTap: () { order('mocha'); },
          child: const Text('Order a mocha'),
        ),
        GestureDetector(
          onTap: () { print('Bye'); },
          child: const Text('Say bye'),
        ),
      ],
    );
  }
}
