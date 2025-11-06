// lib/features/home.dart
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Map<String, dynamic>> tasks = [
    {'title': 'Buy groceries', 'subtitle': 'Milk, Eggs, Bread', 'done': false},
    {'title': 'Finish report', 'subtitle': 'Due tomorrow', 'done': false},
    {'title': 'Call Sara', 'subtitle': 'Check project', 'done': true},
  ];

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF1AA55A);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: accent,
        title: Row(
          children: [
            const CircleAvatar(radius: 16, backgroundImage: AssetImage('assets/flag.png')),
            const SizedBox(width: 8),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('Hello', style: TextStyle(fontSize: 12)),
              Text('Ahmed Saber', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ])
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () => Navigator.pushNamed(context, '/today_tasks')),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Progress card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                      Text('Your Today\'s Tasks', style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 6),
                      Text('80%'),
                    ]),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/today_tasks'),
                    style: ElevatedButton.styleFrom(backgroundColor: accent),
                    child: const Text('View Tasks'),
                  )
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Tasks list preview
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, i) {
                  final t = tasks[i];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    child: ListTile(
                      leading: Checkbox(value: t['done'], onChanged: (v) => setState(() => t['done'] = v)),
                      title: Text(t['title']),
                      subtitle: Text(t['subtitle']),
                      trailing: IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: accent,
        onPressed: () {
          // Add new task quickly
          _showAddTaskDialog(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final TextEditingController c = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Task'),
        content: TextField(controller: c, decoration: const InputDecoration(hintText: 'Task title')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (c.text.trim().isNotEmpty) {
                setState(() => tasks.add({'title': c.text.trim(), 'subtitle': '', 'done': false}));
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          )
        ],
      ),
    );
  }
}
