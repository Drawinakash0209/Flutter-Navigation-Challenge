import 'package:flutter/material.dart';

// ============================================================
//  THE LOST TOURIST — Starter Code (BROKEN — fix it!)
// ============================================================
//
//  CHALLENGES:
//  1. Fix the routes so buttons navigate to the correct screens
//  2. Pass the attraction name to DetailScreen and display it
//  3. Add a working back button on DetailScreen
//  4. Add a "Go Home" button that clears the whole stack
// ============================================================

void main() => runApp(const TouristApp());

const List<String> attractions = [
  'Pettah Market',
  'Maradana Railway Station',
  'Galle Face Green',
  'Lotus Tower',
];

class TouristApp extends StatelessWidget {
  const TouristApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lost Tourist',
      // BUG 1: Routes are wired to the wrong screens — fix them!
      initialRoute: '/',
      routes: {
        '/': (context) => const AttractionsScreen(), // wrong!
        '/map': (context) => const HomeScreen(), // wrong!
        '/attractions': (context) => const MapScreen(), // wrong!
        '/detail': (context) => const DetailScreen(),
      },
    );
  }
}

// ── HOME SCREEN ───────────────────────────────────────────────
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Colombo Guide')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome!', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/map'), // wrong route
              child: const Text('See Attractions'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/attractions'), // wrong route
              child: const Text('View Map'),
            ),
          ],
        ),
      ),
    );
  }
}

// ── ATTRACTIONS SCREEN ────────────────────────────────────────
class AttractionsScreen extends StatelessWidget {
  const AttractionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Attractions')),
      body: ListView.builder(
        itemCount: attractions.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(attractions[index]),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // BUG 2: This navigates but passes NO data — DetailScreen
              //        won't know which attraction was tapped. Fix it!
              Navigator.pushNamed(context, '/detail');
            },
          );
        },
      ),
    );
  }
}

// ── MAP SCREEN ────────────────────────────────────────────────
class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Map')),
      body: const Center(
        child: Text('Map goes here', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}

// ── DETAIL SCREEN ─────────────────────────────────────────────
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // BUG 2 (continued): Retrieve the passed argument here and
    //    display it instead of the placeholder text below.
    //    Hint: ModalRoute.of(context)?.settings.arguments

    return Scaffold(
      // BUG 3: There is no AppBar and no back button — the user is STUCK!
      //        Add an AppBar with a back button (Navigator.pop).
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, size: 60, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Attraction name goes here', // replace with real data
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('A wonderful place to visit in Colombo!'),
            const SizedBox(height: 30),
            // BUG 4 (challenge): Add a "Go Home" button here.
            //    It must clear the entire navigation stack so the user
            //    lands on HomeScreen with no way to go "back".
            //    Hint: Navigator.pushNamedAndRemoveUntil(...)
          ],
        ),
      ),
    );
  }
}
