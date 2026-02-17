import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:shoe_shop/utils/responsive.dart'; // Ensure this path is correct

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Logic to calculate the horizontal padding for the grid
    // On Desktop, we increase padding to force only 2 items to fit comfortably
    double sidePadding = context.responsiveValue(
      mobile: 16,
      tablet: 40,
      desktop: MediaQuery.of(context).size.width * 0.15, // 15% padding on each side
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          const HeaderSection(),
          
          // Wrapping the Banner in MaxWidth so it doesn't get too wide
          SliverToBoxAdapter(
            child: MaxWidth(
              child: const AnimatedBanner(),
            ),
          ),

          SliverToBoxAdapter(
            child: MaxWidth(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  "Our Collection",
                  style: TextStyle(
                    fontSize: context.responsiveValue(mobile: 24, desktop: 32),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          // 2. PRODUCT GRID: Dynamic padding and column count
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: sidePadding),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                // Force 2 columns on Desktop/Tablet, 1 on Mobile
                crossAxisCount: context.isMobile ? 1 : 2, 
                mainAxisSpacing: 30,
                crossAxisSpacing: 30,
                mainAxisExtent: 380, 
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => const ProductCard(),
                childCount: 6,
              ),
            ),
          ),
          
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

// --- RESPONSIVE HEADER ---
class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});
  
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      floating: true,
      pinned: true,
      backgroundColor: Colors.white.withOpacity(0.9),
      elevation: 0,
      // On mobile, we use a Drawer icon; on desktop, we show links
      leading: context.isMobile ? const Icon(Icons.menu, color: Colors.black) : null,
      title: Row(
        mainAxisAlignment: context.isMobile ? MainAxisAlignment.end : MainAxisAlignment.center,
        children: [
          const Icon(Icons.bolt, color: Colors.orange, size: 30),
          if (!context.isMobile) ...[
            const SizedBox(width: 30),
            _navLink('Shop'),
            _navLink('Cart'),
            _navLink('Checkout'),
            _navLink('Contact'),
          ],
          if (context.isMobile) const SizedBox(width: 10),
        ],
      ),
    );
  }

  Widget _navLink(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Text(title, style: const TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.w600)),
    );
  }
}

// --- RESPONSIVE BANNER ---
class AnimatedBanner extends StatelessWidget {
  const AnimatedBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.responsiveValue(mobile: 300, tablet: 400, desktop: 450),

      decoration: BoxDecoration(
        color: Colors.orange.shade400,
        borderRadius: BorderRadius.circular(context.isMobile ? 20 : 40),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(context.isMobile ? 20 : 40),
        child: Stack(
          children: [
            Positioned(
              left: context.responsiveValue(mobile: 20, desktop: 60),
              top: 0,
              bottom: 0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Be ', style: TextStyle(fontSize: context.isMobile ? 30 : 50, color: Colors.white)),
                  SizedBox(
                    width: context.isMobile ? 200 : 400, 
                    height: context.isMobile ? 60 : 120,
                    child: AnimatedTextKit(
                      repeatForever: true,
                      animatedTexts: [
                        RotateAnimatedText('AWESOME', 
                          textStyle: TextStyle(fontSize: context.isMobile ? 35 : 70, fontWeight: FontWeight.bold, color: Colors.white)),
                        RotateAnimatedText('OPTIMISTIC', 
                          textStyle: TextStyle(fontSize: context.isMobile ? 35 : 70, fontWeight: FontWeight.bold, color: Colors.white)),
                        RotateAnimatedText('DIFFERENT', 
                          textStyle: TextStyle(fontSize: context.isMobile ? 35 : 70, fontWeight: FontWeight.bold, color: Colors.white)),
                      
                      
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                      ),
                      child: const Text("SHOP NOW", style: TextStyle(color: Colors.white, letterSpacing: 1.5)),
                    )
                ],
              ),
            ),
           
           Positioned(
              right: context.responsiveValue(mobile: -10, tablet: 20, desktop: 40), // Pull it slightly off-screen on mobile for style
              top: 0,
              bottom: 0,
              child: _LoopingShoe(
                // Passing responsive size to the shoe widget
                size: context.responsiveValue(mobile: 180, tablet: 300, desktop: 400),
              ),
            ),
           
          ],
        ),
      ),
    );
  }
}



class _LoopingShoe extends StatefulWidget {
  final double size;
  const _LoopingShoe({required this.size});
  @override
  _LoopingShoeState createState() => _LoopingShoeState();
}

class _LoopingShoeState extends State<_LoopingShoe> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(seconds: 3), vsync: this)..repeat(reverse: true);
  }
  @override
  void dispose() {
     _controller.dispose(); 
    super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 30 * Curves.easeInOut.transform(_controller.value)),
          child: Transform.rotate(
            angle: -0.15,
            child: Image(
              image: const AssetImage("assets/images/shoe.png"),
              width: widget.size, 
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Fixes potential Column expansion errors
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(20)),
              child: const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Image(image: AssetImage("assets/images/shoe.png"), fit: BoxFit.contain),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Air Max Pro", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text("\$120.00", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
                  child: const Icon(Icons.add, color: Colors.white, size: 20),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}