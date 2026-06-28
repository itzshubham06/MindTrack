import 'package:flutter/material.dart';

class SelfCareScreen extends StatelessWidget {
  final List<Map<String, dynamic>> selfCareItems = [
    {
      'title': 'Get Energy',
      'exercises': [
        {
          'title': 'Quick Physical Boost',
          'description': 'A quick set of exercises to increase energy and reduce fatigue.',
          'steps': [
            'Jumping Jacks (30-60 seconds) – Gets your heart rate up and blood flowing.',
            'High Knees (30 seconds) – Increases circulation and activates leg muscles.',
            'Squats (10-15 reps) – Engages large muscle groups, giving you an energy boost.',
            'Toe Touch & Side Stretches – Improves blood flow to the brain.'
          ]
        }
      ],
      'color': Colors.green,
    },
    {
      'title': 'Breathing Exercises',
      'exercises': [
        {
          'title': 'Deep Breathing (Diaphragmatic Breathing)',
          'description': 'A calming technique to reduce stress and anxiety.',
          'steps': [
            'Find a quiet and comfortable place to sit or lie down.',
            'Place one hand on your chest and the other on your belly.',
            'Inhale deeply through your nose for 4-5 seconds, expanding your belly.',
            'Hold your breath for 2-3 seconds.',
            'Exhale slowly through your mouth for 6-7 seconds.',
            'Repeat for 5-10 minutes or until you feel relaxed.'
          ]
        },
        {
          'title': '4-7-8 Breathing Technique',
          'description': 'A controlled breathing method to promote relaxation and sleep.',
          'steps': [
            'Sit in a comfortable position with your back straight.',
            'Close your eyes and take a deep breath.',
            'Inhale through your nose for 4 seconds.',
            'Hold your breath for 7 seconds.',
            'Exhale slowly through your mouth for 8 seconds.',
            'Repeat the cycle 4-8 times until you feel calm.'
          ]
        },
        {
          'title': 'Box Breathing (Square Breathing)',
          'description': 'A simple yet effective breathing technique to enhance focus and relaxation.',
          'steps': [
            'Inhale deeply through your nose for 4 seconds.',
            'Hold your breath for 4 seconds.',
            'Exhale slowly through your mouth for 4 seconds.',
            'Hold your breath again for 4 seconds.',
            'Repeat the cycle for 5 minutes or until relaxed.'
          ]
        }
      ],
      'color': Colors.blue,
    },


    {
      'title': ' Mindfulness & Cognitive Exercises',
      'exercises': [
        {
          'title': ' Mindful Breathing',
          'description': 'Mindful breathing is a simple yet powerful technique that helps you focus on the present moment by paying attention to your breath. It is a fundamental practice in mindfulness and meditation that calms the nervous system, reduces stress, and improves mental clarity.',
          'steps': [
            'Sit in a comfortable position with your back straight.',
            'Close your eyes and take a deep breath in through your nose.',
            'Exhale slowly through your mouth.',
            'Focus on the sensation of the breath moving in and out.',
            'If your mind wanders, gently bring your attention back to your breath.',
            'Repeat for 5–10 minutes.'
          ]
        },
        {
          'title':'Body Scan Meditation',
          'description':'Body Scan Meditation is a mindfulness practice that involves directing attention to different parts of the body, noticing sensations, and releasing tension.',
          'steps':[
            'Lie down or sit in a comfortable position.',
            'Close your eyes and take a few deep breaths.',
            'Focus on different parts of your body, starting from your toes and moving upward.',
            'Notice any tension or discomfort, and consciously relax those areas.',
            'Continue scanning your body until you reach the top of your head.'
          ]
        },
        {
          'title':' Mindful Observation (5-4-3-2-1 Technique)',
          'description':'The 5-4-3-2-1 technique is a simple yet powerful mindfulness exercise designed to bring you back to the present moment by engaging your senses. It is especially useful for managing anxiety, stress, and overwhelming emotions by shifting focus from intrusive thoughts to the immediate environmen',
          'steps':[
            'Look around and notice 5 things you can see.',
            'Close your eyes and focus on 4 things you can touch.',
            'Listen to 3 sounds around you.',
            'Notice 2 scents you can smell.',
            'Focus on 1 taste (it could be your breath or a sip of tea).'
          ]
        }
      ],
      'color': Colors.lightBlueAccent,
    },

  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          'Self-Care',
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: selfCareItems.length,
          itemBuilder: (context, index) {
            final item = selfCareItems[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExerciseDetailScreen(
                      title: item['title'],
                      exercises: List<Map<String, dynamic>>.from(item['exercises']),
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: item['color'],
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item['title'],
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${item['exercises'].length} EXERCISES',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
class ExerciseDetailScreen extends StatefulWidget {
  final String title;
  final List<Map<String, dynamic>> exercises;

  ExerciseDetailScreen({required this.title, required this.exercises});

  @override
  _ExerciseDetailScreenState createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  Set<Map<String, dynamic>> favoriteExercises = {}; // Store favorite exercises

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade200,
      appBar: AppBar(
        backgroundColor: Colors.purple.shade700,
        elevation: 0,
        title: Text(
          widget.title,
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            "${widget.exercises.length} EXERCISES",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          // 🟥 Show Favorite Exercises Section
          if (favoriteExercises.isNotEmpty) ...[
            const Text(
              "Favorite Exercises",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(
              height: 120, // Adjust height for favorites
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: favoriteExercises.length,
                itemBuilder: (context, index) {
                  final favExercise = favoriteExercises.elementAt(index);
                  return Card(
                    color: Colors.orange.shade200,
                    margin: const EdgeInsets.all(8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            favExercise['title'],
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                favoriteExercises.remove(favExercise);
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
          ],

          Expanded(
            child: ListView.builder(
              itemCount: widget.exercises.length,
              itemBuilder: (context, index) {
                final exercise = widget.exercises[index];

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: const Icon(Icons.fitness_center, color: Colors.purple),
                    title: Text(
                      exercise['title'],
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(exercise['description']),
                    trailing: IconButton(
                      icon: Icon(
                        favoriteExercises.contains(exercise)
                            ? Icons.favorite // If already in favorites, show filled heart
                            : Icons.favorite_border, // Otherwise, show empty heart
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          if (favoriteExercises.contains(exercise)) {
                            favoriteExercises.remove(exercise); // Remove if already added
                          } else {
                            favoriteExercises.add(exercise); // Add if not already there
                          }
                        });
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ExerciseStepsScreen(
                            title: exercise['title'],
                            description: exercise['description'],
                            steps: List<String>.from(exercise['steps']),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ExerciseStepsScreen extends StatelessWidget {
  final String title;
  final String description;
  final List<String> steps;

  ExerciseStepsScreen({required this.title, required this.description, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(title, style: const TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.purple),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 20),
            Text(
              "Steps:",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.purple),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: steps.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.purple,
                      child: Text(
                        "${index + 1}",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(steps[index], style: const TextStyle(fontSize: 16)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
