import 'package:bilimusic/feature/favorites/domain/favorite_collection.dart';
import 'package:bilimusic/feature/favorites/ui/car/car_favorite_collection_page.dart';
import 'package:bilimusic/feature/favorites/ui/favorite_collection_page.dart';
import 'package:bilimusic/feature/up/ui/favorite_up_list_page.dart';
import 'package:bilimusic/router/car_ui_page.dart';
import 'package:go_router/go_router.dart';

const String androidFavoriteUpsPath = '/android-layout/favorite-ups';
const String androidFavoritesPath = '/android-layout/favorites';

final List<StatefulShellBranch> androidLayoutBranches = <StatefulShellBranch>[
  StatefulShellBranch(
    routes: <RouteBase>[
      GoRoute(
        path: androidFavoriteUpsPath,
        builder: (_, _) => const FavoriteUpListPage(),
      ),
    ],
  ),
  StatefulShellBranch(
    routes: <RouteBase>[
      GoRoute(
        path: androidFavoritesPath,
        builder: (_, _) => CarUiPage(
          carBuilder: (_) => const CarFavoriteCollectionPage(
            collectionId: FavoriteCollection.likedCollectionId,
          ),
          standardBuilder: (_) => const FavoriteCollectionPage(
            collectionId: FavoriteCollection.likedCollectionId,
            showKindSelector: true,
          ),
        ),
      ),
    ],
  ),
];
