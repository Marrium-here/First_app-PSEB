import 'package:material_ui/material_ui.dart';

class Homepage extends StatefulWidget {
  // Fixed: 'const new()' was invalid — a constructor must have the class name
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // ── 1. TITLE & ALIGNMENT ──────────────────────────────
        title: const Text(
          "My Store", // Clear screen title
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true, // Centers the title

        // ── 2. LEADING WIDGET ─────────────────────────────────
        leading: IconButton(
          icon: const Icon(Icons.menu),
          color: Colors.white,
          tooltip: "Menu",
          onPressed: () {
            print("Menu clicked");
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Menu clicked")),
            );
          },
        ),

        // ── 3. ACTION BUTTONS ─────────────────────────────────
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            color: Colors.white,
            tooltip: "Search",
            onPressed: () {
              print("Search clicked");
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Search clicked")),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            color: Colors.white,
            tooltip: "Notifications",
            onPressed: () {
              print("Notifications clicked");
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Notifications clicked")),
              );
            },
          ),
        ],

        // ── 4. STYLING & ELEVATION ────────────────────────────
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white, // Ensures icon/text contrast
        elevation: 6.0,                // Shadow for separation
        shadowColor: Colors.black54,   // Custom shadow color

        // ── 5. BONUS: ROUNDED BOTTOM CORNERS ──────────────────
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(16),
          ),
        ),

        // ── BONUS: Custom toolbar height ──────────────────────
        toolbarHeight: 70,
      ),

      // Body (empty for now — add your content here)
      body: const Center(
        child: Text(
          "Welcome to My Store",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}