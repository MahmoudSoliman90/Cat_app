import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../models/cat_data.dart';
import '../models/cat_model.dart';
import '../widgets/CatFactWidget.dart';

class CatFactScreen extends StatefulWidget {
  const CatFactScreen({super.key});

  @override
  State<CatFactScreen> createState() => _CatFactScreenState();
}

class _CatFactScreenState extends State<CatFactScreen> with SingleTickerProviderStateMixin {
  CatFact? _catFact;
  bool _loading = false;
  bool _isDarkMode = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _loadFact();
  }

  Future<void> _loadFact() async {
    setState(() => _loading = true);
    try {
      final fact = await getCatFact();
      setState(() => _catFact = fact);
      _animationController.forward(from: 0);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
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
          tooltip: 'Toggle Theme',
        ),
        body: Container(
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
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  _buildAppBar(),
                  Expanded(
                    child: Center(
                      child: _loading && _catFact == null
                          ? const CircularProgressIndicator()
                          : _catFact == null
                          ? BounceInDown(
                        child: Text(
                          'Press the button to get a cat fact 🐾',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: _isDarkMode ? Colors.white : Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
                          : FadeIn(
                        controller: (controller) => _animationController = controller,
                        child: _buildFactCard(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildFactButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: BounceInDown(
        child: Text(
          '🐱 Cat Fact Fiesta',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: _isDarkMode ? Colors.white : Colors.amber.shade900,
            fontFamily: 'Pacifico',
          ),
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildFactCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      constraints: const BoxConstraints(maxHeight: 400),
      decoration: BoxDecoration(
        color: _isDarkMode ? Colors.grey.shade800 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _isDarkMode ? Colors.black45 : Colors.grey.shade300,
            offset: const Offset(5, 5),
            blurRadius: 10,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: _isDarkMode ? Colors.grey.shade900 : Colors.white,
            offset: const Offset(-5, -5),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: CatFactWidget(
          fact: _catFact!.fact,
          length: _catFact!.length,
        ),
      ),
    );
  }

  Widget _buildFactButton() {
    return ScaleTransition(
      scale: Tween<double>(begin: 1.0, end: 0.95).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeInOut,
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: _loading ? null : _loadFact,
          icon: const Icon(Icons.pets, color: Colors.white),
          label: Text(
            _loading ? 'Loading...' : 'Paw Another Fact!',
            style: const TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontFamily: 'Roboto',
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: _isDarkMode ? Colors.amber.shade700 : Colors.amber,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 5,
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