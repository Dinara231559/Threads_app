import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:threads/domain/entities/comment.dart';
import 'package:threads/domain/repositories/comment_repository.dart';
import 'package:threads/presentation/bloc/comments/comments_state.dart';

class CommentsCubit extends Cubit<CommentsState> {
  final CommentRepository _repository;
  final String _postId;

  CommentsCubit(this._repository, this._postId) : super(const CommentsState());

  Future<void> loadComments() async {
    emit(state.copyWith(status: CommentsStatus.loading, errorMessage: null));

    try {
      final comments = await _repository.getComments(_postId);
      emit(state.copyWith(status: CommentsStatus.success, comment: comments));
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Ошибка', status: CommentsStatus.failure));
    }
  }

  Future<void> addComment() async {
    final newComment = Comment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      postId: _postId,
      authorId: 'me',
      content: state.inputText.trim(),
      createdAt: DateTime.now().toIso8601String(),
    );

    await _repository.addComment(newComment);

    emit(state.copyWith(inputText: ''));

    await loadComments();
  }

  void inputChanged(String value) {
    emit(state.copyWith(inputText: value));
  }
}
