import 'package:carousel_slider/carousel_slider.dart';
import 'package:coffee_start/features/banner/domain/entities/banner.dart';
import 'package:coffee_start/features/banner/presentation/bloc/remote/banner_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BannerBloc, BannerState>(builder: (context, state) {
      return state.when(initial: () {
        return const Center(child: Text('inital'));
      }, loading: () {
        return const Center(child: CupertinoActivityIndicator());
      }, bannersLoaded: (banners) {
        return _buildBannerSlider(banners);
      }, error: (error) {
        return Center(child: Text(error));
      });
    });
  }

  Widget _buildBannerSlider(List<BannerEntity> banners) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 150,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.9,
        autoPlayInterval: const Duration(seconds: 3),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
      ),
      items: banners.map((banner) {
        final imageUrl = 'assets/images/${banner.imageUrl}';
        return GestureDetector(
          onTap: () {
            print('${banner.title} banner clicked');
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  imageUrl,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
