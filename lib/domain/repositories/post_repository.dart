import 'package:threads/domain/entities/post.dart';

abstract class PostRepository {
  Future<List<Post>> getFeed();
}