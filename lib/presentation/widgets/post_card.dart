import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:threads/data/datasources/local_comment_data_source.dart';
import 'package:threads/data/repositories/comment_repository_impl.dart';
import 'package:threads/domain/entities/post.dart';
import 'package:threads/presentation/bloc/comments/comments_cubit.dart';
import 'package:threads/presentation/screens/comments_screen.dart';
import 'package:threads/presentation/widgets/like_button.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 20, child: Icon(Icons.person)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.authorId,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(post.content, style: TextStyle(fontSize: 15)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    LikeButton(post: post),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider(
                              create: (_) => CommentsCubit(
                                CommentRepositoryImpl(LocalCommentDataSource()),
                                post.id,
                              )..loadComments(),
                              child: const CommentsScreen(),
                            ),
                          ),
                        );
                      },
                      child: const Icon(Icons.mode_comment_outlined, size: 20),
                    ),
                    const SizedBox(width: 20),
                    const Icon(Icons.repeat, size: 20),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
