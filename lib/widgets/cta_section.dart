import 'package:flutter/material.dart';

class CtaSection extends StatelessWidget {
  const CtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Container(
      //
      color: colorScheme.surfaceVariant, 
      padding: const EdgeInsets.symmetric(vertical: 80.0, horizontal: 24.0),
      child: Column(
        children: [
          Text(
            'Prêt à coder votre propre Landing Page ?',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {},
            
            style: ElevatedButton.styleFrom(
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
            ),
            child: const Text('Rejoignez-nous Aujourd\'hui'),
          ),
          const SizedBox(height: 100),
          
          
          const Divider(),
          const SizedBox(height: 20),
          const Text('© 2025 Atelier Pratique 2. Tous droits réservés.'),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.facebook)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.share)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.email)),
            ],
          )
        ],
      ),
    );
  }
}