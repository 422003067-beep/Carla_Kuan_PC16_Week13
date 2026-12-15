import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// Root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Facebook',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

// Main Facebook Home Screen.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Facebook'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1877F2),
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Facebook title and top action icons.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  const Text(
                    'facebook',
                    style: TextStyle(
                      color: Color(0xFF1877F2),
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.add_box_outlined, size: 25),
                  const SizedBox(width: 15),
                  const Icon(Icons.search, size: 25),
                  const SizedBox(width: 15),
                  const Icon(Icons.messenger_outline, size: 25),
                ],
              ),
            ),

            // Navigation icons.
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.home_outlined, size: 25),
                  Icon(Icons.ondemand_video_outlined, size: 25),
                  Icon(Icons.people_outline, size: 25),
                  Icon(Icons.storefront_outlined, size: 25),
                  Icon(Icons.account_circle_outlined, size: 25),
                ],
              ),
            ),

            const Divider(height: 1),

            // Create a post section.
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const Icon(Icons.account_circle, size: 28),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "What's on your mind?",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.photo_library_outlined),
                ],
              ),
            ),

            // Story cards.
            SizedBox(
              height: 105,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: [
                  StoryCard(isCreateStory: true),
                  StoryCard(),
                  StoryCard(),
                  StoryCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable story card widget.
class StoryCard extends StatelessWidget {
  final bool isCreateStory;

  const StoryCard({super.key, this.isCreateStory = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12),
      ),
      child: isCreateStory
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.add_circle,
                  color: Color(0xFF1877F2),
                  size: 28,
                ),
                const Text('Create story', style: TextStyle(fontSize: 10)),
              ],
            )
          : null,
    );
  }
}
