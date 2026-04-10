import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:threads/presentation/bloc/comments/comments_cubit.dart';
import 'package:threads/presentation/bloc/comments/comments_state.dart';

class CommentInput extends StatefulWidget {
  const CommentInput({super.key});

  @override
  State<CommentInput> createState() => _CommentInputState();
}

class _CommentInputState extends State<CommentInput> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CommentsCubit, CommentsState>(
      listenWhen: (prev, curr) =>
          prev.inputText != curr.inputText && curr.inputText.isEmpty,
      listener: (context, state) {
        _controller.clear();
      },
      builder: (context, state) {
        final cubit = context.read<CommentsCubit>();
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.black,
                  child: Text(
                    'D',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Написать комментарий...',
                      border: InputBorder.none,
                    ),
                    onChanged: (value) {
                      cubit.inputChanged(value);
                    },
                  ),
                ),
                IconButton(
                  onPressed: state.canSubmit ? () => cubit.addComment() : null,
                  icon: Icon(Icons.send),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
