import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'CatFactScreen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  bool _isDarkMode = false;
  late AnimationController _animationController;
  late Animation<double> _runAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _runAnimation = Tween<double>(begin: -1.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const CatFactScreen()),
        );
      }
    });
  }

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _isDarkMode ? _darkTheme : _lightTheme,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: _toggleTheme,
          backgroundColor: _isDarkMode ? Colors.amber.shade700 : Colors.amber.shade300,
          child: Icon(
            _isDarkMode ? Icons.light_mode : Icons.dark_mode,
            color: _isDarkMode ? Colors.white : Colors.black87,
          ),
          tooltip: 'تبديل الثيم',
        ),
        body: GestureDetector(
          onTap: () {
            // Navigate to CatFactScreen on tap
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const CatFactScreen()),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _isDarkMode
                    ? [Colors.grey.shade900, Colors.amber.shade900]
                    : [Colors.amber.shade100, Colors.yellow.shade100],
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Center(
                      child: AnimatedBuilder(
                        animation: _runAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(_runAnimation.value * 100, 0),
                            child: Transform.translate(
                              offset: Offset(0, _runAnimation.value.abs() * -20),
                              child: Image.asset(
                                'assets/cat.png',
                                width: 200,
                                height: 200,
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  FadeInUp(
                    duration: const Duration(milliseconds: 1000),
                    child: Text(
                      'Cat Fact Fiesta 🐾',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: _isDarkMode ? Colors.white : Colors.amber.shade900,
                        fontFamily: 'Pacifico',
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),
                  FadeInUp(
                    duration: const Duration(milliseconds: 1200),
                    child: Text(
                      'اضغط للبدء!',
                      style: TextStyle(
                        fontSize: 18,
                        color: _isDarkMode ? Colors.white : Colors.black87,
                        fontFamily: 'Roboto',
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  ThemeData get _lightTheme => ThemeData(
    primaryColor: Colors.amber,
    scaffoldBackgroundColor: Colors.transparent,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.black87, fontFamily: 'Roboto'),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.amber,
      ),
    ),
  );

  ThemeData get _darkTheme => ThemeData(
    primaryColor: Colors.amber.shade700,
    scaffoldBackgroundColor: Colors.transparent,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.white, fontFamily: 'Roboto'),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.amber.shade700,
      ),
    ),
  );
}