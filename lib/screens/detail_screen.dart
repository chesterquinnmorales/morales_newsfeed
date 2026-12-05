import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
    this.isAssetImage = false,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;
  final bool isAssetImage;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int currentLikes;

  @override
  void initState() {
    super.initState();
    currentLikes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (widget.imageUrl.isNotEmpty)
              widget.isAssetImage
                  ? Image.asset(
                      widget.imageUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : Image.network(
                      widget.imageUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

            SizedBox(height: 20.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  widget.profileImageUrl.isEmpty
                      ? const Icon(Icons.person)
                      : CircleAvatar(
                          radius: 20.r,
                          backgroundImage: widget.isAssetImage
                              ? AssetImage(widget.profileImageUrl)
                              : NetworkImage(widget.profileImageUrl)
                                    as ImageProvider,
                        ),

                  SizedBox(width: 10.w),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      Row(
                        children: [
                          Text(
                            widget.date,
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: 16,
                          ),
                        ],
                      ),
                    ],
                  ),

                  const Spacer(),

                  const Icon(Icons.more_horiz, color: Colors.grey),
                ],
              ),
            ),

            const Divider(),

            Padding(
              padding: EdgeInsets.all(20.w),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.postContent,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),

            const Divider(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      currentLikes++;
                    });
                  },
                  icon: const Icon(
                    Icons.thumb_up_alt_outlined,
                    color: Colors.blue,
                  ),
                  label: Text(
                    currentLikes == 0 ? 'Like' : currentLikes.toString(),
                    style: const TextStyle(color: Colors.blue),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.comment, color: Colors.blue),
                  label: const Text(
                    'Comment',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share, color: Colors.blue),
                  label: const Text(
                    'Share',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}