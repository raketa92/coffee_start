import 'package:coffee_start/core/constants/routes.dart';
import 'package:coffee_start/features/categories/presentation/remote/bloc/remote_category_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Categories extends StatelessWidget {
  final String? selectedCategory;
  const Categories({super.key, required this.selectedCategory});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemoteCategoryBloc, RemoteCategoryState>(
        builder: (context, state) {
      if (state is RemoteCategoryLoading) {
        return const Center(child: CupertinoActivityIndicator());
      }
      if (state is RemoteCategoryError) {
        return const Center(child: Icon(Icons.refresh));
      }
      if (state is RemoteCategoryLoaded) {
        return categoriesBlock(state);
      }
      return const SizedBox();
    });
  }

  Widget categoriesBlock(RemoteCategoryLoaded state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Flexible(
          fit: FlexFit.loose,
          child: SizedBox(
            height: 40,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: state.categories.length,
                itemBuilder: (context, index) {
                  final category = state.categories[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, productsByCategoryRoute,
                          arguments: {
                            'categoryGuid': category.guid,
                            'categoryName': category.name
                          });
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        right: 8,
                      ),
                      child: Column(
                        children: [
                          Container(
                              height: 30,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 2, horizontal: 4),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.blueGrey[600],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                state.categories[index].name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ))
                        ],
                      ),
                    ),
                  );
                }),
          ),
        ),
      ]),
    );
  }
}
