class Post {
  final String username;
  final String profileImage;
  final String postImage;
  final String caption;
  final String likes;
  final bool isVideo; // Optional field for video logic

  Post({
    required this.username,
    required this.profileImage,
    required this.postImage,
    required this.caption,
    required this.likes,
    this.isVideo = false,
  });
}

// Mock API Data
List<Post> mockPosts = [
  Post(
    username: 'Celine Batumbakal',
    profileImage: 'https://sl.bing.net/jywb1HsoX9M',
    postImage: 'https://picsum.photos/id/234/600/600',
    caption: 'Enjoying the moments',
    likes: '1,240',
  ),
  Post(
    username: 'Johnley Otom',
    profileImage: 'https://i.pravatar.cc/150?img=12',
    postImage: 'https://picsum.photos/id/10/600/600',
    caption: 'The mountains are calling. 🏔️',
    likes: '850',
  ),
  Post(
    username: 'Mayumi Salas',
    profileImage: 'https://i.pravatar.cc/150?img=13',
    postImage: 'https://picsum.photos/id/42/600/600',
    caption: 'Monday morning fuel. ☕',
    likes: '3,102',
  ),
];

class Story {
  final String name;
  final String imageUrl;

  Story({required this.name, required this.imageUrl});
}

