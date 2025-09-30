import 'package:flutter/material.dart';

/// HomePage
/// The main dashboard after login.
/// Contains a custom AppBar with logo/title and a GridView of feature cards.
/// Displays "University Of Mahikeng" and the logged-in user's ID.
class HomePage extends StatelessWidget {
  final String userId;

  const HomePage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: FlexibleSpaceBar(
          background: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 6.0),
                child: Image.asset(
                  'images/logo.png',
                  height: 54,
                ),
              ),
              const SizedBox(height: 2),
              // College name
              const Text(
                'University Of Mahikeng',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              // Student/Lecturer ID
              Text(
                userId.isNotEmpty ? 'ID: $userId' : '',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 6),
              // Dashboard title
              const Text(
                'Student Dashboard',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Notifications',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening Notifications...')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            tooltip: 'Profile',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening Profile...')),
              );
            },
          ),
        ],
        toolbarHeight: 148,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Optionally display the college name and user ID again at the top of the body (comment out if not desired)
            // Text(
            //   'University Of Mahikeng',
            //   style: TextStyle(
            //     color: Theme.of(context).colorScheme.primary,
            //     fontSize: 18,
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            // Text(
            //   userId.isNotEmpty ? 'ID: $userId' : '',
            //   style: TextStyle(
            //     color: Colors.grey[700],
            //     fontSize: 14,
            //   ),
            // ),
            // const SizedBox(height: 8),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                children: <Widget>[
                  DashboardCard(
                    title: 'My Timetable',
                    icon: Icons.calendar_today_outlined,
                    onTap: () {},
                  ),
                  DashboardCard(
                    title: 'Academic Records',
                    icon: Icons.school_outlined,
                    onTap: () {},
                  ),
                  DashboardCard(
                    title: 'Assignments',
                    icon: Icons.assignment_outlined,
                    onTap: () {},
                  ),
                  DashboardCard(
                    title: 'Course Materials',
                    icon: Icons.folder_open_outlined,
                    onTap: () {},
                  ),
                  DashboardCard(
                    title: 'Announcements',
                    icon: Icons.campaign_outlined,
                    onTap: () {},
                  ),
                  DashboardCard(
                    title: 'Help & Support',
                    icon: Icons.help_outline,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// DashboardCard
/// Reusable widget for interactive feature cards on the dashboard.
/// Displays an icon and title, and handles tap events.
class DashboardCard extends StatelessWidget {
  const DashboardCard({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.0),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Navigating to $title...')),
          );
          if (onTap != null) onTap!();
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              icon,
              size: 50.0,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16.0),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}