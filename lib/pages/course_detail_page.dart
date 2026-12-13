
import 'package:flutter/material.dart';

class CourseDetailPage extends StatelessWidget {
  final String id;

  const CourseDetailPage({
    super.key,
    required this.id,
  });

  final List<Map<String, String>> courses = const [
    {
      'id': '1',
      'code': 'BSIT 101',
      'name': 'Introduction to Computing',
      'description': 'Learn the fundamentals of computers and information technology.',
    },
    {
      'id': '2',
      'code': 'BSIT 102',
      'name': 'Computer Programming 1',
      'description': 'Learn basic programming concepts and problem solving.',
    },
    {
      'id': '3',
      'code': 'BSIT 103',
      'name': 'Web Development',
      'description': 'Learn how to build and design websites.',
    },
    {
      'id': '4',
      'code': 'BSIT 104',
      'name': 'Database Management',
      'description': 'Learn how to organize, store, and manage databases.',
    },
    {
      'id': '5',
      'code': 'BSIT 105',
      'name': 'Networking 1',
      'description': 'Learn the fundamentals of computer networking.',
    },
    {
      'id': '6',
      'code': 'BSIT 106',
      'name': 'Mobile Application Development',
      'description': 'Learn how to develop mobile applications.',
    },
  ];

  Future<void> _enroll(BuildContext context, String code) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Enrollment'),
        content: Text('Do you want to enroll in $code?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Enrolled in $code.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final course = courses.firstWhere(
      (course) => course['id'] == id,
      orElse: () => {},
    );

    if (course.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Course Details'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 70),
              const SizedBox(height: 16),
              const Text(
                'Course not found',
                style: TextStyle(fontSize: 22),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to Courses'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.school,
                size: 90,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 30),

            Text(
              course['code']!,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              course['name']!,
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 24),

            const Text(
              'Course Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              course['description']!,
              style: const TextStyle(fontSize: 16),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _enroll(
                  context,
                  course['code']!,
                ),
                icon: const Icon(Icons.check_circle),
                label: const Text('Enroll'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
