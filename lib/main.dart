import 'package:flutter/material.dart';

void main() {
  runApp(const MonazimiApp());
}

class MonazimiApp extends StatelessWidget {
  const MonazimiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مُنظِّمي',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomeScreen(),
      ),
    );
  }
}

class StudyTask {
  String title;
  String subject;
  bool isDone;

  StudyTask({required this.title, required this.subject, this.isDone = false});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<StudyTask> _tasks = [
    StudyTask(title: 'تجهيز برزنتيشن المشروع', subject: 'تطوير تطبيقات الهواتف'),
    StudyTask(title: 'مراجعة المحاضرة الثالثة', subject: 'قواعد البيانات'),
  ];

  void _showAddTaskDialog() {
    String newTitle = '';
    String newSubject = '';

    showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: const Text('مهمة دراسية جديدة'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'عنوان المهمة'),
                  onChanged: (value) => newTitle = value,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: 'اسم المادة'),
                  onChanged: (value) => newSubject = value,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إلغاء'),
              ),
              ElevatedButton(
                onPressed: () {
                  if (newTitle.isNotEmpty && newSubject.isNotEmpty) {
                    setState(() {
                      _tasks.add(StudyTask(title: newTitle, subject: newSubject));
                    });
                    Navigator.pop(context);
                  }
                },
                child: const Text('إضافة'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مُنظِّمي الدراسي 📚', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: _tasks.isEmpty
          ? const Center(child: Text('لا توجد مهام حالياً، اضغط + لإضافة مهمة'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Checkbox(
                      value: task.isDone,
                      activeColor: Colors.indigo,
                      onChanged: (bool? value) {
                        setState(() {
                          task.isDone = value ?? false;
                        });
                      },
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: task.isDone ? TextDecoration.lineThrough : null,
                        color: task.isDone ? Colors.grey : Colors.black,
                      ),
                    ),
                    subtitle: Text('المادة: ${task.subject}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          _tasks.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}