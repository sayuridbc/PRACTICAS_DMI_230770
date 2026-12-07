import 'package:go_router/go_router.dart';

import 'package:cinemapedia/presentation/screens/screens.dart';

final appRouter = GoRouter(
  initialLocation: '/home/0',
  routes: [
    GoRoute(
      path: '/home/:page',
      name: HomeScreen.name,
      builder: (context, state) {
        final pageIndex = int.tryParse(state.pathParameters['page'] ?? '') ?? 0;

        return HomeScreen(pageIndex: pageIndex);
      },
      routes: [
        GoRoute(
          path: 'movie/:id',
          name: MovieScreen.name,
          builder: (context, state) {
            final movieId = state.pathParameters['id'] ?? 'no-id';

            return MovieScreen(movieId: movieId);
          },
        ),
        GoRoute(
          path: 'tv/:id',
          builder: (context, state) {
            final showId = state.pathParameters['id'] ?? 'no-id';

            return MovieScreen(movieId: showId, isTvShow: true);
          },
        ),
      ],
    ),

    GoRoute(path: '/', redirect: (_, _) => '/home/0'),
  ],
);
