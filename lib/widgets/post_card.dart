import 'package:material_ui/material_ui.dart';

import '../screens/detail_screen.dart';

class PostCard extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String date;
  final String? avatarImage;
  final String imageUrl;
  final int numOfLikes;
  final bool isNetworkImage;
  final bool isNetworkAvatar;
  final bool isNotification;
  final bool clickable;

  const PostCard({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.date = '',
    this.avatarImage,
    this.imageUrl = '',
    this.numOfLikes = 0,
    this.isNetworkImage = false,
    this.isNetworkAvatar = false,
    this.isNotification = false,
    this.clickable = false,
  });

  @override
  Widget build(BuildContext context) {
    ImageProvider? avatarProvider;

    if (avatarImage != null && avatarImage!.isNotEmpty) {
      avatarProvider = isNetworkAvatar
          ? NetworkImage(avatarImage!)
          : AssetImage(avatarImage!);
    }

    return InkWell(
      onTap: clickable
          ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    userName: name,
                    postContent: '$post\n$description',
                    date: date,
                    numOfLikes: numOfLikes,
                    imageUrl: imageUrl,
                    profileImageUrl: isNetworkAvatar ? avatarImage ?? '' : '',
                  ),
                ),
              );
            }
          : null,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: avatarProvider,
                    child: avatarProvider == null
                        ? const Icon(Icons.person)
                        : null,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          date,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),
              const SizedBox(height: 10),
              if (isNotification) ...[
                Text(
                  'Posted: $post',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(description),
              ] else ...[
                Text(post),
                const SizedBox(height: 8),
                Text(description),
                if (imageUrl.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: isNetworkImage
                          ? Image.network(
                              imageUrl,
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              imageUrl,
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Icon(Icons.thumb_up_alt_outlined, size: 18),
                    Text('$numOfLikes'),
                    const Icon(Icons.comment_outlined, size: 18),
                    const Text('Comment'),
                    const Icon(Icons.share_outlined, size: 18),
                    const Text('Share'),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
