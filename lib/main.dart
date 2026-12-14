
import 'package:flutter/material.dart';

void main() {
  runApp(const GuitarProApp());
}

class GuitarProApp extends StatelessWidget {
  const GuitarProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GuitarPro AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101510),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16C784),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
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
  int selectedIndex = 0;

  final pages = const [
    HomePage(),
    LessonsPage(),
    ChordsPage(),
    PracticePage(),
    TeacherPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'GuitarPro AI 🎸',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF101510),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Басты бет',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            label: 'Сабақ',
          ),
          NavigationDestination(
            icon: Icon(Icons.music_note),
            label: 'Аккорд',
          ),
          NavigationDestination(
            icon: Icon(Icons.graphic_eq),
            label: 'Қағыс',
          ),
          NavigationDestination(
            icon: Icon(Icons.smart_toy_outlined),
            label: 'AI мұғалім',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Гитараны нөлден үйрен!',
          style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          'GuitarPro AI — сенің қазақша гитара үйретушің.',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
        const SizedBox(height: 25),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF087F50), Color(0xFF123C2C)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.music_note, size: 45),
              SizedBox(height: 15),
              Text(
                'Бүгіннен баста!',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('Күн сайын жаттығып, шеберлігіңді арттыр.'),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'Оқу бөлімдері',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const FeatureTile(
          icon: Icons.school,
          title: 'Гитара сабақтары',
          subtitle: 'Бастапқы деңгейден үйрен',
        ),
        const FeatureTile(
          icon: Icons.music_note,
          title: 'Аккордтар',
          subtitle: 'Em, Am, Dm, C, G және басқалары',
        ),
        const FeatureTile(
          icon: Icons.graphic_eq,
          title: 'Қағыс түрлері',
          subtitle: 'Ырғақ пен қағысты меңгер',
        ),
        const FeatureTile(
          icon: Icons.smart_toy,
          title: 'AI мұғалім',
          subtitle: 'Сұрақтарыңа жауап ал',
        ),
      ],
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1B261E),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF35D995), size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}

class LessonsPage extends StatelessWidget {
  const LessonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lessons = [
      '1-сабақ. Гитарамен танысу',
      '2-сабақ. Ішектердің атаулары',
      '3-сабақ. Гитараны дұрыс ұстау',
      '4-сабақ. Алғашқы аккордтар',
      '5-сабақ. Қарапайым қағыс',
      '6-сабақ. Аккорд ауыстыру',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Гитара сабақтары',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        for (final lesson in lessons)
          Card(
            child: ListTile(
              leading: const Icon(Icons.play_circle_fill,
                  color: Color(0xFF35D995)),
              title: Text(lesson),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),
      ],
    );
  }
}

class ChordsPage extends StatelessWidget {
  const ChordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final chords = {
      'Em': '022000',
      'Am': 'X02210',
      'Dm': 'XX0231',
      'C': 'X32010',
      'G': '320003',
      'D': 'XX0232',
    };

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Аккордтар әлемі 🎸',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text('Сандар — ішектердегі басу орындарын көрсетеді.'),
        const SizedBox(height: 15),
        for (final chord in chords.entries)
          Card(
            color: const Color(0xFF1B261E),
            child: ListTile(
              title: Text(
                chord.key,
                style: const TextStyle(
                  fontSize: 24,
                  color: Color(0xFF35D995),
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text('Ішектер реті: ${chord.value}'),
            ),
          ),
      ],
    );
  }
}

class PracticePage extends StatelessWidget {
  const PracticePage({super.key});

  @override
  Widget build(BuildContext context) {
    const patterns = [
      '↓  ↓  ↑  ↑  ↓  ↑',
      '↓  ↓↑  ↑↓↑',
      '↓  ↑  ↓  ↑',
      '↓  ↓  ↓  ↓',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Қағыс жаттығулары',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        for (int i = 0; i < patterns.length; i++)
          Card(
            child: ListTile(
              title: Text('Қағыс ${i + 1}'),
              subtitle: Text(
                patterns[i],
                style: const TextStyle(
                  fontSize: 23,
                  color: Color(0xFF35D995),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class TeacherPage extends StatefulWidget {
  const TeacherPage({super.key});

  @override
  State<TeacherPage> createState() => _TeacherPageState();
}

class _TeacherPageState extends State<TeacherPage> {
  final controller = TextEditingController();
  String answer =
      'Сәлем! Мен GuitarPro AI мұғалімімін. '
      'Аккордтар мен гитара туралы сұрақ қой!';

  void askTeacher() {
    final question = controller.text.trim().toLowerCase();
    if (question.isEmpty) return;

    setState(() {
      if (question.contains('аккорд') || question.contains('am')) {
        answer = 'Am аккорды: X02210. '
            'Оны асықпай басып, әр ішекті жеке тексер.';
      } else if (question.contains('қағыс')) {
        answer = 'Алдымен төмен бағыттағы қағысты үйрен. '
            'Содан кейін төмен-жоғары қағысын жаттықтыр.';
      } else if (question.contains('ішек')) {
        answer = 'Гитарада 6 ішек бар. '
            'Ең жуан ішек — E, ең жіңішке ішек — E.';
      } else {
        answer = 'Бұл — бастапқы демо мұғалім. '
            'Әзірге аккорд, қағыс және ішектер туралы сұрай аласың.';
      }
      controller.clear();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AI мұғалім 🤖',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 18),
          Card(
            color: const Color(0xFF1B261E),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(answer, style: const TextStyle(fontSize: 16)),
            ),
          ),
          const Spacer(),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Сұрағыңды жаз...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              suffixIcon: IconButton(
                icon: const Icon(Icons.send),
                onPressed: askTeacher,
              ),
            ),
            onSubmitted: (_) => askTeacher(),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
