import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
 
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
 
class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://images.hdqwalls.com/download/thor-battling-doctor-doom-in-avengers-doomsday-gr-3840x2400.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
 
                  Positioned(
                    bottom: -50,
                    left: 20,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            'https://i.redd.it/vxjoya9vcd841.jpg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey,
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
 
              SizedBox(height: ScreenUtil().setHeight(55)),
 
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Chester Quinn Cedric O. Morales',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
 
                    SizedBox(height: ScreenUtil().setHeight(10)),
 
                    Row(
                      children: const [
                        Text(
                          '3K',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text('Followers'),
                        SizedBox(width: 5),
                        Icon(
                          Icons.circle,
                          size: 5,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 5),
                        Text(
                          '50000',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text('Following'),
                      ],
                    ),
 
                    SizedBox(height: ScreenUtil().setHeight(10)),
 
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text('Follow'),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: () {},
                          child: const Text('Message'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
 
              SizedBox(height: ScreenUtil().setHeight(10)),
 
              const TabBar(
                tabs: [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
 
              SizedBox(
                height: 2000,
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
 
  Widget _posts() {
    return Column(
      children: const [
        ListTile(
          title: Text('Chester Quinn Cedric O. Morales'),
          subtitle: Text(
            'Sinabi ni Doom yun?',
          ),
        ),
        ListTile(
          title: Text('Chester Quinn Cedric O. Morales'),
          subtitle: Text(
            'Awit! Iron Man = Dr. Doom.',
          ),
        ),
        ListTile(
          title: Text('Chester Quinn Cedric O. Morales'),
          subtitle: Text(
            'Peter nasa Doom side, kasama si wanda.',
          ),
        ),
      ],
    );
  }
 
  Widget _about() {
    return Column(
      children: const [
        ListTile(
          title: Text('Works'),
          subtitle: Text('King of Latveria'),
        ),
        ListTile(
          title: Text('Education'),
          subtitle: Text('Doctorate in Science'),
        ),
        ListTile(
          title: Text('Hobbies'),
          subtitle: Text('Inventing and Experimenting'),
        ),
      ],
    );
  }
 
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        Image.network(
          'https://picsum.photos/seed/photo1/200/300',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/seed/photo2/200/300',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/seed/photo3/200/300',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/seed/photo4/200/300',
          fit: BoxFit.cover,
        ),
      ],
    );
  }
}