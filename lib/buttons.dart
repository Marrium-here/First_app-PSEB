import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Button Types'),
        backgroundColor: Colors.blueAccent,
      ),
      // The Stack allows us to put the image behind the scrolling content
      body: Stack(
        children: [
          // 1. Background Image - FIXED: Changed .jpg to .png
          Image.asset(
            "assets/img_1.png",
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover, // Ensures the image covers the whole screen
          ),

          // 2. Semi-transparent overlay (so the buttons are easier to read)
          Container(
            //color: Colors.white.withValues(alpha: 0.5), // Slightly increased opacity for better text readability
            color: Colors.white.withOpacity(0.5),
          ),

          // 3. The scrolling content containing all your buttons
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(),
                TextFormField(),
              SpinKitRotatingCircle(
                color: Colors.white,
                size: 50.0,
              ),
              SpinKitFadingCircle(
                itemBuilder: (BuildContext context, int index) {
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      color: index.isEven ? Colors.red : Colors.green,
                    ),
                  );
                },
              ),

                const Text("1. ElevatedButton",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Standard button with elevation (shadow) — main action button
                ElevatedButton(
                  onPressed: () => debugPrint("ElevatedButton pressed"),
                  child: const Text('Elevated Button'),
                ),
                const SizedBox(height: 30),

                const Text("2. TextButton",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Flat button with no background or border — for less prominent actions
                TextButton(
                  onPressed: () => debugPrint("TextButton pressed"),
                  child: const Text('Text Button'),
                ),
                const SizedBox(height: 20),

                const Text("3. OutlinedButton",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Transparent button with a visible border — medium emphasis
                OutlinedButton(
                  onPressed: () => debugPrint("OutlinedButton pressed"),
                  child: const Text('Outlined Button'),
                ),
                const SizedBox(height: 20),

                const Text("4. IconButton",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Circular button that contains only an icon
                IconButton(
                  icon: const Icon(Icons.add_card, color: Colors.red),
                  onPressed: () => debugPrint("IconButton pressed"),
                ),
                const SizedBox(height: 20),

                const Text("5. FloatingActionButton",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Circular button usually placed over content for the primary action
                Center(
                  child: FloatingActionButton(
                    onPressed: () => debugPrint("FAB pressed"),
                    backgroundColor: Colors.green,
                    child: const Icon(Icons.add),
                  ),
                ),
                const SizedBox(height: 20),

                const Text("6. Styled ElevatedButton",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Elevated button with custom color, shape, padding, and elevation
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  onPressed: () {},
                  child: const Text('Custom Styled Button'),
                ),
                const SizedBox(height: 20),

                const Text("7. ElevatedButton.icon",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Elevated button that includes both an icon and a text label
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download),
                  label: const Text('Download File'),
                ),
                const SizedBox(height: 20),

                const Text("8. ToggleButtons",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Group of buttons that can be toggled on/off (e.g., bold/italic)
                ToggleButtons(
                  isSelected: const [true, false],
                  onPressed: (int index) {},
                  children: const [
                    Icon(Icons.format_bold),
                    Icon(Icons.format_italic),
                  ],
                ),
                const SizedBox(height: 20),

                const Text("9. FilledButton (Material 3)",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Material 3 filled button — solid background, high emphasis
                FilledButton(
                  onPressed: () {},
                  child: const Text('Filled Button'),
                ),
                const SizedBox(height: 20),

                const Text("10. FilledButton.tonal (Material 3)",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Material 3 tonal button — softer background, medium emphasis
                FilledButton.tonal(
                  onPressed: () {},
                  child: const Text('Tonal Button'),
                ),
                const SizedBox(height: 20),

                const Text("11. Image inside a Button",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // ElevatedButton whose child is an image instead of text
                // FIXED: Increased size using SizedBox and removed default padding
                Center(
                  child: ElevatedButton(
                    onPressed: () => debugPrint("Image button pressed"),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero, // Removes the tiny default padding
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: SizedBox(
                      height: 150, // Made the button image 150x150
                      width: 150,
                      child: Image.asset(
                        'assets/img.png',
                        fit: BoxFit.cover, // Fills the 150x150 square
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                const Text("12. Plain Image.asset (no button)",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                // Bare image displayed on the page for reference
                // FIXED: Increased the height of the plain image
                Center(
                  child: Image.asset(
                    'assets/img.png',
                    height: 250, // Made the plain image taller
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}