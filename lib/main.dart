import 'package:flutter/material.dart';

void main() {
  runApp(const PodcastPlayerApp());
}

class PodcastPlayerApp extends StatelessWidget {
  const PodcastPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Podcast Player',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Podcast Player Designs'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Design1Screen()),
                );
              },
              child: const Text('Design 1: List View Player'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Design2Screen()),
                );
              },
              child: const Text('Design 2: Grid View Player'),
            ),
          ],
        ),
      ),
    );
  }
}

// Design 1: Vertical List with Bottom Player Controls
class Design1Screen extends StatefulWidget {
  const Design1Screen({super.key});

  @override
  State<Design1Screen> createState() => _Design1ScreenState();
}

class _Design1ScreenState extends State<Design1Screen> {
  final List<Map<String, String>> episodes = [
    {'title': 'Episode 1: Introduction', 'duration': '30 min'},
    {'title': 'Episode 2: Deep Dive', 'duration': '45 min'},
    {'title': 'Episode 3: Q&A Session', 'duration': '60 min'},
    {'title': 'Episode 4: Guest Interview', 'duration': '50 min'},
  ];

  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Podcast Player - Design 1'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: episodes.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.05,
                    vertical: 8,
                  ),
                  child: ListTile(
                    title: Text(episodes[index]['title']!),
                    subtitle: Text('Duration: ${episodes[index]['duration']}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.play_arrow),
                      onPressed: () {
                        setState(() {
                          isPlaying = !isPlaying;
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          if (!isLandscape)
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.grey[200],
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Now Playing: ${episodes[0]['title']}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const Text('Podcast Name'),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                    onPressed: () {
                      setState(() {
                        isPlaying = !isPlaying;
                      });
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.skip_next),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// Design 2: Grid Layout with Player Card
class Design2Screen extends StatefulWidget {
  const Design2Screen({super.key});

  @override
  State<Design2Screen> createState() => _Design2ScreenState();
}

class _Design2ScreenState extends State<Design2Screen> {
  final List<Map<String, String>> podcasts = [
    {'title': 'Tech Talk', 'episodes': '10 episodes'},
    {'title': 'Story Time', 'episodes': '5 episodes'},
    {'title': 'News Roundup', 'episodes': '20 episodes'},
    {'title': 'Music Vibes', 'episodes': '15 episodes'},
  ];

  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    final crossAxisCount = isLandscape ? 4 : 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Podcast Player - Design 2'),
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(screenWidth * 0.05),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: isLandscape ? 1.5 : 1.2,
              ),
              itemCount: podcasts.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.podcasts,
                        size: screenWidth * 0.1,
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        podcasts[index]['title']!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        podcasts[index]['episodes']!,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      IconButton(
                        icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                        onPressed: () {
                          setState(() {
                            isPlaying = !isPlaying;
                          });
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          if (isLandscape)
            Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      Icons.podcasts,
                      size: 48,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Now Playing: Tech Talk - Episode 1',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Text('Introduction to AI'),
                          LinearProgressIndicator(
                            value: 0.3,
                            backgroundColor: Colors.grey[300],
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                      onPressed: () {
                        setState(() {
                          isPlaying = !isPlaying;
                        });
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.skip_next),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
