import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:posts_app/config/providers.dart';
import 'package:posts_app/features/posts/presentation/components/post_card.dart';
import 'package:posts_app/features/posts/presentation/components/posts_error_view.dart';

class PostsScreen extends ConsumerWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsAsync = ref.watch(postsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F14),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF0F0F14),
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: const Text(
                'Посты',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  letterSpacing: -0.5,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1A1A2E), Color(0xFF0F0F14)],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.refresh_rounded,
                  color: Color(0xFF7C6FF7),
                ),
                onPressed: () => ref.refresh(postsProvider),
              ),
              const SizedBox(width: 8),
            ],
          ),
          postsAsync.when(
            skipLoadingOnRefresh: false,
            loading: () => const SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF7C6FF7),
                  strokeWidth: 2.5,
                ),
              ),
            ),
            error: (error, _) => SliverFillRemaining(
              child: PostsErrorView(
                error: error.toString(),
                onRetry: () => ref.refresh(postsProvider),
              ),
            ),
            data: (posts) => SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              sliver: SliverList.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) => PostCard(
                  post: posts[index],
                  index: index,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
