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
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  expandedHeight: 280.0,
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    title: const Text(
                      'Post Detail',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        shadows: [
                          Shadow(
                            color: Colors.black26,
                            blurRadius: 10,
                          )
                        ],
                      ),
                    ),
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        GlassContainer(
                          borderRadius: BorderRadius.zero,
                          blur: 15.0,
                          child: const SizedBox.expand(),
                        ),
                        // Add a subtle gradient overlay to ensure the back button and icons are always visible
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black38,
                                Colors.transparent,
                                Colors.black12,
                              ],
                            ),
                          ),
                        ),
                        Center(
                          child: Hero(
                            tag: 'avatar_${currentPost.id}',
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.2),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  )
                                ],
                              ),
                              child: CircleAvatar(
                                radius: 65,
                                backgroundColor: Colors.white.withValues(alpha: 0.2),
                                backgroundImage: CachedNetworkImageProvider(
                                  'https://api.dicebear.com/7.x/avataaars/png?seed=${currentPost.userId}',
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.share_rounded, color: Colors.white),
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
                      padding: const EdgeInsets.all(28.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentPost.title,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  height: 1.3,
                                ),
                          ),
                          const SizedBox(height: 24),
                          Container(
                            height: 1,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withValues(alpha: 0.1),
                                  Colors.white.withValues(alpha: 0.5),
                                  Colors.white.withValues(alpha: 0.1),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            currentPost.body,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  height: 1.8, 
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontSize: 16,
                                ),
                          ),
                          const SizedBox(height: 40),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.person_outline, color: Colors.white70, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Author ${currentPost.userId}',
                                style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w500),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.tag, color: Colors.white70, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Post ${currentPost.id}',
                                style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Add some bottom padding so it doesn't hug the bottom edge
                const SliverToBoxAdapter(
                  child: SizedBox(height: 40),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
