import 'package:flutter/material.dart';

void main() {
  demonstrationListeEtVariables();
  runApp(const BucketListApp());
}

// ---------------------------------------------------------------------------
// Exemple simple : variables typées + liste avec plusieurs éléments
// ---------------------------------------------------------------------------
void demonstrationListeEtVariables() {
  String nomApplication = 'BucketList';
  int nombreCategories = ActivityCategory.values.length;
  double prixMoyenEstime = 1200.50;
  bool estUneAppMobile = true;

  // Liste des destinations populaires
  List<String> destinationsPopulaires = [
    'Japon',
    'Islande',
    'Safari en Afrique',
    'Himalaya',
    'Rome antique',
  ];

  //Parcourir la liste et afficher chaque destination
  for (String destination in destinationsPopulaires) {
    debugPrint('Destination populaire : $destination');
  }
  //Affichage des informations sur l'application : categories, prix moyen et type d'application
  debugPrint(
    '$nomApplication propose $nombreCategories catégories, '
    'prix moyen estimé $prixMoyenEstime €, application mobile : $estUneAppMobile',
  );
}

// ---------------------------------------------------------------------------
// Palette & thème
// ---------------------------------------------------------------------------

const Color kPrimaryIndigo = Color(0xFF4F46E5);
const Color kSecondaryPurple = Color(0xFF8B5CF6);
const Color kBackgroundLight = Color(0xFFF7F7FC);
const Color kAccentWarm = Color(0xFFFF7A59);
const Color kTextDark = Color(0xFF1E1E2D);

class BucketListApp extends StatelessWidget {
  const BucketListApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTextTheme = Typography.material2021().black;

    return MaterialApp(
      title: 'BucketList',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: kBackgroundLight,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimaryIndigo,
          brightness: Brightness.light,
        ).copyWith(
          primary: kPrimaryIndigo,
          secondary: kSecondaryPurple,
          surface: Colors.white,
          onSurface: kTextDark,
          error: const Color(0xFFDC2626),
        ),
        textTheme: baseTextTheme.apply(
          bodyColor: kTextDark,
          displayColor: kTextDark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kBackgroundLight,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
        ),
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
      ),
      home: const HomeScreen(),
    );
  }
}

// ---------------------------------------------------------------------------
// Modèles
// ---------------------------------------------------------------------------

// Catégories d'activités
enum ActivityCategory { voyage, aventure, sport,
nature, gastronomie, culture, luxe, extreme 
}

// Extension des label, icône et couleur pour chaque catégorie
extension ActivityCategoryX on ActivityCategory {
  String get label => switch (this) {
        ActivityCategory.voyage => 'Voyage',
        ActivityCategory.aventure => 'Aventure',
        ActivityCategory.sport => 'Sport',
        ActivityCategory.nature => 'Nature',
        ActivityCategory.gastronomie => 'Gastronomie',
        ActivityCategory.culture => 'Culture',
        ActivityCategory.luxe => 'Luxe',
        ActivityCategory.extreme => 'Extrême',
      };

  // Icône associée à chaque catégorie
  IconData get icon => switch (this) {
        ActivityCategory.voyage => Icons.flight_takeoff_rounded,
        ActivityCategory.aventure => Icons.terrain_rounded,
        ActivityCategory.sport => Icons.fitness_center_rounded,
        ActivityCategory.nature => Icons.forest_rounded,
        ActivityCategory.gastronomie => Icons.restaurant_rounded,
        ActivityCategory.culture => Icons.museum_rounded,
        ActivityCategory.luxe => Icons.diamond_rounded,
        ActivityCategory.extreme => Icons.bolt_rounded,
      };
  
  // Couleur associée à chaque catégorie
  Color get color => switch (this) {
        ActivityCategory.voyage => const Color(0xFF3B82F6),
        ActivityCategory.aventure => const Color(0xFFF97316),
        ActivityCategory.sport => const Color(0xFF22C55E),
        ActivityCategory.nature => const Color(0xFF14B8A6),
        ActivityCategory.gastronomie => const Color(0xFFEF4444),
        ActivityCategory.culture => const Color(0xFF8B5CF6),
        ActivityCategory.luxe => const Color(0xFFEAB308),
        ActivityCategory.extreme => const Color(0xFFDC2626),
      };
}

// Modèle d'activité
class Activity {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final double price;
  final ActivityCategory category;
  final String heroTag;
  bool isFavorite;

  Activity({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.category,
    required this.heroTag,
    this.isFavorite = false,
  });
}

//Forma des prix en euros avec espace comme séparateur de milliers
String formatPrice(double price) {
  final intPart = price.round().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < intPart.length; i++) {
    final remaining = intPart.length - i;
    if (i != 0 && remaining % 3 == 0) buffer.write(' ');
    buffer.write(intPart[i]);
  }
  // Ajout de la partie décimale si nécessaire
  return '${buffer.toString()} €';
}

// ---------------------------------------------------------------------------
// Mock data
// ---------------------------------------------------------------------------

List<Activity> buildMockActivities() {
  return [
    Activity(
      id: 'japon',
      title: 'Voyage au Japon',
      description:
          'Un séjour immersif entre Tokyo, Kyoto et le mont Fuji : temples ancestraux, jardins zen, '
          'gastronomie raffinée et la magie des cerisiers en fleurs. Une plongée totale dans une culture '
          'millénaire où tradition et modernité se répondent à chaque coin de rue.',
      imageUrl: 'https://images.unsplash.com/photo-1492571350019-22de08371fd3?auto=format&fit=crop&w=1200&q=80',
      price: 2490,
      category: ActivityCategory.voyage,
      heroTag: 'hero_japon',
    ),
    Activity(
      id: 'islande',
      title: 'Road trip en Islande',
      description:
          'Parcourez la Ring Road à votre rythme : cascades spectaculaires, glaciers bleutés, plages de sable noir '
          'et sources chaudes naturelles. Un road trip hors du temps au cœur de paysages dignes d\'une autre planète.',
      imageUrl: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.disneylandparis.com%2Ffr-fr%2Fattractions%2Fparc-disneyland%2Fadventure-isle&ved=0CBYQjRxqFwoTCPCW6IXTn5UDFQAAAAAdAAAAABAG&opi=89978449',
      price: 1890,
      category: ActivityCategory.aventure,
      heroTag: 'hero_islande',
    ),
    Activity(
      id: 'safari',
      title: 'Safari en Afrique',
      description:
          'Partez à la rencontre des Big Five dans les plaines du Serengeti ou du Kruger. Lever de soleil sur la savane, '
          'nuits sous les étoiles dans un lodge de charme et rencontres inoubliables avec la faune sauvage.',
      imageUrl: 'https://images.unsplash.com/photo-1516426122078-c23e76319801?auto=format&fit=crop&w=1200&q=80',
      price: 3200,
      category: ActivityCategory.nature,
      heroTag: 'hero_safari',
    ),
    Activity(
      id: 'parachute',
      title: 'Saut en parachute',
      description:
          'Une chute libre à plus de 4000 mètres d\'altitude, encadrée par des instructeurs expérimentés. '
          'Une décharge d\'adrénaline pure et une vue imprenable avant l\'ouverture de la voile.',
      imageUrl: 'https://images.unsplash.com/photo-1521673252667-e05da380b252?auto=format&fit=crop&w=1200&q=80',
      price: 350,
      category: ActivityCategory.extreme,
      heroTag: 'hero_parachute',
    ),
    Activity(
      id: 'montgolfiere',
      title: 'Vol en montgolfière',
      description:
          'Survolez les cheminées de fée de Cappadoce au lever du jour, dans un ciel parsemé de dizaines de ballons colorés. '
          'Un moment suspendu, silencieux et féerique, entre ciel et terre.',
      imageUrl: 'https://images.unsplash.com/photo-1473773508845-188df298d2d1?auto=format&fit=crop&w=1200&q=80',
      price: 220,
      category: ActivityCategory.aventure,
      heroTag: 'hero_montgolfiere',
    ),
    Activity(
      id: 'aurores',
      title: 'Aurores boréales',
      description:
          'Observez les voiles verts et violets danser dans le ciel arctique depuis un refuge isolé en Laponie. '
          'Un spectacle naturel rare, à vivre emmitouflé sous un ciel étoilé absolu.',
      imageUrl: 'https://images.unsplash.com/photo-1531366936337-7c912a4589a7?auto=format&fit=crop&w=1200&q=80',
      price: 1450,
      category: ActivityCategory.nature,
      heroTag: 'hero_aurores',
    ),
    Activity(
      id: 'himalaya',
      title: 'Trek dans l\'Himalaya',
      description:
          'Une expédition de plusieurs jours vers le camp de base de l\'Everest, à travers villages sherpas, '
          'monastères bouddhistes et panoramas vertigineux sur les plus hauts sommets du monde.',
      imageUrl: 'https://images.unsplash.com/photo-1544735716-392fe2489ffa?auto=format&fit=crop&w=1200&q=80',
      price: 1990,
      category: ActivityCategory.sport,
      heroTag: 'hero_himalaya',
    ),
    Activity(
      id: 'michelin',
      title: 'Dîner étoilé Michelin',
      description:
          'Un menu d\'exception signé par un chef étoilé, accord mets et vins inclus, dans un cadre élégant et intimiste. '
          'Une expérience gastronomique sensorielle pensée jusqu\'au moindre détail.',
      imageUrl: 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?auto=format&fit=crop&w=1200&q=80',
      price: 480,
      category: ActivityCategory.gastronomie,
      heroTag: 'hero_michelin',
    ),
    Activity(
      id: 'dauphins',
      title: 'Nage avec les dauphins',
      description:
          'Plongez dans des eaux turquoise pour partager un moment unique avec des dauphins en liberté, '
          'encadré par des guides spécialisés dans le respect de la faune marine.',
      imageUrl: 'https://images.unsplash.com/photo-1607153333879-c174d265f1d2?auto=format&fit=crop&w=1200&q=80',
      price: 290,
      category: ActivityCategory.nature,
      heroTag: 'hero_dauphins',
    ),
    Activity(
      id: 'croisiere',
      title: 'Croisière de luxe',
      description:
          'Une traversée de la Méditerranée à bord d\'un navire d\'exception : suite avec balcon privé, spa, '
          'gastronomie raffinée et escales dans les plus belles villes côtières d\'Europe.',
      imageUrl: 'https://images.unsplash.com/photo-1599640842225-85d111c60e6b?auto=format&fit=crop&w=1200&q=80',
      price: 5200,
      category: ActivityCategory.luxe,
      heroTag: 'hero_croisiere',
    ),
    Activity(
      id: 'kilimandjaro',
      title: 'Ascension du Kilimandjaro',
      description:
          'Gravissez le plus haut sommet d\'Afrique à travers cinq écosystèmes différents, de la forêt tropicale '
          'au désert glacé du sommet. Un défi physique intense récompensé par un lever de soleil inoubliable.',
      imageUrl: 'https://images.unsplash.com/photo-1589553416260-f586c8f1514f?auto=format&fit=crop&w=1200&q=80',
      price: 2750,
      category: ActivityCategory.extreme,
      heroTag: 'hero_kilimandjaro',
    ),
    Activity(
      id: 'tourdumonde',
      title: 'Tour du monde',
      description:
          'Un périple de plusieurs mois à travers les cinq continents : métropoles vibrantes, plages paradisiaques, '
          'déserts infinis et rencontres humaines qui changent une vie. Le voyage ultime.',
      imageUrl: 'https://images.unsplash.com/photo-1488646953014-85cb44e25828?auto=format&fit=crop&w=1200&q=80',
      price: 12000,
      category: ActivityCategory.voyage,
      heroTag: 'hero_tourdumonde',
    ),
    Activity(
      id: 'colisee',
      title: 'Rome antique & Colisée',
      description:
          'Une immersion guidée dans la Rome antique : Colisée, Forum romain et Palatin, racontés par un historien '
          'passionné. Un voyage dans le temps au cœur de l\'une des civilisations les plus fascinantes de l\'histoire.',
      imageUrl: 'https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&w=1200&q=80',
      price: 150,
      category: ActivityCategory.culture,
      heroTag: 'hero_colisee',
    ),
  ];
}

// ---------------------------------------------------------------------------
// Écran principal
// ---------------------------------------------------------------------------

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Activity> _activities = buildMockActivities();
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _bucketListIds = {};

  String _query = '';
  ActivityCategory? _selectedCategory;

  // Filtrage des activités selon la recherche et la catégorie sélectionnée
  List<Activity> get _filteredActivities {
    return _activities.where((activity) {
      final query = _query.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          activity.title.toLowerCase().contains(query) ||
          activity.category.label.toLowerCase().contains(query);
      final matchesCategory =
          _selectedCategory == null || activity.category == _selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  // Nettoyage du contrôleur de recherche lors de la destruction du widget
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Gestion des favoris et de la liste de souhaits
  void _toggleFavorite(Activity activity) {
    setState(() => activity.isFavorite = !activity.isFavorite);
  }

  // Gestion de l'ajout ou suppression d'une activité dans la Bucket List
  void _toggleBucketList(Activity activity) {
    setState(() {
      if (_bucketListIds.contains(activity.id)) {
        _bucketListIds.remove(activity.id);
      } else {
        _bucketListIds.add(activity.id);
      }
    });
  }

  // Ouverture de l'écran de détail avec animation
  void _openDetail(Activity activity) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 420),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (context, animation, secondaryAnimation) => DetailScreen(
          activity: activity,
          isInBucketList: _bucketListIds.contains(activity.id),
          onToggleFavorite: () => _toggleFavorite(activity),
          onToggleBucketList: () => _toggleBucketList(activity),
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
          return FadeTransition(
            opacity: curved,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.97, end: 1).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final filtered = _filteredActivities;
 
    // Construction de l'interface principale avec AppBar, barre de recherche, filtres et liste d'activités
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [kPrimaryIndigo, kSecondaryPurple]),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.flight_takeoff_rounded, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            const Text(
              'My Bucket List',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 21, color: kTextDark),
            ),
          ],
        ),
        actions: [
          // Affichage du nombre d'activités dans la Bucket List si non vide
          if (_bucketListIds.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: kAccentWarm.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.bookmark_rounded, size: 16, color: kAccentWarm),
                      const SizedBox(width: 6),
                      Text(
                        '${_bucketListIds.length}',
                        style: const TextStyle(
                          color: kAccentWarm,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: _buildSearchBar(),
          ),
          SizedBox(height: 44, child: _buildCategoryFilters()),
          const SizedBox(height: 8),
          Expanded(
            child: filtered.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 4, bottom: 24),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final activity = filtered[index];
                      return _ActivityCard(
                        key: ValueKey(activity.id),
                        activity: activity,
                        index: index,
                        onTap: () => _openDetail(activity),
                        onFavoriteToggle: () => _toggleFavorite(activity),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Construction de la barre de recherche avec TextField et icônes
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _query = value),
        style: const TextStyle(color: kTextDark, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: 'Rechercher une expérience...',
          hintStyle: TextStyle(color: kTextDark.withValues(alpha: 0.4)),
          prefixIcon: const Icon(Icons.search_rounded, color: kPrimaryIndigo),
          suffixIcon: _query.isEmpty
              ? null
              : IconButton(
                  icon: Icon(Icons.close_rounded, color: kTextDark.withValues(alpha: 0.4)),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
 
  // Construction des filtres de catégories sous forme de chips horizontaux
  Widget _buildCategoryFilters() {
    final categories = ActivityCategory.values;
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: categories.length + 1,
      separatorBuilder: (context, index) => const SizedBox(width: 10),
      itemBuilder: (context, index) {
        if (index == 0) {
          return _CategoryChip(
            label: 'Tous',
            icon: Icons.apps_rounded,
            color: kPrimaryIndigo,
            selected: _selectedCategory == null,
            onTap: () => setState(() => _selectedCategory = null),
          );
        }
        final category = categories[index - 1];
        return _CategoryChip(
          label: category.label,
          icon: category.icon,
          color: category.color,
          selected: _selectedCategory == category,
          onTap: () => setState(() => _selectedCategory = category),
        );
      },
    );
  }

  // Construction de l'état vide lorsque aucune activité ne correspond aux filtres
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, size: 56, color: kTextDark.withValues(alpha: 0.25)),
          const SizedBox(height: 16),
          Text(
            'Aucune expérience trouvée',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: kTextDark.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Essayez une autre recherche ou catégorie',
            style: TextStyle(fontSize: 13, color: kTextDark.withValues(alpha: 0.4)),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Chip de catégorie (filtres)
// ---------------------------------------------------------------------------

class _CategoryChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? color : Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: selected ? color.withValues(alpha: 0.35) : Colors.black.withValues(alpha: 0.04),
              blurRadius: selected ? 14 : 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: selected ? Colors.white : color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : kTextDark.withValues(alpha: 0.75),
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Carte d'activité
// ---------------------------------------------------------------------------

class _ActivityCard extends StatelessWidget {
  final Activity activity;
  final int index;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const _ActivityCard({
    super.key,
    required this.activity,
    required this.index,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: _FadeSlideIn(
        delay: Duration(milliseconds: 60 * index.clamp(0, 8)),
        child: _PressableScale(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 22, offset: const Offset(0, 10)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                      child: Hero(
                        tag: activity.heroTag,
                        child: _NetworkImage(url: activity.imageUrl, height: 200),
                      ),
                    ),
                    Positioned(
                      top: 14,
                      left: 14,
                      child: _CategoryBadge(category: activity.category),
                    ),
                    Positioned(
                      top: 14,
                      right: 14,
                      child: _FavoriteButton(
                        isFavorite: activity.isFavorite,
                        onTap: onFavoriteToggle,
                      ),
                    ),
                    Positioned(
                      bottom: 14,
                      right: 14,
                      child: _PricePill(price: activity.price),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activity.title,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: kTextDark),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(activity.category.icon, size: 15, color: activity.category.color),
                          const SizedBox(width: 6),
                          Text(
                            activity.category.label,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: kTextDark.withValues(alpha: 0.55),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  final ActivityCategory category;
  const _CategoryBadge({required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: category.color.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: category.color.withValues(alpha: 0.4), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(category.icon, size: 13, color: Colors.white),
          const SizedBox(width: 5),
          Text(
            category.label,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _PricePill extends StatelessWidget {
  final double price;
  const _PricePill({required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        formatPrice(price),
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12),
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;
  const _FavoriteButton({required this.isFavorite, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
          child: Icon(
            //Couleur de l'icône selon l'état favori
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            key: ValueKey(isFavorite),
            color: isFavorite ? const Color(0xFFE11D48) : kTextDark.withValues(alpha: 0.6),
            size: 20,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Image réseau avec placeholder / fallback
// ---------------------------------------------------------------------------

class _NetworkImage extends StatelessWidget {
  final String url;
  final double height;
  const _NetworkImage({required this.url, required this.height});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          height: height,
          color: const Color(0xFFEDEEF7),
          child: const Center(
            child: SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(strokeWidth: 2.5, color: kPrimaryIndigo),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [kPrimaryIndigo, kSecondaryPurple]),
          ),
          child: const Center(
            child: Icon(Icons.image_not_supported_rounded, color: Colors.white70, size: 36),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Animations utilitaires
// ---------------------------------------------------------------------------

class _FadeSlideIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  const _FadeSlideIn({required this.child, this.delay = Duration.zero});

  @override
  State<_FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<_FadeSlideIn> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 450));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

class _PressableScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  const _PressableScale({required this.child, this.onTap});

  @override
  State<_PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<_PressableScale> {
  double _scale = 1.0;

  void _setScale(double value) => setState(() => _scale = value);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _setScale(0.97),
      onTapUp: (_) => _setScale(1.0),
      onTapCancel: () => _setScale(1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Écran de détail
// ---------------------------------------------------------------------------

class DetailScreen extends StatefulWidget {
  final Activity activity;
  final bool isInBucketList;
  final VoidCallback onToggleFavorite;
  final VoidCallback onToggleBucketList;

  const DetailScreen({
    super.key,
    required this.activity,
    required this.isInBucketList,
    required this.onToggleFavorite,
    required this.onToggleBucketList,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late bool _isFavorite;
  late bool _inBucketList;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.activity.isFavorite;
    _inBucketList = widget.isInBucketList;
  }

  void _handleFavorite() {
    widget.onToggleFavorite();
    setState(() => _isFavorite = !_isFavorite);
  }

  void _handleBucketList() {
    widget.onToggleBucketList();
    setState(() => _inBucketList = !_inBucketList);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_inBucketList ? 'Ajouté à votre Bucket List ✦' : 'Retiré de votre Bucket List'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: kPrimaryIndigo,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activity = widget.activity;

    return Scaffold(
      backgroundColor: kBackgroundLight,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 360,
            pinned: true,
            backgroundColor: Colors.white,
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: _CircleIconButton(
                icon: Icons.arrow_back_rounded,
                onTap: () => Navigator.of(context).pop(),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: _CircleIconButton(
                  icon: _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  iconColor: _isFavorite ? const Color(0xFFE11D48) : kTextDark,
                  onTap: _handleFavorite,
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: activity.heroTag,
                    child: _NetworkImage(url: activity.imageUrl, height: 360),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withValues(alpha: 0.45)],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(activity.category.icon, size: 16, color: activity.category.color),
                      const SizedBox(width: 6),
                      Text(
                        activity.category.label,
                        style: TextStyle(
                          color: activity.category.color,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    activity.title,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: kTextDark),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    formatPrice(activity.price),
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kPrimaryIndigo),
                  ),
                  const SizedBox(height: 24),
                  Divider(color: kTextDark.withValues(alpha: 0.08)),
                  const SizedBox(height: 18),
                  const Text(
                    'Description',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: kTextDark),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    activity.description,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: kTextDark.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 16, offset: const Offset(0, -4))],
          ),
          child: Row(
            children: [
              _CircleIconButton(
                size: 54,
                icon: _isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                iconColor: _isFavorite ? const Color(0xFFE11D48) : kTextDark,
                background: kBackgroundLight,
                onTap: _handleFavorite,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _PressableScale(
                  onTap: _handleBucketList,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: 54,
                    decoration: BoxDecoration(
                      gradient: _inBucketList
                          ? null
                          : const LinearGradient(colors: [kPrimaryIndigo, kSecondaryPurple]),
                      color: _inBucketList ? const Color(0xFFE9F9EF) : null,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _inBucketList ? Icons.check_circle_rounded : Icons.add_circle_outline_rounded,
                          color: _inBucketList ? const Color(0xFF16A34A) : Colors.white,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _inBucketList ? 'Ajoutée à ma liste' : 'Ajouter à ma Bucket List',
                          style: TextStyle(
                            color: _inBucketList ? const Color(0xFF16A34A) : Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color background;
  final double size;

  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor,
    this.background = Colors.white,
    this.size = 40,
  });

  //
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: background,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: Icon(icon, color: iconColor ?? kTextDark, size: 20),
      ),
    );
  }
}
