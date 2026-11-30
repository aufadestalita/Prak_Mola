import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
           Positioned.fill(
           child: Image.asset('assets/walpaper.jpg',
           fit: BoxFit.cover,
           alignment: Alignment.center,
           errorBuilder: (_, __, ___) => Container(color: Colors.grey),
           ),
           ),
        
           const Positioned(top: 0,left: 0, right: 0, child: FakeStatusBar()),

           Positioned(
            top: h*0.12,
            left: size.width*0.75,
            right: size.width*0.75,
            child: const GoogleSearchWidget(),
           ),

const Positioned (
  bottom: 60,
  left: 0,
  right: 0,
  child: PageIndicator(total: 2, current: 0),
  ),

  Positioned(
    bottom: 8,
    left: 0,
    right: 0,
    child: Center(
      child: Container(
        width: size.width*0.36,
        height: 5,
        decoration: BoxDecoration(
          color: const Color(0xFF5A5A5A),
          borderRadius: BorderRadius.circular(10),
         ),
        ),
      ),
     ),
        ],
  ),
    );
  }
}

class FakeStatusBar extends StatelessWidget {
  const FakeStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
const c = Color(0xFF555555);
const textStlyle = TextStyle(color: c, fontSize: 13, fontWeight: FontWeight.w600);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        child: Row(
          children: [
            const Text('11.28', style: textStlyle),
            const Spacer(),
            const Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Vo)) LTE2', style: TextStyle(color: c, fontSize: 7, fontWeight: FontWeight.bold)),
                Text('14,53 KB/dtk', style: TextStyle(color: c, fontSize: 8, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(width: 6),
        const Icon(Icons.wifi, color: c, size: 16),
        const SizedBox(width: 4),
        const Icon(Icons.signal_cellular_alt, color: c, size: 16),
        const SizedBox(width: 2),
        const Icon(Icons.signal_cellular_alt),
        Container(
          width: 24,
          height: 12,
          padding: const EdgeInsets.all(1.5),
          decoration: BoxDecoration(
            border: Border.all(color: c, width: 1.2),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(widthFactor: 0.6,
            child: Container(decoration: BoxDecoration(
              color: c,
              borderRadius: BorderRadius.circular(1.5),
            ),
            ),
            ),
          ),
        ),
          ],
        ),
      ),
      );
  }
  }

  class GoogleSearchWidget extends StatelessWidget {
  const GoogleSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF4A4D50). withOpacity(0.95),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        children: [
          ShaderMask(
            shaderCallback: (rect) => const SweepGradient(
              colors: [
                Color(0xFFF4285F4), 
                Color(0xFFF34A853),
                Color(0xFFFBBC05),
                Color(0XFFEA4335),
                Color(0xFF4285F4),
              ],
            ).createShader(rect),
            child: const Text('G', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
            ),
          
          const Spacer(),
          const Icon(Icons.auto_awesome, color: Color(0xFFE0E0E0), size: 22),
          const SizedBox(width:22),
          const Icon(Icons.mic, color: Color(0xFFE0E0E0), size: 24),
          const SizedBox(width:22),
          const Icon(Icons.center_focus_strong, color: Color(0xFFE0E0E0), size: 22),
            ],
      ),
    );
  }
}

class PageIndicator extends StatelessWidget{
  final int total;
  final int current;
  const PageIndicator({super.key, required this.total, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i){
        final active = i == current;
        return Container(
          width: 6,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? Colors.white : Colors.white54,
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 2)],
          ),
        );
      }),
    );
  }
}