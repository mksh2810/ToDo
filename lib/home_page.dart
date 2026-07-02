import 'dart:math';
import 'package:flutter/material.dart';
import 'utils/todo_item.dart';
import 'utils/dialog_box.dart';
import 'database/database.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();
  final _mybox = Hive.box('mybox');
  final ToDoBase db = ToDoBase();

  // Active Indian memes lists - enlarged to prevent repetition and hotlink header bypass
  final List<Map<String, String>> completionMemes = [
    {
      'dialogue': 'Jal lijiye, thak gaye honge! 🥛',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/jal-lijiye-thak-gaye-honge.jpg',
    },
    {
      'dialogue': 'Khatam, bye bye, tata, goodbye! 👋',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/khatam-bye-bye-tata-goodbye-gaya.jpg',
    },
    {
      'dialogue': 'Mogambo khush hua! 👑',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/mogambo-khush-hua.jpg',
    },
    {
      'dialogue': 'Bhai ne bola karne ka, toh karne ka! 💪',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/bhai-ne-bola-karne-ka-toh-karne-ka.jpg',
    },
    {
      'dialogue': 'Arey dada, ye toh shuru hote hi khatam ho gaya! ⚡',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/ye-toh-shuru-hote-hi-khatam-ho-gaya.jpg',
    },
    {
      'dialogue': 'Miracle miracle! Miracle miracle! 🪄',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/miracle-miracle.jpg',
    },
    {
      'dialogue': 'Wah Modi ji wah! 👏',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/wah-modiji-wah.jpg',
    },
    {
      'dialogue': 'Yeh Baburao ka style hai! 😎',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/yeh-baburao-ka-style-hai.jpg',
    },
    {
      'dialogue': 'Bhaisahab, aap convince ho gaye ya main aur bolun? 🗣️',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/bhaisahab-aap-convince-ho-gaye-ya-main-aur-bolun.jpg',
    },
    {
      'dialogue': 'Mera yashoda ka nandlala... 👶',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/dekh-raha-hai-binod-panchayat.jpg',
    },
  ];

  final List<Map<String, String>> uncompletionMemes = [
    {
      'dialogue': 'Yeh sab doglapan hai! 👿',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/yeh-sab-doglapan-hai.jpg',
    },
    {
      'dialogue': 'Tumse na ho payega! 🙃',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/beta-tumse-na-ho-payega.jpg',
    },
    {
      'dialogue': 'Kya gunda banega re tu! 🤦',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/kya-gunda-banega-re-tu.jpg',
    },
    {
      'dialogue': 'Kya karoon main? Mar jaoon? 😢',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/kya-karoon-main-mar-jaoon-meri-koi-feeling-nahi-hai.jpg',
    },
    {
      'dialogue': 'Control Uday control! 😤',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/control-uday-control.jpg',
    },
    {
      'dialogue': 'Utha le re baba, utha le! 😭',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/utha-le-re-baba.jpg',
    },
    {
      'dialogue': 'Mujhe ghar jana hai! 🏠',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/mujhe-ghar-jana-hai.jpg',
    },
    {
      'dialogue': 'Seh lenge thoda! 😔',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/seh-lenge-thoda.jpg',
    },
    {
      'dialogue': 'Mereko toh aise dhak dhak ho raha hai! 💓',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/mereko-toh-aise-dhak-dhak-hela-re-bhai.jpg',
    },
  ];

  final List<Map<String, String>> allCompletedMemes = [
    {
      'dialogue': 'Paisa hi paisa hoga! 🤑',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/paisa-hi-paisa-hoga.jpg',
    },
    {
      'dialogue': 'Dekh raha hai Binod, kaise saare task khatam kar diye! 🌾',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/dekh-raha-hai-binod-panchayat.jpg',
    },
    {
      'dialogue': 'Abhi mazaa aayega na bhido! 🎉',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/abhi-maza-aayega-na-bhido.jpg',
    },
    {
      'dialogue': 'Chilla chilla ke sabko scheme bata de! 📣',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/zor-zor-se-bolke-sabko-scheme-bata-de.jpg',
    },
    {
      'dialogue': 'All is well! 🎓',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/all-is-well-3-idiots.jpg',
    },
  ];

  Map<String, String>? currentMeme;
  String? _lastDialogue;

  // Non-repeating random selection
  Map<String, String> _getRandomMeme(List<Map<String, String>> list) {
    if (list.length <= 1) return list.first;
    List<Map<String, String>> filtered = list.where((m) => m['dialogue'] != _lastDialogue).toList();
    if (filtered.isEmpty) filtered = list;
    final chosen = filtered[Random().nextInt(filtered.length)];
    _lastDialogue = chosen['dialogue'];
    return chosen;
  }

  String _getProxyUrl(String originalUrl) {
    final encoded = Uri.encodeComponent(originalUrl);
    return 'https://wsrv.nl/?url=$encoded';
  }

  @override
  void initState() {
    if (_mybox.get('TODOLIST') == null) {
      db.createData();
    } else {
      db.loadData();
    }

    // Default welcome meme
    currentMeme = {
      'dialogue': 'Dekh raha hai Binod, kaise application start ho raha hai! 👀',
      'image': 'https://indianmemetemplates.com/wp-content/uploads/dekh-raha-hai-binod-panchayat.jpg',
    };
    _lastDialogue = currentMeme!['dialogue'];

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void checkboxChanged(bool? value, int originalIndex) {
    setState(() {
      db.todoList[originalIndex][1] = !db.todoList[originalIndex][1];

      bool isNowChecked = db.todoList[originalIndex][1];
      if (isNowChecked) {
        final now = DateTime.now();
        final hour = now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour);
        final minute = now.minute.toString().padLeft(2, '0');
        final ampm = now.hour >= 12 ? 'PM' : 'AM';

        if (db.todoList[originalIndex].length < 3) {
          db.todoList[originalIndex].add('Done at $hour:$minute $ampm');
        } else {
          db.todoList[originalIndex][2] = 'Done at $hour:$minute $ampm';
        }

        // Pick a non-repeating completion meme
        currentMeme = _getRandomMeme(completionMemes);

        // Check if all tasks are complete
        bool allDone = db.todoList.isNotEmpty && db.todoList.every((task) => task[1] == true);
        if (allDone) {
          Future.delayed(const Duration(milliseconds: 600), () {
            _showAllCompletedDialog();
          });
        }
      } else {
        if (db.todoList[originalIndex].length >= 3) {
          db.todoList[originalIndex][2] = null;
        }

        // Pick a non-repeating uncompletion meme
        currentMeme = _getRandomMeme(uncompletionMemes);
      }
    });
    db.updateData();
  }

  void saveNewTodo() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      db.todoList.add([_controller.text.trim(), false, null]);
      _controller.clear();
      Navigator.of(context).pop();

      // Reset to a fun meme when new task is added
      currentMeme = {
        'dialogue': 'Dekh raha hai Binod, ek aur task add ho gaya! 📝',
        'image': 'https://indianmemetemplates.com/wp-content/uploads/dekh-raha-hai-binod-panchayat.jpg',
      };
      _lastDialogue = currentMeme!['dialogue'];
    });
    db.updateData();
  }

  void createNewTodo() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: saveNewTodo,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  void deleteTodo(int originalIndex) {
    setState(() {
      db.todoList.removeAt(originalIndex);
    });
    db.updateData();
  }

  void _showAllCompletedDialog() {
    final meme = _getRandomMeme(allCompletedMemes);
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Center(
            child: Text(
              '🎉 Sab Khatam! 🎉',
              style: TextStyle(
                color: Color(0xFF825500),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          content: SizedBox(
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    _getProxyUrl(meme['image']!),
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 160,
                      color: Colors.amber[100],
                      child: const Center(child: Icon(Icons.emoji_events, size: 60, color: Color(0xFF825500))),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  meme['dialogue']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF141C24),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF825500),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text('Wah! Kya baat hai!', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Separate active and completed items
    final List<MapEntry<int, List>> activeTasks = [];
    final List<MapEntry<int, List>> completedTasks = [];

    for (int i = 0; i < db.todoList.length; i++) {
      if (db.todoList[i][1] == true) {
        completedTasks.add(MapEntry(i, db.todoList[i]));
      } else {
        activeTasks.add(MapEntry(i, db.todoList[i]));
      }
    }

    final totalTasks = db.todoList.length;
    final completedCount = completedTasks.length;
    final completionPercentage = totalTasks == 0 ? 0.0 : (completedCount / totalTasks);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FF),
      appBar: AppBar(
        title: const Text(
          'ToDo List',
          style: TextStyle(
            color: Color(0xFF825500),
            fontWeight: FontWeight.bold,
            fontFamily: 'Manrope',
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFFF7F9FF),
        elevation: 0,
        centerTitle: false,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: createNewTodo,
        backgroundColor: const Color(0xFFF4B860),
        foregroundColor: const Color(0xFF6F4800),
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
        icon: const Icon(Icons.add, size: 24),
        label: const Text(
          'Add Mindful Task',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      body: Stack(
        children: [
          // Scrollable view containing all lists and cards
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Section (Remaining Title & Momentum Card)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Remaining',
                          style: TextStyle(
                            color: Color(0xFF141C24),
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Manrope',
                          ),
                        ),
                        // Momentum Card
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0x80DBE3ED)),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0x05141C24),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: 44,
                                    height: 44,
                                    child: CircularProgressIndicator(
                                      value: completionPercentage,
                                      strokeWidth: 4,
                                      backgroundColor: const Color(0xFFDBE3ED),
                                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFF4B860)),
                                    ),
                                  ),
                                  Text(
                                    '${(completionPercentage * 100).toInt()}%',
                                    style: const TextStyle(
                                      color: Color(0xFF825500),
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Momentum',
                                    style: TextStyle(
                                      color: Color(0xFF141C24),
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '$completedCount of $totalTasks tasks done',
                                    style: const TextStyle(
                                      color: Color(0xFF504537),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Active Tasks Section
                  if (activeTasks.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.done_all, color: Color(0xFF825500), size: 40),
                            SizedBox(height: 8),
                            Text(
                              'Saare task khatam! Simran is living her life! 🌾',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFF827565), fontStyle: FontStyle.italic, fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    Column(
                      children: activeTasks.map((entry) {
                        return TodoItem(
                          isChecked: false,
                          todoText: entry.value[0],
                          onChanged: (val) => checkboxChanged(val, entry.key),
                          onDismissed: () => deleteTodo(entry.key),
                          onMenuPressed: () {
                            // Show options menu
                            showModalBottomSheet(
                              context: context,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                              ),
                              builder: (context) => SafeArea(
                                child: Wrap(
                                  children: [
                                    ListTile(
                                      leading: const Icon(Icons.delete, color: Color(0xFFBA1A1A)),
                                      title: const Text('Delete Task', style: TextStyle(color: Color(0xFFBA1A1A))),
                                      onTap: () {
                                        Navigator.pop(context);
                                        deleteTodo(entry.key);
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.cancel),
                                      title: const Text('Cancel'),
                                      onTap: () => Navigator.pop(context),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }).toList(),
                    ),

                  // Completed Items Header
                  if (completedTasks.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 24.0, bottom: 8.0),
                      child: Row(
                        children: [
                          const Text(
                            'Completed Items',
                            style: TextStyle(
                              color: Color(0xFF504537),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              height: 1,
                              color: const Color(0x66D4C4B2),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: completedTasks.map((entry) {
                        return TodoItem(
                          isChecked: true,
                          todoText: entry.value[0],
                          doneTime: entry.value.length >= 3 ? entry.value[2] : null,
                          onChanged: (val) => checkboxChanged(val, entry.key),
                          onDismissed: () => deleteTodo(entry.key),
                        );
                      }).toList(),
                    ),
                  ],

                  const SizedBox(height: 24),

                  // Indian Meme "Dopamine" Card
                  if (currentMeme != null)
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0x4CF9D6EB),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xCCF9D6EB)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.psychology, color: Color(0xFF715668), size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Daily Dopamine Hit',
                                style: TextStyle(
                                  color: Color(0xFF715668),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  _getProxyUrl(currentMeme!['image']!),
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(
                                    width: 80,
                                    height: 80,
                                    color: Colors.amber[100],
                                    child: const Center(
                                      child: Icon(Icons.emoji_emotions, color: Color(0xFF825500), size: 30),
                                    ),
                                  ),
                                  loadingBuilder: (context, child, progress) {
                                    if (progress == null) return child;
                                    return Container(
                                      width: 80,
                                      height: 80,
                                      color: Colors.grey[200],
                                      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    '"${currentMeme!['dialogue']}"',
                                    style: const TextStyle(
                                      color: Color(0xFF141C24),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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
