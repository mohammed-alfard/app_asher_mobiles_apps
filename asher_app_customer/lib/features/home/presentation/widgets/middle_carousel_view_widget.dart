import 'package:flutter/material.dart';

class MiddleCarouselViewWidget extends StatelessWidget {
  const MiddleCarouselViewWidget({super.key, required this.image, required this.nameCity});

  final String image;
  final String nameCity;

  @override
  Widget build(BuildContext context) {
    return Container(
    margin: const EdgeInsets.only(left: 10),
   
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 224, 224, 224).withOpacity(0.4),
      borderRadius: BorderRadius.circular(20),
      image: DecorationImage(fit: BoxFit.cover, image: NetworkImage(image)),
    ),
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        // gradient: LinearGradient(
        //     begin: Alignment.bottomRight,
        //     stops: [
        //       0.3,
        //       0.9
        //     ],
        //     colors: [
        //       Colors.black.withOpacity(cardopcity),
        //       Colors.black.withOpacity(cardopcity)
        //     ]),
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
  );
  }
}