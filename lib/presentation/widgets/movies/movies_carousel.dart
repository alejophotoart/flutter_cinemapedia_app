import 'package:animate_do/animate_do.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MoviesCarousel extends StatefulWidget {

  final List<Movie> movies; 
   
  const MoviesCarousel({super.key, required this.movies});

  @override
  State<MoviesCarousel> createState() => _MoviesCarouselState();
}

class _MoviesCarouselState extends State<MoviesCarousel> {

  int _current = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 230,
          width: double.infinity,
          child: CarouselSlider.builder(
            options: CarouselOptions(
              autoPlay: true,
              viewportFraction: 0.8,
              enlargeCenterPage: true,
              enlargeFactor: 0.25,
              onPageChanged: (index, reason) {
                setState(() => _current = index);
              },
            ),
            itemCount: widget.movies.length,
            itemBuilder: (context, index, realIndex) {
              return Builder(
                builder: (BuildContext context) {
                  return SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: FadeInRight(child: Slide(movie: widget.movies[index]))
                  );              
                },
              );
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.movies.length, (index) {
            final isActive = index == _current;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: isActive ? 10 : 9,
              height: isActive ? 10: 9,
              margin: const EdgeInsets.symmetric(horizontal: 3.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: isActive ? colors.primary : colors.outlineVariant,
              ),
            );
          }),
        ),
      ],
    );
  }
}