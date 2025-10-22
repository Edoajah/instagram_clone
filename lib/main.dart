import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Daftar foto - FIXED path tanpa ig_home/
  final List<String> profileImages = const [
    'assets/images/bila_kece.jpg',
    'assets/images/noor_kece.jpg',
    'assets/images/lutfi_kece.jpg',
    'assets/images/redho_kece.jpg',
    'assets/images/andre_kece.jpg',
    'assets/images/victo_kece.jpg',
  ];

  final List<String> postImages = const [
    'assets/images/bila_kece.jpg',
    'assets/images/noor_kece.jpg',
    'assets/images/lutfi_kece.jpg',
    'assets/images/redho_kece.jpg',
    'assets/images/andre_kece.jpg',
    'assets/images/victo_kece.jpg',
  ];

  final List<String> usernames = const [
    'bila_',
    'noor_',
    'lutfi',
    'edo_',
    'andre_',
    'victo_',
  ];

  final List<String> userprofil = const [
    'bila_',
    'noor_',
    'lutfi',
    'edo_',
    'andre_',
    'victo_',
  ];
  final List<String> locations = const [
    'bengkong',
    'bengkong_',
    'cahaya garden',
    'sengkuang_',
    'melcem_',
    'sakura garden_',
  ];
  final List<String> capt = const [
    'assalamualaikum saya bila ',
    'assalamualaikum saya noor',
    'assalamualaikum saya lutfi',
    'assalamualaikum saya edo',
    'asalamualaikum saya andre',
    'assalamualaikum saya victo',

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header Instagram
            _buildHeader(),

            // Divider tipis
            Container(height: 0.5, color: Colors.grey.shade300),

            // Content scrollable
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Stories section
                    _buildStoriesSection(),

                    // Divider
                    Container(height: 0.5, color: Colors.grey.shade300),

                    // Posts
                    _buildPostsSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo Instagram
          const Text(
            'Instagram',
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.w600,
              fontFamily: 'Billabong',
              color: Colors.black,
            ),
          ),

          // Icons kanan
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.favorite_border, size: 28),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.chat_bubble_outline, size: 28),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStoriesSection() {
    return Container(
      height: 110,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                // Story circle dengan foto
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: index == 0
                        ? null
                        : const LinearGradient(
                            colors: [Colors.purple, Colors.pink, Colors.orange],
                          ),
                    color: index == 0 ? Colors.grey.shade300 : null,
                  ),
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: index == 0 ? Colors.grey.shade400 : null,
                      ),
                      child: index == 0
                          ? const Icon(Icons.add, color: Colors.white)
                          : ClipOval(
                              child: index == 1
                                  ? Image.asset(
                                      // FIXED - Story profile pake asset
                                      profileImages[1], // Pake foto pertama
                                      width: 66,
                                      height: 66,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Container(
                                              width: 66,
                                              height: 66,
                                              color: Colors.grey.shade300,
                                              child: const Icon(
                                                Icons.person,
                                                color: Colors.white,
                                              ),
                                            );
                                          },
                                    )
                                  : Image.network(
                                      // Yang lain tetep network
                                      profileImages[index %
                                          profileImages.length],
                                      width: 66,
                                      height: 66,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Container(
                                              width: 66,
                                              height: 66,
                                              color: Colors.grey.shade300,
                                              child: const Icon(
                                                Icons.person,
                                                color: Colors.white,
                                              ),
                                            );
                                          },
                                    ),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 4),

                // Username
                Text(
                  index == 0
                      ? 'Your story'
                      : usernames[index % usernames.length],
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPostsSection() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, index) {
        return _buildPostItem(index);
      },
    );
  }

  Widget _buildPostItem(int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                // Profile pic - FIXED pake asset untuk foto pertama
                ClipOval(
                  child: index == 0
                      ? Image.asset(
                          // Post pertama pake asset
                          profileImages[0],
                          width: 35,
                          height: 35,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 35,
                              height: 35,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey.shade300,
                              ),
                              child: const Icon(
                                Icons.person,
                                color: Colors.white,
                              ),
                            );
                          },
                        )
                      : Image.network(
                          // Yang lain tetep network
                          profileImages[index % profileImages.length],
                          width: 35,
                          height: 35,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 35,
                              height: 35,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey.shade300,
                              ),
                              child: const Icon(
                                Icons.person,
                                color: Colors.white,
                              ),
                            );
                          },
                        ),
                ),

                const SizedBox(width: 12),

                // Username and location
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        usernames[index % usernames.length],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        locations[index % locations.length],
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                // More options
                IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
              ],
            ),
          ),

          // Post image - FIXED semua masalah
          Container(
            width: double.infinity,
            height: 533,
            child: Image.asset(
              postImages[index % postImages.length],
              fit: BoxFit.cover,
              // FIXED: Hapus loadingBuilder, cuma errorBuilder aja
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 533,
                  color: Colors.grey.shade200,
                  child: Center(
                    child: Icon(
                      Icons.image,
                      size: 50,
                      color: Colors.grey.shade400,
                    ),
                  ),
                );
              },
            ),
          ),

          // Post actions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.favorite_border),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.chat_bubble_outline),
                    ),
                    IconButton(onPressed: () {}, icon: const Icon(Icons.send)),
                  ],
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.bookmark_border),
                ),
              ],
            ),
          ),

          // Likes count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '${(index + 1) * 859} likes',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),

          // Caption
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 14),
                children: [
                  TextSpan(
                    text: usernames[index % usernames.length],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text: capt[index%capt.length],              
                  ),
                ],
              ),
            ),
          ),

          // View comments
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              'View all ${(index + 1) * 12} comments',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ),

          // Time posted
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '${index + 1} hours ago',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade300, width: 0.5),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.home, size: 28)),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, size: 28),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add_box_outlined, size: 28),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite_border, size: 28),
          ),
          IconButton(
            onPressed: () {},
            icon: ClipOval(
              child: Image.asset(
                // FIXED: Bottom nav juga pake asset
                'assets/images/REDHO MHS.jpg',
                width: 28,
                height: 28,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade300,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
