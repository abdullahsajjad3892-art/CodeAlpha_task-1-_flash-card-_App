import 'package:flutter/material.dart';

void main() {
  runApp(const FlashcardApp());
}

class Flashcard {
  String question;
  String answer;

  Flashcard({required this.question, required this.answer});
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcard Quiz App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: const FlashcardHomeScreen(),
    );
  }
}

class FlashcardHomeScreen extends StatefulWidget {
  const FlashcardHomeScreen({super.key});

  @override
  State<FlashcardHomeScreen> createState() => _FlashcardHomeScreenState();
}

class _FlashcardHomeScreenState extends State<FlashcardHomeScreen> {
  // 10 Detailed CS Questions & Answers
  final List<Flashcard> _flashcards = [
    Flashcard(
      question: 'What is the difference between Process and Thread in Operating Systems?',
      answer: 'A Process is an independent executing program with its own memory space. A Thread is a lightweight subset of a process that shares memory and resources with other threads in the same process.',
    ),
    Flashcard(
      question: 'What is the difference between Stack and Heap memory?',
      answer: 'Stack memory is used for static memory allocation and stores execution threads and local variables. Heap memory is used for dynamic memory allocation where objects are created at runtime.',
    ),
    Flashcard(
      question: 'What are the main Four Pillars of Object-Oriented Programming (OOP)?',
      answer: '1. Encapsulation (data hiding)\n2. Abstraction (hiding implementation details)\n3. Inheritance (code reusability)\n4. Polymorphism (ability to take many forms)',
    ),
    Flashcard(
      question: 'What is the difference between SQL and NoSQL databases?',
      answer: 'SQL databases are relational, structured, and table-based (e.g., MySQL, PostgreSQL). NoSQL databases are non-relational, flexible, and store data as document/key-value pairs (e.g., MongoDB).',
    ),
    Flashcard(
      question: 'What is Time Complexity and Big O Notation?',
      answer: 'Time Complexity measures the total execution time of an algorithm relative to input size. Big O Notation represents the worst-case upper bound scenario of algorithm performance.',
    ),
    Flashcard(
      question: 'What is the primary difference between TCP and UDP protocols?',
      answer: 'TCP is connection-oriented, reliable, and guarantees ordered packet delivery. UDP is connectionless, faster, but does not guarantee delivery order or packet recovery.',
    ),
    Flashcard(
      question: 'What is a RESTful API and what are its standard HTTP methods?',
      answer: 'A RESTful API is an architectural style for web services. Standard HTTP methods include:\n- GET (Read)\n- POST (Create)\n- PUT/PATCH (Update)\n- DELETE (Remove)',
    ),
    Flashcard(
      question: 'What is the difference between Deadlock and Livelock in OS?',
      answer: 'Deadlock occurs when two or more processes are permanently blocked waiting for resources held by each other. Livelock occurs when processes continually change states without making progress.',
    ),
    Flashcard(
      question: 'What is Normalization in Relational Database Management Systems?',
      answer: 'Normalization is the process of organizing database tables to reduce data redundancy, eliminate anomalies, and improve data integrity across relations.',
    ),
    Flashcard(
      question: 'What is the difference between Synchronous and Asynchronous programming?',
      answer: 'Synchronous execution blocks the thread until a task finishes. Asynchronous execution allows tasks to execute in the background without blocking the main execution thread.',
    ),
  ];

  int _currentIndex = 0;
  bool _showAnswer = false;

  void _nextCard() {
    if (_flashcards.isNotEmpty) {
      setState(() {
        _currentIndex = (_currentIndex + 1) % _flashcards.length;
        _showAnswer = false;
      });
    }
  }

  void _previousCard() {
    if (_flashcards.isNotEmpty) {
      setState(() {
        _currentIndex =
            (_currentIndex - 1 + _flashcards.length) % _flashcards.length;
        _showAnswer = false;
      });
    }
  }

  void _toggleShowAnswer() {
    setState(() {
      _showAnswer = !_showAnswer;
    });
  }

  void _addOrEditFlashcard({Flashcard? card, int? index}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        final questionController =
            TextEditingController(text: card != null ? card.question : '');
        final answerController =
            TextEditingController(text: card != null ? card.answer : '');

        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            card == null ? 'Add New CS Question' : 'Edit Question',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: questionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Question',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: answerController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Answer',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                questionController.dispose();
                answerController.dispose();
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: () {
                final qText = questionController.text.trim();
                final aText = answerController.text.trim();

                if (qText.isEmpty || aText.isEmpty) return;

                setState(() {
                  if (card == null) {
                    _flashcards.add(Flashcard(
                      question: qText,
                      answer: aText,
                    ));
                  } else if (index != null) {
                    _flashcards[index] = Flashcard(
                      question: qText,
                      answer: aText,
                    );
                  }
                });

                questionController.dispose();
                answerController.dispose();
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Save Card', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _deleteFlashcard(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Flashcard?'),
          content: const Text('This question will be removed permanently.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _flashcards.removeAt(index);
                  if (_currentIndex >= _flashcards.length) {
                    _currentIndex =
                        _flashcards.isEmpty ? 0 : _flashcards.length - 1;
                  }
                  _showAnswer = false;
                });
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flashcard Quiz App',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: SafeArea(
        child: _flashcards.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'No flashcards available.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                      onPressed: () => _addOrEditFlashcard(),
                      icon: const Icon(Icons.add, color: Colors.white),
                      label: const Text('Add Flashcard', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              )
            : Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    // Header Progress Indicator & Action Buttons (Add, Edit, Delete)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.teal.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Question ${_currentIndex + 1} of ${_flashcards.length}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.teal.shade900,
                            ),
                          ),
                        ),
                        // Action Icons Row: Add (+), Edit, Delete
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline, color: Colors.teal, size: 26),
                              tooltip: 'Add New Card',
                              onPressed: () => _addOrEditFlashcard(),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit_note, color: Colors.teal, size: 26),
                              tooltip: 'Edit Card',
                              onPressed: () => _addOrEditFlashcard(
                                card: _flashcards[_currentIndex],
                                index: _currentIndex,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red, size: 24),
                              tooltip: 'Delete Card',
                              onPressed: () => _deleteFlashcard(_currentIndex),
                            ),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Flashcard Card View
                    Expanded(
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(
                              color: _showAnswer
                                  ? Colors.teal
                                  : Colors.grey.shade300,
                              width: 1.5),
                        ),
                        color: _showAnswer
                            ? Colors.teal.shade50
                            : Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Side Label (Question / Answer)
                              Text(
                                _showAnswer ? 'ANSWER' : 'QUESTION',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                  color: _showAnswer
                                      ? Colors.teal.shade800
                                      : Colors.grey.shade600,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Expanded(
                                child: Center(
                                  child: SingleChildScrollView(
                                    child: Text(
                                      _showAnswer
                                          ? _flashcards[_currentIndex].answer
                                          : _flashcards[_currentIndex].question,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 18,
                                        height: 1.4,
                                        fontWeight: FontWeight.w600,
                                        color: _showAnswer
                                            ? Colors.teal.shade900
                                            : Colors.black87,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Show / Hide Answer Action Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _toggleShowAnswer,
                        icon: Icon(_showAnswer
                            ? Icons.visibility_off
                            : Icons.visibility),
                        label: Text(
                          _showAnswer ? 'Hide Answer' : 'Show Answer',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Previous / Next Navigation Row
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              side: const BorderSide(color: Colors.teal),
                            ),
                            onPressed: _previousCard,
                            icon: const Icon(Icons.arrow_back),
                            label: const Text('Previous'),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              side: const BorderSide(color: Colors.teal),
                            ),
                            onPressed: _nextCard,
                            icon: const Icon(Icons.arrow_forward),
                            label: const Text('Next'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}