import '../models/post_model.dart';

class PostRepository {
  int _currentPage = 0;
  
  final List<String> _imagePool = [
    'https://picsum.photos/400/400?random=1',
    'https://picsum.photos/400/400?random=2',
    'https://picsum.photos/400/400?random=3',
    'https://picsum.photos/400/400?random=4',
    'https://picsum.photos/400/400?random=5',
    'https://picsum.photos/400/400?random=6',
    'https://picsum.photos/400/400?random=7',
    'https://picsum.photos/400/400?random=8',
    'https://picsum.photos/400/400?random=9',
    'https://picsum.photos/400/400?random=10',
  ];

  final List<String> _avatarPool = [
    'https://picsum.photos/100/100?random=11',
    'https://picsum.photos/100/100?random=12',
    'https://picsum.photos/100/100?random=13',
    'https://picsum.photos/100/100?random=14',
    'https://picsum.photos/100/100?random=15',
    'https://picsum.photos/100/100?random=16',
    'https://picsum.photos/100/100?random=17',
    'https://picsum.photos/100/100?random=18',
  ];

  final List<String> _usernames = [
    'nikka__5555',
    'ambar_dhaliwal',
    'parvinder___5555',
    'arandeep344',
    'manpreet__',
    'kawalpreet_4335',
    'simran.kaur',
    'harpreet_singh',
  ];

  Future<List<PostModel>> fetchPosts() async {
    // Removed delay for faster loading
    
    final posts = List.generate(10, (index) {
      final postIndex = (_currentPage * 10) + index;
      final userIndex = postIndex % _usernames.length;
      final imageCount = (postIndex % 3) + 1;
      
      return PostModel(
        id: 'post_$postIndex',
        username: _usernames[userIndex],
        userAvatar: _avatarPool[userIndex],
        imageUrls: List.generate(
          imageCount,
          (i) => _imagePool[(postIndex + i) % _imagePool.length],
        ),
        caption: _generateCaption(postIndex),
        likes: 1000 + (postIndex * 123),
        timeAgo: _generateTimeAgo(postIndex),
      );
    });
    
    _currentPage++;
    return posts;
  }

  List<StoryModel> getStories() {
    return List.generate(_usernames.length, (index) {
      return StoryModel(
        username: _usernames[index],
        avatarUrl: _avatarPool[index],
      );
    });
  }

  String _generateCaption(int index) {
    final captions = [
      'Beautiful sunset 🌅',
      'Adventure awaits! 🏔️',
      'Living my best life ✨',
      'Nature therapy 🌲',
      'Chasing dreams 💫',
      'Golden hour magic 🌞',
      'Wanderlust vibes 🌍',
      'Pure bliss 🦋',
    ];
    return captions[index % captions.length];
  }

  String _generateTimeAgo(int index) {
    final times = ['2m', '5m', '15m', '1h', '3h', '5h', '1d', '2d'];
    return times[index % times.length];
  }
}
