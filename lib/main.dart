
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
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int selected = 0;
  int videoCount = 0;
  String status = 'AI Engine မချိတ်ဆက်ရသေးပါ';

  void notice(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget stat(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: purple, size: 25),
            const SizedBox(height: 12),
            Text(value,
                style: const TextStyle(
                    fontSize: 23, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(color: Colors.white60)),
          ],
        ),
      ),
    );
  }

  Widget actionButton(
      String title, IconData icon, VoidCallback action) {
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('🐱 CAT AI MANAGER',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () => notice(status),
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: IndexedStack(
        index: selected,
        children: [
          dashboardPage(),
          createPage(),
          schedulePage(),
        ],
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
            icon: Icon(Icons.dashboard_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.video_call_outlined),
            label: 'Create',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Schedule',
          ),
        ],
      ),
    );
  }

  Widget dashboardPage() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('WELCOME BACK 👋',
            style: TextStyle(color: purple, letterSpacing: 2)),
        const SizedBox(height: 8),
        const Text('Your Cat Video Studio',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Row(
          children: [
            stat('Daily Target', '3', Icons.flag_outlined),
            const SizedBox(width: 12),
            stat('Created Today', '$videoCount',
                Icons.video_library_outlined),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF38245F), Color(0xFF191923)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('🐈 FUNNY CAT VIDEOS',
                  style: TextStyle(color: Colors.white70)),
              SizedBox(height: 12),
              Text('3 MINUTES',
                  style: TextStyle(
                      fontSize: 30, fontWeight: FontWeight.bold)),
              Text('တစ်နေ့ ၃ ပုဒ် • တစ်ပုဒ် ၃ မိနစ်'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text('QUICK ACTIONS',
            style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        actionButton('Create New Video', Icons.add_circle_outline, () {
          setState(() => selected = 1);
        }),
        const SizedBox(height: 12),
        actionButton('Manage Schedule', Icons.calendar_month, () {
          setState(() => selected = 2);
        }),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              const Icon(Icons.cloud_outlined, color: purple),
              const SizedBox(width: 12),
              Expanded(child: Text(status)),
            ],
          ),
        ),
      ],
    );
  }

  Widget createPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('CREATE VIDEO',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Container(
          height: 180,
          decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.pets, size: 65, color: purple),
                SizedBox(height: 12),
                Text('Funny Cat Video Studio'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text('Video Length'),
        const SizedBox(height: 8),
        const ListTile(
          tileColor: panel,
          leading: Icon(Icons.timer, color: purple),
          title: Text('3 Minutes'),
          subtitle: Text('180 seconds'),
        ),
        const SizedBox(height: 20),
        actionButton('Generate AI Video', Icons.movie_creation, () {
          notice('AI Video Engine ချိတ်ဆက်ရန် လိုအပ်ပါသည်');
        }),
        const SizedBox(height: 12),
        const Text(
          'AI Video Engine မချိတ်ဆက်ရသေးပါ။ '
          'ချိတ်ဆက်ပြီးမှ ဗီဒီယိုအမှန်တကယ် ထုတ်လုပ်နိုင်ပါမည်။',
          style: TextStyle(color: Colors.white54),
        ),
      ],
    );
  }

  Widget schedulePage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('VIDEO SCHEDULE',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        for (final time in ['09:00 AM', '02:00 PM', '08:00 PM'])
          Card(
            color: panel,
            child: ListTile(
              leading: const Icon(Icons.video_camera_back,
                  color: purple),
              title: Text('Funny Cat Video'),
              subtitle: Text(time),
              trailing: const Icon(Icons.schedule),
            ),
          ),
        const SizedBox(height: 12),
        const Text(
          'ဤအချိန်များသည် စီစဉ်ထားသော နမူနာအချိန်များသာဖြစ်သည်။ '
          'အလိုအလျောက်တင်ခြင်း မလုပ်ဆောင်သေးပါ။',
          style: TextStyle(color: Colors.white54),
        ),
      ],
    );
  }
}
