import 'package:flutter/material.dart';

class ButtonLoading extends StatefulWidget {
  const ButtonLoading({super.key});

  @override
  State<ButtonLoading> createState() => _ButtonLoadingState();
}

class _ButtonLoadingState extends State<ButtonLoading>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation1;
  late Animation<Color?> _colorAnimation2;
  late Animation<Color?> _colorAnimation3;

  @override
  void initState() {
    super.initState();
    // isAuthCheck();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..repeat(reverse: true);

    _colorAnimation1 = ColorTween(
      begin: const Color.fromARGB(255, 185, 185, 185),
      end: Colors.white,
    ).animate(_controller);

    _colorAnimation2 = ColorTween(
      begin: Colors.white,
      end: const Color.fromARGB(255, 185, 185, 185),
    ).animate(_controller);

    _colorAnimation3 = ColorTween(
      begin: const Color.fromARGB(255, 185, 185, 185),
      end: Colors.white,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _colorAnimation1,
            builder: (_, __) {
              return Container(
                margin: const EdgeInsets.all(2),
                child: Icon(
                  Icons.circle,
                  color: _colorAnimation1.value,
                  size: 10,
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: _colorAnimation2,
            builder: (_, __) {
              return Container(
                margin: const EdgeInsets.all(2),
                child: Icon(
                  Icons.circle,
                  color: _colorAnimation2.value,
                  size: 10,
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: _colorAnimation3,
            builder: (_, __) {
              return Container(
                margin: const EdgeInsets.all(2),
                child: Icon(
                  Icons.circle,
                  color: _colorAnimation3.value,
                  size: 10,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
