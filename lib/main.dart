
import 'package:flutter/material.dart';

void main() {
  runApp(const CatAIManager());
}

const bg = Color(0xFF0D0D12);
const panel = Color(0xFF191923);
const purple = Color(0xFF9B72FF);

class CatAIManager extends StatelessWidget {
  const CatAIManager({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selected = 0;
  bool autoMode = false;
  bool notifications = true;
  String morePage = 'More';

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  Widget heading(String text, {String? subtitle}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text, style: const TextStyle(
            fontSize: 25, fontWeight: FontWeight.bold)),
          if (subtitle != null) ...[
            const SizedBox(height: 5),
            Text(subtitle,
              style: const TextStyle(color: Colors.white54)),
          ],
        ],
      ),
    );
  }

  Widget tile(IconData icon, String title, String subtitle,
      {VoidCallback? onTap}) {
    return Card(
      color: panel,
      child: ListTile(
        leading: Icon(icon, color: purple, size: 27),
        title: Text(title),
        subtitle: Text(subtitle,
          style: const TextStyle(color: Colors.white54)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  Widget stat(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: purple),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(
              fontSize: 23, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(
              color: Colors.white54, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget primaryButton(String title, IconData icon,
      VoidCallback action) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: action,
        icon: Icon(icon),
        label: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: purple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      homePage(),
      discoverPage(),
      studioPage(),
      schedulePage(),
      morePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('🐱 CAT AI MANAGER',
          style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () => message(
              'Notification service မချိတ်ဆက်ရသေးပါ'),
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: IndexedStack(
        index: selected,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        selectedIndex: selected,
        indicatorColor: purple.withOpacity(0.25),
        onDestinationSelected: (i) {
          setState(() => selected = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.travel_explore), label: 'Discover'),
          NavigationDestination(
            icon: Icon(Icons.video_library_outlined), label: 'Studio'),
          NavigationDestination(
            icon: Icon(Icons.calendar_month), label: 'Schedule'),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined), label: 'More'),
        ],
      ),
    );
  }

  Widget homePage() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('WELCOME BACK 👋',
          style: TextStyle(color: purple, letterSpacing: 2)),
        const SizedBox(height: 8),
        const Text('Your AI Content Manager',
          style: TextStyle(fontSize: 25,
            fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Row(children: [
          stat('Daily Target', '3', Icons.flag_outlined),
          const SizedBox(width: 10),
          stat('Created Today', '0', Icons.video_library),
        ]),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF38245F), panel]),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('🐈 FUNNY CAT AI',
                style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 10),
              const Text('AUTO MODE',
                style: TextStyle(fontSize: 24,
                  fontWeight: FontWeight.bold)),
              const Text('AI Content Discovery & Management'),
              const SizedBox(height: 15),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Enable Auto Mode'),
                subtitle: const Text(
                  'Backend connection required'),
                value: autoMode,
                activeThumbColor: purple,
                onChanged: (v) {
                  setState(() => autoMode = v);
                  message(v
                    ? 'Auto Mode ကို UI မှာ ဖွင့်ထားပါတယ်။ '
                      'Backend မချိတ်ရသေးပါ။'
                    : 'Auto Mode ပိတ်လိုက်ပါပြီ။');
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text('QUICK ACCESS',
          style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        tile(Icons.search, 'Find Hidden Content',
          'Discover interesting cat videos',
          onTap: () => setState(() => selected = 1)),
        tile(Icons.movie_creation_outlined, 'Video Studio',
          'Prepare videos for TikTok',
          onTap: () => setState(() => selected = 2)),
        tile(Icons.calendar_month, 'Content Schedule',
          'Plan your publishing times',
          onTap: () => setState(() => selected = 3)),
      ],
    );
  }

  Widget discoverPage() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        heading('CONTENT HUNTER',
          subtitle: 'Find interesting content worldwide'),
        tile(Icons.public, 'Global Discovery',
          'Search permitted public sources'),
        tile(Icons.auto_awesome, 'Hidden Gems',
          'Find lesser-known cat stories'),
        tile(Icons.trending_up, 'Trend Research',
          'Analyze topics and audience interest'),
        tile(Icons.shield_outlined, 'Copyright Review',
          'Check source and usage permissions'),
        const SizedBox(height: 15),
        primaryButton('Start Content Research',
          Icons.search, () {
            message('Research Backend ချိတ်ဆက်ရန် လိုအပ်ပါသည်');
          }),
        const SizedBox(height: 15),
        const Text(
          'ရှာဖွေတွေ့ရှိတဲ့ Video တိုင်းကို '
          'အသုံးပြုခွင့်စစ်ဆေးပြီးမှ အသုံးပြုမယ်။',
          style: TextStyle(color: Colors.white54)),
      ],
    );
  }

  Widget studioPage() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        heading('VIDEO STUDIO',
          subtitle: 'Prepare your TikTok content'),
        Container(
          height: 155,
          decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.pets, size: 55, color: purple),
                SizedBox(height: 10),
                Text('Funny Cat Video Studio'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        tile(Icons.video_file, 'Video Preparation',
          'Prepare permitted source videos'),
        tile(Icons.subtitles, 'Myanmar Subtitles',
          'Burmese captions and subtitles'),
        tile(Icons.graphic_eq, 'Voice & Audio',
          'Voiceover and audio preparation'),
        tile(Icons.image_outlined, 'Cover & Thumbnail',
          'Prepare video covers'),
        const SizedBox(height: 15),
        primaryButton('Prepare Video',
          Icons.movie_creation, () {
            message('Video Processing Backend မချိတ်ဆက်ရသေးပါ');
          }),
      ],
    );
  }

  Widget schedulePage() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        heading('CONTENT SCHEDULE',
          subtitle: 'Plan your TikTok publishing'),
        for (final item in [
          ['09:00 AM', 'Morning Video'],
          ['02:00 PM', 'Afternoon Video'],
          ['08:00 PM', 'Evening Video'],
        ])
          Card(
            color: panel,
            child: ListTile(
              leading: const Icon(Icons.schedule, color: purple),
              title: Text(item[1]),
              subtitle: Text(item[0]),
              trailing: const Text('Planned',
                style: TextStyle(color: Colors.white54)),
            ),
          ),
        const SizedBox(height: 12),
        const Text(
          'ဒီအချိန်တွေက နမူနာအချိန်များသာဖြစ်ပါတယ်။ '
          'အမှန်တကယ် Schedule လုပ်ဖို့ Backend လိုအပ်ပါတယ်။',
          style: TextStyle(color: Colors.white54)),
      ],
    );
  }

  Widget morePage() {
    if (morePage == 'Analytics') {
      return ListView(
        padding: const EdgeInsets.all(18),
        children: [
          heading('ANALYTICS'),
          tile(Icons.visibility, 'Video Views', 'Waiting for TikTok data'),
          tile(Icons.favorite, 'Likes', 'Waiting for TikTok data'),
          tile(Icons.people, 'Followers', 'Waiting for TikTok data'),
          TextButton(
            onPressed: () => setState(() => morePage = 'More'),
            child: const Text('Back'),
          ),
        ],
      );
    }

    if (morePage == 'TikTok Account') {
      return ListView(
        padding: const EdgeInsets.all(18),
        children: [
          heading('TIKTOK ACCOUNT'),
          const Card(
            color: panel,
            child: ListTile(
              leading: Icon(Icons.music_note, color: purple, size: 35),
              title: Text('TikTok'),
              subtitle: Text('Not connected'),
            ),
          ),
          const SizedBox(height: 12),
          primaryButton('Connect TikTok Account',
            Icons.link, () {
              message('Official TikTok OAuth ချိတ်ဆက်ရန် လိုအပ်ပါသည်');
            }),
          const SizedBox(height: 12),
          const Text(
            'Password ကို App ထဲမှာ မသိမ်းပါ။ '
            'Official authorization နဲ့သာ ချိတ်ဆက်မယ်။',
            style: TextStyle(color: Colors.white54)),
          TextButton(
            onPressed: () => setState(() => morePage = 'More'),
            child: const Text('Back'),
          ),
        ],
      );
    }

    if (morePage == 'Settings') {
      return ListView(
        padding: const EdgeInsets.all(18),
        children: [
          heading('SETTINGS'),
          SwitchListTile(
            title: const Text('Notifications'),
            value: notifications,
            activeThumbColor: purple,
            onChanged: (v) => setState(() => notifications = v),
          ),
          ListTile(
            title: const Text('Daily Video Target'),
            subtitle: const Text('3 videos per day'),
            leading: const Icon(Icons.flag, color: purple),
          ),
          ListTile(
            title: const Text('Language'),
            subtitle: const Text('English UI / Myanmar Content'),
            leading: const Icon(Icons.language, color: purple),
          ),
          TextButton(
            onPressed: () => setState(() => morePage = 'More'),
            child: const Text('Back'),
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        heading('MANAGEMENT',
          subtitle: 'Manage your channel'),
        tile(Icons.music_note, 'TikTok Account',
          'Connect your official account',
          onTap: () => setState(
            () => morePage = 'TikTok Account')),
        tile(Icons.analytics_outlined, 'Analytics',
          'Track channel performance',
          onTap: () => setState(
            () => morePage = 'Analytics')),
        tile(Icons.settings, 'Settings',
          'Manage app preferences',
          onTap: () => setState(
            () => morePage = 'Settings')),
        tile(Icons.info_outline, 'About',
          'Funny Cat AI Manager'),
      ],
    );
  }
}
