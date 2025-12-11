import 'package:flutter/material.dart';


class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureCard({
    super.key, 
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 36, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  final List<Map<String, dynamic>> features = const [
    {'icon': Icons.tune, 'title': 'Layout Responsive', 'description': 'Adaptez-vous à toutes les tailles d\'écran.'},
    {'icon': Icons.palette, 'title': 'Theming Material 3', 'description': 'Styles clair et sombre personnalisés.'},
    {'icon': Icons.verified_user, 'title': 'Accessibilité', 'description': 'Meilleur contraste et sémantique.'},
    {'icon': Icons.speed, 'title': 'Performance', 'description': 'Widgets const pour réduire les rebuilds.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 40),
          Text(
            'Les Compétences que Vous Développez',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 20),
          LayoutBuilder( 
            builder: (context, constraints) {
              int crossAxisCount;

              
              if (constraints.maxWidth < 600) {
                crossAxisCount = 1;
              } else if (constraints.maxWidth < 900) {
                crossAxisCount = 2;
              } else {
                crossAxisCount = 3;
              }

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 20.0,
                  mainAxisSpacing: 20.0,
                  childAspectRatio: 3.5, 
                ),
                itemCount: features.length,
                itemBuilder: (context, index) {
                  final feature = features[index];
                  // Utilisation de ValueKey (Étape 2.1)
                  return FeatureCard( 
                    key: ValueKey(feature['title']!),
                    icon: feature['icon']! as IconData,
                    title: feature['title']! as String,
                    description: feature['description']! as String,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}