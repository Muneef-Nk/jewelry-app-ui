import 'package:flutter/material.dart';
import 'package:swipable_stack/swipable_stack.dart';

class SwipeCards extends StatelessWidget {
  final List<String> images = [
    "https://images.unsplash.com/photo-1611591437281-460bfbe1220a",
    "https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f",
    "https://images.unsplash.com/photo-1601121141461-9d6647bca1ed",
  ];

  SwipeCards({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: SwipableStack(
        itemCount: images.length,
        onSwipeCompleted: (index, direction) {
          debugPrint('Swiped $direction');
        },
        builder: (context, properties) {
          final image = images[properties.index];

          return ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(image, fit: BoxFit.cover),

                // subtle overlay
                Container(decoration: BoxDecoration(color: Colors.black.withOpacity(0.2))),

                const Positioned(
                  bottom: 20,
                  left: 20,
                  child: Text(
                    "Premium Collection",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
