import 'package:flutter/material.dart';

class Pavlova extends StatelessWidget {
  const Pavlova({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text("Barrios - Activity 1"),
      ),

      // Enables scrolling → removes overflow
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Section
            SizedBox(
              height: 300,
              child: Image.asset("assets/pavlova.png", fit: BoxFit.cover),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "Strawberry Pavlova",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Pavlova is a meringue-based dessert named after the Russian ballerina Anna Pavlova. Pavlova features a crisp crust and soft, light inside, topped with fruit and whipped cream.",
                    style: TextStyle(fontSize: 16, height: 1.6),
                  ),

                  const SizedBox(height: 20),

                  Center(child: buildRatingRow()),

                  const SizedBox(height: 30),

                  buildRowTabs(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRatingRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Row(
          children: List.generate(
            5,
            (index) => Icon(
              index < 3 ? Icons.star : Icons.star_border,
              color: Color(0xFFFFB703),
            ),
          ),
        ),

        const SizedBox(width: 10),

        const Text("90 Reviews", style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget buildIconTab(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.amber, size: 30),

        const SizedBox(height: 10),

        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),

        const SizedBox(height: 8),

        Text(value),
      ],
    );
  }

  Widget buildRowTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,

      children: [
        buildIconTab(Icons.timer, "PREP", "25 min"),

        buildIconTab(Icons.restaurant, "COOK", "1 hr"),

        buildIconTab(Icons.people, "FEEDS", "4–6"),
      ],
    );
  }
}
