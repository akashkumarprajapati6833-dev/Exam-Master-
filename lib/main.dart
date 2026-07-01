import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() => runApp(ExamMasterApp());

class ExamMasterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exam Master - Quiz',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: QuizPage(),
    );
  }
}

class QuizQuestion {
  final int id;
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'],
      question: json['question'],
      options: List<String>.from(json['options']),
      answerIndex: json['answer_index'],
      explanation: json['explanation'] ?? '',
    );
  }
}

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<QuizQuestion> _questions = [];
  int _current = 0;
  int _score = 0;
  int? _selectedIndex;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    final raw = await rootBundle.loadString('assets/questions.json');
    final List data = json.decode(raw);
    setState(() {
      _questions = data.map((e) => QuizQuestion.fromJson(e)).toList();
    });
  }

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedIndex = index;
      _answered = true;
      if (index == _questions[_current].answerIndex) {
        _score += 1;
      }
    });
  }

  void _nextQuestion() {
    if (!_answered) return;
    if (_current + 1 < _questions.length) {
      setState(() {
        _current += 1;
        _selectedIndex = null;
        _answered = false;
      });
    } else {
      _showResult();
    }
  }

  void _showResult() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Your Score'),
        content: Text('You scored $_score / ${_questions.length}'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _restart();
            },
            child: Text('Restart'),
          ),
        ],
      ),
    );
  }

  void _restart() {
    setState(() {
      _current = 0;
      _score = 0;
      _selectedIndex = null;
      _answered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('Exam Master - Quiz')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final q = _questions[_current];

    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${_current + 1} / ${_questions.length}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(q.question, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            ...List.generate(q.options.length, (i) {
              Color? color;
              if (_answered) {
                if (i == q.answerIndex) color = Colors.green[300];
                else if (i == _selectedIndex && _selectedIndex != q.answerIndex) color = Colors.red[300];
                else color = Colors.grey[200];
              } else {
                color = Colors.white;
              }

              return Card(
                color: color,
                child: ListTile(
                  onTap: () => _selectOption(i),
                  title: Text(q.options[i]),
                ),
              );
            }),
            SizedBox(height: 16),
            if (_answered)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Explanation:', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(q.explanation),
                ],
              ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Score: $_score', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ElevatedButton(
                  onPressed: _answered ? _nextQuestion : null,
                  child: Text(_current + 1 < _questions.length ? 'Next' : 'Finish'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
