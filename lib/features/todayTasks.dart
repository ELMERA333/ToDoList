// lib/features/today_tasks.dart
import 'package:flutter/material.dart';

class TodayTasks extends StatefulWidget {
  const TodayTasks({super.key});

  @override
  State<TodayTasks> createState() => _TodayTasksState();
}

class _TodayTasksState extends State<TodayTasks> {
  final List<Map<String, dynamic>> tasks = List.generate(6, (i) => {
        'title': 'Task ${i + 1}',
        'desc': 'This is task number ${i + 1}',
        'status': i % 3 == 0 ? 'In Progress' : (i % 3 == 1 ? 'Done' : 'Pending'),
      });

  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF1AA55A);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: accent,
        title: const Text('Tasks'),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () => _showFilterSheet(context)),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search tasks...'),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: tasks.length,
              itemBuilder: (context, i) {
                final t = tasks[i];
                if (searchController.text.isNotEmpty &&
                    !t['title'].toLowerCase().contains(searchController.text.toLowerCase())) {
                  return const SizedBox.shrink();
                }
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${i + 1}')),
                    title: Text(t['title']),
                    subtitle: Text('${t['desc']} • ${t['status']}'),
                    trailing: PopupMenuButton(
                      itemBuilder: (_) => [
                        const PopupMenuItem(value: 'edit', child: Text('Edit')),
                        const PopupMenuItem(value: 'delete', child: Text('Delete')),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        String selected = 'All';
        return StatefulBuilder(builder: (c, setS) {
          return Container(
            padding: const EdgeInsets.all(16),
            height: 260,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Filter', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: ['All', 'Pending', 'In Progress', 'Done'].map((e) {
                    final sel = selected == e;
                    return ChoiceChip(
                      label: Text(e),
                      selected: sel,
                      onSelected: (_) => setS(() => selected = e),
                    );
                  }).toList(),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Apply Filter'),
                  ),
                )
              ],
            ),
          );
        });
      },
    );
  }
}
