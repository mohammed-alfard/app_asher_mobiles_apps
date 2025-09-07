import 'package:flutter/material.dart';

class HeaderSlidersWidget extends StatelessWidget {
  const HeaderSlidersWidget({super.key, required this.image, required this.nameCity, required this.scale, required this.opcity});
  final String image;
  final String nameCity;
  final double scale;
  final double opcity;

  @override
  Widget build(BuildContext context) {
  double cardScale = 1 - (scale * 0.2);
  double cardScale1 = 1 - (scale * 0.1);
    return Transform.scale(
      scaleX: cardScale1,
      scaleY: cardScale,
      child: AspectRatio(
          aspectRatio: 3 / 2,
          child: Container(
            margin: const EdgeInsets.only(right: 0),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 224, 224, 224).withOpacity(0.4),
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                  fit: BoxFit.cover, image: NetworkImage(image)),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
      
              ),
              child: Container(
                margin: const EdgeInsets.only(right: 30, bottom: 20),
                alignment: Alignment.bottomRight,
                child: Text(
                  nameCity,
                  textAlign: TextAlign.right,
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          )));
  }
}