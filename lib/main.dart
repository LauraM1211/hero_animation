import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Pantalla1(),
  ));
}

// ---------------- PANTALLA 1 ----------------
class Pantalla1 extends StatefulWidget {
  const Pantalla1({super.key});

  @override
  State<Pantalla1> createState() => _Pantalla1State();
}

class _Pantalla1State extends State<Pantalla1> {
  double opacity = 0;

  @override
  void initState() {
    super.initState();

    // Hace que aparezca con Fade
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        opacity = 1;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pantalla 1")),
      body: Center(
        child: AnimatedOpacity(
          opacity: opacity,
          duration: const Duration(seconds: 1),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Pantalla2()),
              );
            },
            child: Hero(
              tag: "tarjeta",
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.pink, Colors.purple],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.favorite, color: Colors.white, size: 50),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- PANTALLA 2 ----------------
class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pantalla 2")),
      body: Center(
        child: Hero(
          tag: "tarjeta",
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.pink, Colors.purple],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Icon(Icons.favorite, color: Colors.white, size: 80),
            ),
          ),
        ),
      ),
    );
  }
}