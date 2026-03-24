import 'package:flutter/material.dart';
import '../../utils/colors.dart';

class CustomBottomNavBar extends StatefulWidget {
  final Function(int) onItemSelected;
  final int initialIndex;

  const CustomBottomNavBar({
    super.key,
    required this.onItemSelected,
    this.initialIndex = 2,
  });

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  late int selectedIndex;

  final List<Map<String, dynamic>> items = [
    {'icon': Icons.menu, 'label': 'My Items', 'isImage': false},
    {'icon': 'assets/images/add_item.png', 'label': 'Add Items', 'isImage': true},
    {'icon': Icons.favorite, 'label': 'Favorites', 'isImage': false},
    {'icon': 'assets/images/setting.png', 'label': 'Setting', 'isImage': true},
  ];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double screenWidth = constraints.maxWidth;
        final double itemWidth = screenWidth / items.length;

        const double navBarHeight = 90;

        final double targetX =
            (selectedIndex * itemWidth) + (itemWidth / 2);

        return SizedBox(
          height: navBarHeight,
          child: Stack(
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween<double>(end: targetX),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                builder: (context, notchX, child) {
                  return CustomPaint(
                    size: Size(screenWidth, navBarHeight),
                    painter: NavBarPainter(notchX: notchX),
                  );
                },
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                left: selectedIndex * itemWidth,
                top: 0,
                width: itemWidth,
                height: 44,
                child: Center(
                  child: Container(
                    width: 44,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: Color(0xff4f6cff),
                      borderRadius: BorderRadius.all(Radius.circular(40)),
                      border: Border.fromBorderSide(
                        BorderSide(
                          color: Color(0xff4f6cff),
                          width: 2,
                        ),
                      ),
                    ),
                    child: Center(
                      child: items[selectedIndex]['isImage']
                          ? SizedBox(
                        width: 24,
                        height: items[selectedIndex]['label'] == 'Add Items' ? 24 : 26,
                        child: Image.asset(
                          items[selectedIndex]['icon'],
                          color: Colors.white,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.image,
                              color: Colors.white,
                              size: 20,
                            );
                          },
                        ),
                      )
                          : Icon(
                        items[selectedIndex]['icon'],
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                children: List.generate(items.length, (index) {
                  bool isSelected = selectedIndex == index;

                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                      widget.onItemSelected(index);
                    },
                    child: SizedBox(
                      width: itemWidth,
                      height: navBarHeight,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AnimatedOpacity(
                            opacity: isSelected ? 0.0 : 1.0,
                            duration: const Duration(milliseconds: 200),
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: items[index]['isImage']
                                  ? SizedBox(
                                width: 24,
                                height: items[index]['label'] == 'Add Items' ? 24 : 26,
                                child: Image.asset(
                                  items[index]['icon'],
                                  color: const Color(0xFFB7B7B7),
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(
                                      Icons.image,
                                      color: const Color(0xFFB7B7B7),
                                      size: 20,
                                    );
                                  },
                                ),
                              )
                                  : Icon(
                                items[index]['icon'],
                                color: const Color(0xFFB7B7B7),
                                size: 24,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Text(
                              items[index]['label'],
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : const Color(0xFFB7B7B7),
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}

class NavBarPainter extends CustomPainter {
  final double notchX;

  NavBarPainter({required this.notchX});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = const Color(0x0AFFFFFF)
      ..style = PaintingStyle.fill;

    Path path = Path();

    const double topOffset = 15;
    const double notchRadius = 45;
    const double notchDepth = 40;

    path.moveTo(0, topOffset);

    double startX = notchX - notchRadius;
    double endX = notchX + notchRadius;

    path.lineTo(startX, topOffset);

    path.cubicTo(
      startX + 15,
      topOffset,
      notchX - 25,
      topOffset + notchDepth,
      notchX,
      topOffset + notchDepth,
    );

    path.cubicTo(
      notchX + 25,
      topOffset + notchDepth,
      endX - 15,
      topOffset,
      endX,
      topOffset,
    );

    path.lineTo(size.width, topOffset);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant NavBarPainter oldDelegate) {
    return oldDelegate.notchX != notchX;
  }
}