import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';
import '../../domain/entities/post.dart';
import '../bloc/post_bloc.dart';
import '../bloc/post_event.dart';
import '../bloc/post_state.dart';
import '../widgets/glass_container.dart';

class PostDetailPage extends StatelessWidget {
  final Post post;

  const PostDetailPage({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: BlocBuilder<PostBloc, PostState>(
          builder: (context, state) {
            final currentPost = state.posts.firstWhere(
              (p) => p.id == post.id,
              orElse: () => post,
            );

            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 250.0,
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    title: const Text(
                      'Post Detail',
                      style: TextStyle(color: Colors.white),
                    ),
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        GlassContainer(
                          borderRadius: BorderRadius.zero,
                          child: const SizedBox.expand(),
                        ),
                        Center(
                          child: Hero(
                            tag: 'avatar_${currentPost.id}',
                            child: CircleAvatar(
                              radius: 60,
                              backgroundImage: CachedNetworkImageProvider(
                                'https://api.dicebear.com/7.x/avataaars/png?seed=${currentPost.userId}',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.share, color: Colors.white),
                      onPressed: () {
                        Share.share(
                          '${currentPost.title}\n\n${currentPost.body}',
                        );
                      },
                    ),
                    IconButton(
                      icon: Icon(
                        currentPost.isLiked
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: currentPost.isLiked
                            ? Colors.redAccent
                            : Colors.white,
                      ),
                      onPressed: () {
                        context.read<PostBloc>().add(
                          ToggleLikePost(currentPost.id),
                        );
                      },
                    ),
                  ],
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: GlassContainer(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentPost.title,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                          ),
                          const SizedBox(height: 16),
                          const Divider(color: Colors.white30),
                          const SizedBox(height: 16),
                          Text(
                            currentPost.body,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(height: 1.6, color: Colors.white70),
                          ),
                          const SizedBox(height: 32),
                          Row(
                            children: [
                              const Icon(Icons.person, color: Colors.white54),
                              const SizedBox(width: 8),
                              Text(
                                'Author ID: ${currentPost.userId}',
                                style: const TextStyle(color: Colors.white54),
                              ),
                              const Spacer(),
                              const Icon(Icons.tag, color: Colors.white54),
                              const SizedBox(width: 8),
                              Text(
                                'Post ID: ${currentPost.id}',
                                style: const TextStyle(color: Colors.white54),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
