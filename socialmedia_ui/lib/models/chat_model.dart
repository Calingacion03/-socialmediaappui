class Chat {
  final String name;
  final String lastMessage;
  final String profileImage;
  final String time;

  Chat({
    required this.name,
    required this.lastMessage,
    required this.profileImage,
    required this.time
  });
}

// FIX: Use direct image links (ending in .jpg/png or from a direct API)
List<Chat> mockChats = [
  Chat(
      name: "Celina Buenaventura",
      lastMessage: "Pa send ako codes mo sa flutter, okay lang?",
      profileImage: "https://sl.bing.net/fhDQ80xGxFY",
      time: "2m"
  ),
  Chat(
      name: "Mayumi Salas",
      lastMessage: "Ang pogi mo naman boss",
      profileImage: "https://i.pravatar.cc/150?img=32",
      time: "1h"
  ),
  Chat(
      name: "Celine Batumbakal",
      lastMessage: "Crush ko si otom",
      profileImage: "https://i.pravatar.cc/150?img=44",
      time: "3h"
  ),
];