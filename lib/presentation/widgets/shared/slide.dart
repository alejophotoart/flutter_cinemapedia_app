import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:animate_do/animate_do.dart';


class Slide extends StatelessWidget {

  final Movie movie; 

  const Slide({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {

    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black45,
          blurRadius: 10,
          offset: Offset(0, 10)
        )
      ]
    );

    return Padding(
      padding: EdgeInsets.only(bottom: 25),
      child: DecoratedBox(
        decoration: decoration,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            movie.backdropPath,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if ( loadingProgress != null ) {
                return const DecoratedBox(
                  decoration: BoxDecoration( color: Colors.black12 ),
                );
              }

              return FadeIn(child: child);
            },
          )
        )
      ),
    );
  }
}