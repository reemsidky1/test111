import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainNavigation(),
    );
  }
}

/// Bottom Navigation Controller
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  int currentIndex = 0;

  final pages = const [
    PerformanceScreen(),
    ReviewsPage(),
    NotificationPage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0F172A),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile"
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.description),
              label: "My Reviews"
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.notifications),
              label: "Notifications"
          ),
        ],
      ),
    );
  }
}

class PerformanceScreen extends StatelessWidget {
  const PerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        centerTitle: true,
        title: const Text("Performance Review",style: TextStyle(
              color: Colors.white,)),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.settings),
          )
        ],
      ),

      /// Scrollable Screen
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: const [

              ProfileSection(),

              SizedBox(height: 20),

              ReviewSection(),

              SizedBox(height: 20),

              ManagerComment(),

              SizedBox(height: 40)

            ],
          ),
        ),
      ),
    );
  }
}

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Stack(
          children: [

            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                  "https://randomuser.me/api/portraits/women/44.jpg"
              ),
            ),

            Positioned(
              bottom: 4,
              right: 4,
              child: Container(
                height: 14,
                width: 14,
                decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle
                ),
              ),
            )

          ],
        ),

        const SizedBox(height: 10),

        const Text(
          "Sara Mahmoud",
          style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold
          ),
        ),

        const Text(
          "Senior Software Engineer",
          style: TextStyle(color: Colors.grey),
        ),

        const SizedBox(height: 6),

        const Text(
          "Employee ID: #12345",
          style: TextStyle(color: Colors.blue),
        ),

      ],
    );
  }
}

class ReviewSection extends StatelessWidget {
  const ReviewSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Text(
              "Latest Review",
              style: TextStyle(color: Colors.white,fontSize: 16),
            ),

            Text(
              "October 2023",
              style: TextStyle(color: Colors.blue),
            ),

          ],
        ),

        SizedBox(height: 15),

        RatingBar(title: "Attendance", value: 0.98, score: "98%"),
        RatingBar(title: "Work Quality", value: 0.96, score: "4.8/5.0"),
        RatingBar(title: "Team Collaboration", value: 0.90, score: "4.5/5.0"),
        RatingBar(title: "Productivity", value: 0.84, score: "4.2/5.0"),

      ],
    );
  }
}

/// Animated Progress Bar
class RatingBar extends StatefulWidget {

  final String title;
  final double value;
  final String score;

  const RatingBar({
    super.key,
    required this.title,
    required this.value,
    required this.score,
  });

  @override
  State<RatingBar> createState() => _RatingBarState();
}

class _RatingBarState extends State<RatingBar>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 800)
    );

    animation = Tween<double>(
        begin: 0,
        end: widget.value
    ).animate(controller);

    controller.forward();
  }

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Text(widget.title,
                style: const TextStyle(color: Colors.white)
            ),

            Text(widget.score,
                style: const TextStyle(color: Colors.white)
            ),

          ],
        ),

        const SizedBox(height: 6),

        AnimatedBuilder(
          animation: animation,
          builder: (context, child) {

            return LinearProgressIndicator(
              value: animation.value,
              minHeight: 6,
              backgroundColor: Colors.grey.shade800,
              color: Colors.blue,
            );
          },
        ),

        const SizedBox(height: 14)

      ],
    );
  }
}

class ManagerComment extends StatelessWidget {
  const ManagerComment({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16)
      ),

      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Manager's Comments",
            style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold
            ),
          ),

          SizedBox(height: 10),

          Text(
            "Sara has consistently exceeded expectations this month, particularly in her leadership during the cloud migration project.",
            style: TextStyle(color: Colors.white70),
          ),

        ],
      ),
    );
  }
}

class ReviewsPage extends StatelessWidget {
  const ReviewsPage({super.key});

  @override
  Widget build(BuildContext context) {

    return const Scaffold(
      backgroundColor: Color(0xFF0F172A),
      body: Center(
        child: Text(
          "My Reviews Page",
          style: TextStyle(color: Colors.white,fontSize: 20),
        ),
      ),
    );
  }
}

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {

    return const Scaffold(
      backgroundColor: Color(0xFF0F172A),
      body: Center(
        child: Text(
          "Notifications Page",
          style: TextStyle(color: Colors.white,fontSize: 20),
        ),
      ),
    );
  }
}