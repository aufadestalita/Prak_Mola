import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
  runApp(const HomeScreenApp());
}

class HomeScreenApp extends StatelessWidget {
  const HomeScreenApp({super.key});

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
      backgroundColor: const Color(0xFFF1EEEA),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/wallpaper.jpg',
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
              errorBuilder: (_, __, ___) => Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFF7F4F1), Color(0xFFBDB8B2)],
                  ),
                ),
              ),
            ),
          ),

          Positioned(top: 0, left: 0, right: 0, child: FakeStatusBar()),

          Positioned(
            top: h * 0.127,
            left: size.width * 0.075,
            right: size.width * 0.075,
            child: const GoogleSearchWidget(),
          ),

          Positioned(
            top: h * 0.818,
            left: 0,
            right: 0,
            child: const PageIndicator(total: 2, current: 0),
          ),

          Positioned(
            top: h * 0.88,
            left: size.width * 0.06,
            right: size.width * 0.06,
            child: const FavoriteBar(),
          ),

          Positioned(
            bottom: 8,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: size.width * 0.36,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFF3A3A3A),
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
    const c = Colors.white;
    const shadow = [Shadow(color: Colors.black26, blurRadius: 2)];

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        child: Row(
          children: [
            const Text('14.12',
                style: TextStyle(
                    color: c,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    shadows: shadow)),
            const SizedBox(width: 14),
            const Icon(Icons.whatshot_outlined, size: 0),
            const Icon(Icons.call, color: c, size: 17, shadows: shadow),
            const SizedBox(width: 10),
            const Icon(Icons.chat_bubble, color: c, size: 17, shadows: shadow),
            const SizedBox(width: 10),
            const Text('G',
                style: TextStyle(
                    color: c,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    shadows: shadow)),
            const SizedBox(width: 14),
            Container(
              width: 5,
              height: 5,
              decoration:
                  const BoxDecoration(color: c, shape: BoxShape.circle),
            ),
            const Spacer(),
            const Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Vo))  LTE2',
                    style: TextStyle(color: c, fontSize: 7, shadows: shadow)),
                Text('19,84 KB/dtk',
                    style: TextStyle(color: c, fontSize: 8, shadows: shadow)),
              ],
            ),
            const SizedBox(width: 6),
            const Icon(Icons.wifi, color: c, size: 17, shadows: shadow),
            const SizedBox(width: 6),
            const Icon(Icons.signal_cellular_alt,
                color: c, size: 17, shadows: shadow),
            const SizedBox(width: 4),
            const Icon(Icons.signal_cellular_alt,
                color: c, size: 17, shadows: shadow),
            const SizedBox(width: 8),
            Container(
              width: 26,
              height: 12,
              padding: const EdgeInsets.all(1.5),
              decoration: BoxDecoration(
                border: Border.all(color: c, width: 1.2),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: 0.3,
                  child: Container(
                    decoration: BoxDecoration(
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
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF3C3E40),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        children: [
          ShaderMask(
            shaderCallback: (rect) => const SweepGradient(
              colors: [
                Color(0xFF4285F4),
                Color(0xFF34A853),
                Color(0xFFFBBC05),
                Color(0xFFEA4335),
                Color(0xFF4285F4),
              ],
            ).createShader(rect),
            child: const Text('G',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900)),
          ),
          const Spacer(),
          const Icon(Icons.search, color: Color(0xFFD0D0D0), size: 26),
          const SizedBox(width: 26),
          const Icon(Icons.mic, color: Color(0xFFD0D0D0), size: 26),
          const SizedBox(width: 26),
          const Icon(Icons.center_focus_strong,
              color: Color(0xFFD0D0D0), size: 26),
        ],
      ),
    );
  }
}

class PageIndicator extends StatelessWidget {
  final int total;
  final int current;
  const PageIndicator({super.key, required this.total, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final active = i == current;
        return Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 5),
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

class FavoriteBar extends StatelessWidget {
  const FavoriteBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppIcon(
          icon: Icons.business_center,
          background: Color(0xFF3DDC84),
          badge: true,
        ),
        AppIcon(
          label: 'LINE',
          background: Color(0xFF4CC764),
          iconColor: Colors.white,
        ),
        AppIcon(
          icon: Icons.graphic_eq,
          background: Color(0xFF1ED760),
          iconColor: Colors.black,
          border: Colors.black,
        ),
        AppIcon(
          icon: Icons.phone,
          background: Color(0xFF3DDC84),
        ),
      ],
    );
  }
}

class AppIcon extends StatelessWidget {
  final IconData? icon;
  final String? label;
  final Color background;
  final Color iconColor;
  final Color? border;
  final bool badge;

  const AppIcon({
    super.key,
    this.icon,
    this.label,
    required this.background,
    this.iconColor = Colors.white,
    this.border,
    this.badge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 66,
          height: 66,
          decoration: BoxDecoration(
            color: background,
            shape: BoxShape.circle,
            border: border != null ? Border.all(color: border!, width: 5) : null,
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
          ),
          child: Center(
            child: label != null
                ? Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(label!,
                        style: TextStyle(
                            color: background,
                            fontWeight: FontWeight.w900,
                            fontSize: 13)),
                  )
                : Icon(icon, color: iconColor, size: 36),
          ),
        ),
        if (badge)
          Positioned(
            top: -4,
            right: -6,
            child: Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                color: Color(0xFFA8E6B8),
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}