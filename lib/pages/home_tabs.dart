
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeTabs extends StatefulWidget {
  final String studentName;

  const HomeTabs({
    super.key,
    required this.studentName,
  });

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  int _selectedIndex = 0;

  final List<Map<String, String>> courses = [
    {'id': '1', 'code': 'BSIT 101', 'name': 'Introduction to Computing'},
    {'id': '2', 'code': 'BSIT 102', 'name': 'Computer Programming 1'},
    {'id': '3', 'code': 'BSIT 103', 'name': 'Web Development'},
    {'id': '4', 'code': 'BSIT 104', 'name': 'Database Management'},
    {'id': '5', 'code': 'BSIT 105', 'name': 'Networking 1'},
    {'id': '6', 'code': 'BSIT 106', 'name': 'Mobile Application Development'},
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildCourses(),
      _buildSearch(),
      _buildProfile(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus App'),
        centerTitle: true,
      ),

      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.book),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildCourses() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];

        return Card(
          child: ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.school),
            ),
            title: Text(course['code']!),
            subtitle: Text(course['name']!),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              context.push('/courses/${course['id']}');
            },
          ),
        );
      },
    );
  }

  Widget _buildSearch() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 70),
          SizedBox(height: 16),
          Text(
            'Search Courses',
            style: TextStyle(fontSize: 22),
          ),
          SizedBox(height: 8),
          Text('Search feature coming soon.'),
        ],
      ),
    );
  }

  Widget _buildProfile() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 45,
            child: Icon(Icons.person, size: 50),
          ),
          const SizedBox(height: 16),

          Text(
            widget.studentName.isEmpty
                ? 'Student Profile'
                : widget.studentName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),
          const Text('Welcome to Campus App!'),
          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Sign Out'),
                  content: const Text(
                    'Are you sure you want to sign out?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () =>
                          Navigator.pop(context, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () =>
                          Navigator.pop(context, true),
                      child: const Text('Sign Out'),
                    ),
                  ],
                ),
              );

              if (confirm == true && context.mounted) {
                context.go('/signup');
              }
            },
            icon: const Icon(Icons.logout),
            label: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
