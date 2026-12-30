import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';
import '../../domain/entities/post.dart';
import '../bloc/post_bloc.dart';
import '../bloc/post_event.dart';
import '../bloc/post_state.dart';

class PostDetailPage extends StatelessWidget {
  final Post post;

  const PostDetailPage({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                flexibleSpace: FlexibleSpaceBar(
                  title: const Text('Post Detail'),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(color: Theme.of(context).primaryColor.withAlpha(25)),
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
                    icon: const Icon(Icons.share),
                    onPressed: () {
                      Share.share('${currentPost.title}\n\n${currentPost.body}');
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      currentPost.isLiked ? Icons.favorite : Icons.favorite_border,
                      color: currentPost.isLiked ? Colors.red : null,
                    ),
                    onPressed: () {
                      context.read<PostBloc>().add(ToggleLikePost(currentPost.id));
                    },
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentPost.title,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 16),
                      Text(
                        currentPost.body,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              height: 1.6,
                            ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          const Icon(Icons.person, color: Colors.grey),
                          const SizedBox(width: 8),
                          Text(
                            'Author ID: ${currentPost.userId}',
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const Spacer(),
                          const Icon(Icons.tag, color: Colors.grey),
                          const SizedBox(width: 8),
                          Text(
                            'Post ID: ${currentPost.id}',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
