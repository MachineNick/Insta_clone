import '../models/post_model.dart';

class PostRepository {
  int _currentPage = 0;
  
  final List<String> _imagePool = [
    'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=400&h=400&fit=crop', // Royal Enfield
    'https://images.unsplash.com/photo-1609630875171-b1321377ee65?w=400&h=400&fit=crop', // Motorcycle
    'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?w=400&h=400&fit=crop', // Classic bike
    'https://images.unsplash.com/photo-1449426468159-d96dbf08f19f?w=400&h=400&fit=crop', // Vintage bike
    'https://images.unsplash.com/photo-1558980664-769d59546b3d?w=400&h=400&fit=crop', // Motorcycle ride
    'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?w=400&h=400&fit=crop', // Bike detail
    'https://images.unsplash.com/photo-1609630875171-b1321377ee65?w=400&h=400&fit=crop', // Royal Enfield style
    'https://images.unsplash.com/photo-1558981403-c5f9899a28bc?w=400&h=400&fit=crop', // Classic motorcycle
    'https://images.unsplash.com/photo-1558980664-3a031cf67ea8?w=400&h=400&fit=crop', // Bike on road
    'https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=400&h=400&fit=crop', // Royal Enfield bike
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
      'Bullet 350 love 🏍️',
      'Continental GT vibes 🔥',
      'Royal Enfield life ✨',
      'Made like a gun 💪',
      'Ride pure, ride free 🌲',
      'Classic never dies 💫',
      'Thump therapy 🌞',
      'Born to ride 🦅',
    ];
    return captions[index % captions.length];
  }

  String _generateTimeAgo(int index) {
    final times = ['2m', '5m', '15m', '1h', '3h', '5h', '1d', '2d'];
    return times[index % times.length];
  }
}
