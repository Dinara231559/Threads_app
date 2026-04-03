import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:threads/presentation/bloc/comments/comments_cubit.dart';
import 'package:threads/presentation/bloc/comments/comments_state.dart';

class CommentsScreen extends StatefulWidget {
  const CommentsScreen({super.key});

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CommentsCubit, CommentsState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (state.status == CommentsStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Ошибка')),
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<CommentsCubit>();
        final isLoading = state.status == CommentsStatus.loading;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Комментарии'),
          ),
          body: Column(
            children: [
              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : state.comment.isEmpty
                        ? const Center(child: Text('Комментариев пока нет'))
                        : ListView.separated(
                            itemCount: state.comment.length,
                            separatorBuilder: (_, _) =>
                                const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final comment = state.comment[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const CircleAvatar(
                                        radius: 18,
                                        child: Icon(Icons.person, size: 18)),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            comment.authorId ?? '',
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(comment.content ?? ''),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
              ),
              const Divider(height: 1),
              Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 8,
                  top: 8,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 8,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                        radius: 18, child: Icon(Icons.person, size: 18)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          hintText: 'Добавить комментарий..',
                          border: InputBorder.none,
                        ),
                        onChanged: (value) {
                          cubit.inputChanged(value);
                        },
                      ),
                    ),
                    IconButton(
                      onPressed: state.canSubmit
                          ? () async {
                              await cubit.addComment();
                              _controller.clear();
                            }
                          : null,
                      icon: const Icon(Icons.send_outlined),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
