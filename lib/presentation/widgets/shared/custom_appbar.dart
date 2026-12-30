import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppbar extends ConsumerWidget {
   
  const CustomAppbar({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;
    final nameApp = Environment.nameApp;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal:  10),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Icon(Icons.movie_outlined, color: colors.primary,),
              const SizedBox( width: 5, ),
              Text(nameApp, style: titleStyle,),
      
              const Spacer(),
      
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {

                  final searchMovies = ref.read( searchMoviesProvider );
                  final searchQuery = ref.read( searchQueryProvider );

                  showSearch<Movie?>(
                    query: searchQuery,
                    context: context,
                    delegate: SearchMovieDelegate(
                      initialMovies: searchMovies,
                      searchMovies: ref.read( searchMoviesProvider.notifier ).searchMoviesByQuery
                    )
                  ).then((movie) {
                    if ( movie == null ) return;
                    if (!context.mounted) return;
                    context.push('/home/0/movie/${ movie.id }');
                  });
                  

                },
              ),
      
            ],
          ),
        ),
      )
    );
  }
}