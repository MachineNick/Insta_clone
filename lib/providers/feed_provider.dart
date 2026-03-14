import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/post_repository.dart';

class FeedProvider extends ChangeNotifier {
  final PostRepository _repository = PostRepository();
  
  List<PostModel> _posts = [];
  List<StoryModel> _stories = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;

  List<PostModel> get posts => _posts;
  List<StoryModel> get stories => _stories;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;

  FeedProvider() {
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    _isLoading = true;
    notifyListeners();
    
    _stories = _repository.getStories();
    _posts = await _repository.fetchPosts();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadMorePosts() async {
    if (_isLoadingMore) return;
    
    _isLoadingMore = true;
    notifyListeners();
    
    final newPosts = await _repository.fetchPosts();
    _posts.addAll(newPosts);
    
    _isLoadingMore = false;
    notifyListeners();
  }

  void toggleLike(String postId) {
    final post = _posts.firstWhere((p) => p.id == postId);
    post.isLiked = !post.isLiked;
    notifyListeners();
  }

  void toggleSave(String postId) {
    final post = _posts.firstWhere((p) => p.id == postId);
    post.isSaved = !post.isSaved;
    notifyListeners();
  }
}
