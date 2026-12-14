
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://gqwmiyqezsmaibgdhblc.supabase.co',
    publishableKey: 'sb_publishable_ubrdBTbBs01qsLbr41B2Ew_H7WLFYR1',
  );

  runApp(const OrzunoApp());
}

class OrzunoApp extends StatelessWidget {
  const OrzunoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ORZUNO',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF080812),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF7657FF),
          secondary: Color(0xFF00D5FF),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final pages = const [
    FeedPage(),
    ExplorePage(),
    CreatePage(),
    InboxPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF11111F),
        indicatorColor: const Color(0xFF7657FF).withOpacity(0.25),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline, size: 30),
            label: 'Create',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Inbox',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              const Text(
                'ORZUNO',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none),
              ),
            ],
          ),
        ),
        Expanded(
          child: PageView(
            scrollDirection: Axis.vertical,
            children: const [
              VideoCard(
                username: '@dream_creator',
                caption: 'Dream big. Create your future. ✨',
                color: Color(0xFF28205B),
              ),
              VideoCard(
                username: '@world_traveller',
                caption: 'Discover the beauty of our world 🌍',
                color: Color(0xFF123C50),
              ),
              VideoCard(
                username: '@creative_mind',
                caption: 'Your imagination has no limits 🚀',
                color: Color(0xFF51234D),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class VideoCard extends StatelessWidget {
  final String username;
  final String caption;
  final Color color;

  const VideoCard({
    super.key,
    required this.username,
    required this.caption,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, const Color(0xFF090914)],
        ),
      ),
      child: Stack(
        children: [
          const Center(
            child: Icon(
              Icons.play_circle_outline,
              size: 76,
              color: Colors.white70,
            ),
          ),
          Positioned(
            left: 18,
            right: 12,
            bottom: 22,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        username,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(caption),
                    ],
                  ),
                ),
                const Column(
                  children: [
                    Icon(Icons.favorite_border, size: 30),
                    SizedBox(height: 20),
                    Icon(Icons.mode_comment_outlined, size: 28),
                    SizedBox(height: 20),
                    Icon(Icons.share_outlined, size: 28),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Explore ORZUNO 🌍',
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class CreatePage extends StatelessWidget {
  const CreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.cloud_upload_outlined, size: 75),
          const SizedBox(height: 18),
          const Text('Create something amazing'),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Upload video'),
          ),
        ],
      ),
    );
  }
}

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Messages', style: TextStyle(fontSize: 25)),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 42,
            child: Icon(Icons.person, size: 45),
          ),
          SizedBox(height: 15),
          Text(
            'ORZUNO Creator',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text('@your_username'),
        ],
      ),
    );
  }
}
