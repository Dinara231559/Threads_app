import 'package:hive_ce/hive_ce.dart';
import 'package:threads/domain/entities/post.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_model.g.dart';
part 'post_model.freezed.dart';


@freezed
@HiveType(typeId: 0)
abstract class PostModel with _$PostModel {
  const factory PostModel({
    @HiveField(0) required String id,
    @HiveField(1) required String content,
    @HiveField(2) required String authorId,
    @HiveField(3) required String createdAt,
    @HiveField(4) required int likes,
  }) = _PostModel;

  const PostModel._();

  Post toEntity() {
    return Post(
      id: id,
      content: content,
      authorId: authorId,
      createdAt: createdAt,
      likes: likes,
    );
  }
}