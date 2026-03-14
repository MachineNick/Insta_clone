import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../config/app_config.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ReelsScreen(),
    const MessagesScreen(),
    const SearchScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: AppConfig.selectedIconColor,
        unselectedItemColor: AppConfig.unselectedIconColor,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        elevation: 0,
        backgroundColor: AppConfig.backgroundColor,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              _currentIndex == 0 ? Icons.home : Icons.home_outlined,
              size: AppConfig.navigationIconSize,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Container(
              width: AppConfig.navigationIconSize,
              height: AppConfig.navigationIconSize,
              child: Image.asset(
                AppConfig.reelsIconPath,
                width: AppConfig.navigationIconSize,
                height: AppConfig.navigationIconSize,
                fit: BoxFit.contain,
                color: _currentIndex == 1 ? AppConfig.selectedIconColor : AppConfig.unselectedIconColor,
              ),
            ),
            label: 'Reels',
          ),
          BottomNavigationBarItem(
            icon: Container(
              width: AppConfig.navigationIconSize,
              height: AppConfig.navigationIconSize,
              child: Image.asset(
                AppConfig.messagesIconPath,
                width: AppConfig.navigationIconSize,
                height: AppConfig.navigationIconSize,
                fit: BoxFit.contain,
                color: _currentIndex == 2 ? AppConfig.selectedIconColor : AppConfig.unselectedIconColor,
              ),
            ),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _currentIndex == 3 ? Icons.search : Icons.search_outlined,
              size: AppConfig.navigationIconSize,
            ),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: AppConfig.profileAvatarRadius,
              backgroundColor: _currentIndex == 4 ? AppConfig.selectedIconColor : Colors.transparent,
              child: CircleAvatar(
                radius: _currentIndex == 4 ? AppConfig.profileAvatarSelectedRadius : AppConfig.profileAvatarRadius,
                backgroundImage: const NetworkImage('https://picsum.photos/100/100?random=99'),
              ),
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset('assets/instagram_logo.png', height: 40),
      ),
      body: const Center(child: Text('Search Screen')),
    );
  }
}

class ReelsScreen extends StatelessWidget {
  const ReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset('assets/instagram_logo.png', height: 40),
      ),
      body: const Center(child: Text('Reels Screen')),
    );
  }
}

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset('assets/instagram_logo.png', height: 40),
      ),
      body: const Center(child: Text('Messages Screen')),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(child: Text('Profile Screen')),
    );
  }
}

class PlayIconPainter extends CustomPainter {
  final Color color;

  PlayIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    
    // Circle path
    path.addOval(Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: size.width * 0.4,
    ));
    
    canvas.drawPath(path, paint);

    // Play triangle path
    final playPath = Path();
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final triangleSize = size.width * 0.15;
    
    playPath.moveTo(centerX - triangleSize * 0.5, centerY - triangleSize);
    playPath.lineTo(centerX + triangleSize, centerY);
    playPath.lineTo(centerX - triangleSize * 0.5, centerY + triangleSize);
    playPath.close();
    
    canvas.drawPath(playPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
