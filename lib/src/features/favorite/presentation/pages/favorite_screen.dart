import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/favorite/favorite_bloc.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<FavoriteBloc>().add(LoadFavoritesEvent());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách yêu thích"),
        centerTitle: true,
      ),
      body: BlocBuilder<FavoriteBloc, FavoriteState>(
        builder: (context, state) {
          if (state is FavoriteLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FavoriteLoaded) {
            if (state.favorites.isEmpty) {
              return const Center(
                child: Text("Bạn chưa yêu thích dịch vụ nào"),
              );
            }

            return ListView.builder(
              itemCount: state.favorites.length,
              itemBuilder: (context, index) {
                final favorite = state.favorites[index];
                return Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/service-detail',
                          arguments: favorite.service.id,
                        );
                      },
                      child: Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 16,
                        ),
                        elevation: 0,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(
                              favorite.service.image!,
                            ),
                          ),
                          title: Text(favorite.service.name),
                          subtitle: Text("${favorite.service.price} VNĐ"),
                          trailing: IconButton(
                            icon: const Icon(Icons.favorite, color: Colors.red),
                            onPressed: () {
                              context.read<FavoriteBloc>().add(
                                RemoveFavoriteEvent(
                                  serviceId: favorite.service.id,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    if (index != state.favorites.length - 1)
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 32),
                        child: Divider(
                          color: Color.fromARGB(255, 214, 214, 214),
                          thickness: 0.3,
                          height: 0.01,
                        ),
                      ),
                  ],
                );
              },
            );
          }

          if (state is FavoriteError) {
            return Center(child: Text("Lỗi: ${state.message}"));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
