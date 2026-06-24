import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

void main() {
  runApp(const CareerNavigatorApp());
}

class CareerNavigatorApp extends StatelessWidget {
  const CareerNavigatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareerNavigator AI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const CareerScreen(),
    );
  }
}

class CareerScreen extends StatefulWidget {
  const CareerScreen({super.key});

  @override
  State<CareerScreen> createState() => _CareerScreenState();
}

class _CareerScreenState extends State<CareerScreen> {
  final TextEditingController _skillsController = TextEditingController();
  final TextEditingController _goalController = TextEditingController();
  String _academicYear = '1st Year';
  String _roadmapResult = "";
  bool _isLoading = false;

  Future<void> _generateRoadmap() async {
    setState(() {
      _isLoading = true;
      _roadmapResult = "";
    });

    try {
      final model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: 'YOUR_API_KEY_HERE', // استبدلي هذا بمفتاح API حقيقي إذا توفر
      );

      final prompt = '''
        [SYSTEM ROLE]
        You are 'CareerNavigator AI', an expert career mentor specializing in Artificial Intelligence.
        [USER DATA]
        - Skills: ${_skillsController.text}
        - Academic Year: $_academicYear
        - Career Goal: ${_goalController.text}
        [INSTRUCTIONS]
        1. Provide a 3-stage roadmap: "Foundation", "Specialization", and "Professional Entry".
        2. Format in clean Markdown.
      ''';

      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);

      setState(() {
        _roadmapResult = response.text ?? "No roadmap generated.";
      });
    } catch (e) {
      setState(() {
        _roadmapResult = """
### Career Roadmap (Simulated)
1. **Foundation:** Focus on Python and Mathematics.
2. **Specialization:** Deep Dive into AI/ML frameworks.
3. **Professional Entry:** Build a portfolio project.
*Note: Service temporarily unavailable due to network restrictions.*
""";
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("CareerNavigator AI")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text("Your Skills"),
            TextField(controller: _skillsController),
            const SizedBox(height: 15),
            const Text("Academic Year"),
            DropdownButton<String>(
              value: _academicYear,
              isExpanded: true,
              items: [
                '1st Year',
                '2nd Year',
                '3rd Year',
                '4th Year',
                'Graduate'
              ].map((String value) {
                return DropdownMenuItem<String>(
                    value: value, child: Text(value));
              }).toList(),
              onChanged: (val) => setState(() => _academicYear = val!),
            ),
            const SizedBox(height: 15),
            const Text("Career Goal"),
            TextField(controller: _goalController),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: _isLoading ? null : _generateRoadmap,
              child: _isLoading
                  ? const CircularProgressIndicator()
                  : const Text("Generate Roadmap"),
            ),
            const SizedBox(height: 30),
            if (_roadmapResult.isNotEmpty)
              Container(
                height: 300,
                child: Markdown(data: _roadmapResult),
              ),
          ],
        ),
      ),
    );
  }
}
