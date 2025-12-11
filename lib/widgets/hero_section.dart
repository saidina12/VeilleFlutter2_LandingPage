import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  
  Widget _buildContent(BuildContext context, bool isMobile) {
    final Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        
        Text(
          'Concevez des interfaces utilisateur élégantes.',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 16),
        Text(
          'Landing page mobile-first, responsive tablette et theming clair/sombre. (Atelier 2)',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 32),
        
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.architecture_rounded),
          label: const Text('Démarrer le Design'),
        ),
      ],
    );

    
    final Widget illustration = Padding(
      padding: EdgeInsets.all(isMobile ? 0 : 20),
      child: Image.asset(
        'assets/images/hero_illustration.png', 
        height: isMobile ? 200 : 350,
        fit: BoxFit.contain,
      ),
    );

    if (isMobile) {
      
      return Column(
        children: [
          illustration,
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: content,
          ),
        ],
      );
    } else {
      
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: content),
            const SizedBox(width: 50),
            Expanded(child: illustration),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    
    return LayoutBuilder(
      builder: (context, constraints) {
        const double breakpoint = 600.0;
        final bool isMobile = constraints.maxWidth < breakpoint;
        
        return _buildContent(context, isMobile);
      },
    );
  }
}