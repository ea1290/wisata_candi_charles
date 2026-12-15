
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  // TODO 1: Deklarasi variabel yang dibutuhkan
  bool isSignedIn = false;

  String fullName = 'Charles';
  String userName = 'Charles';

  int favoriteCandiCount = 0;

  // Variabel gambar profil
  String _imageFile = '';

  final picker = ImagePicker();

  // Memuat data profil
  @override
  void initState() {
    super.initState();
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {

    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {

      _imageFile =
          prefs.getString('profile_image_path') ?? '';

      fullName =
          prefs.getString('fullname') ?? 'Charles';

      userName =
          prefs.getString('username') ?? 'Charles';
    });
  }

  // TODO 5: Implementasi fungsi signIn
  Future<void> signIn() async {

    final result = await Navigator.pushNamed<bool>(
      context,
      '/sign_in',
    );

    if (!mounted) return;

    if (result == true) {

      setState(() {
        isSignedIn = true;
      });

      await _loadProfileImage();
    }
  }

  // TODO 6: Implementasi fungsi signOut
  void signOut() {

    setState(() {
      isSignedIn = false;
    });
  }

  // Menampilkan pilihan sumber gambar
  void _showPicker() {

    showModalBottomSheet(
      context: context,

      builder: (BuildContext context) {

        return Column(
          mainAxisSize: MainAxisSize.min,

          children: [

            // Judul
            const ListTile(
              title: Text(
                'Image Source',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Gallery
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),

              onTap: () {
                Navigator.of(context).pop();

                _getImage(ImageSource.gallery);
              },
            ),

            // Camera
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Camera'),

              onTap: () {
                Navigator.of(context).pop();

                _getImage(ImageSource.camera);
              },
            ),
          ],
        );
      },
    );
  }

  // Mengambil gambar dari kamera atau galeri
  Future<void> _getImage(ImageSource source) async {

    final pickedFile = await picker.pickImage(
      source: source,
    );

    if (pickedFile != null) {

      // Menyimpan path ke SharedPreferences
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(
        'profile_image_path',
        pickedFile.path,
      );

      if (!mounted) return;

      // Memperbarui gambar profil
      setState(() {
        _imageFile = pickedFile.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    // Memeriksa apakah gambar tersedia
    final hasProfileImage =
        _imageFile.isNotEmpty &&
        File(_imageFile).existsSync();

    return Scaffold(
      body: Stack(
        children: [

          // Background profile
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.deepPurple,
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),

            child: Column(
              children: [

                // TODO 2: ProfileHeader
                Align(
                  alignment: Alignment.topCenter,

                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 150,
                    ),

                    child: Stack(
                      alignment: Alignment.bottomRight,

                      children: [

                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.deepPurple,
                              width: 2,
                            ),

                            shape: BoxShape.circle,
                          ),

                          child: CircleAvatar(
                            radius: 50,

                            backgroundImage: hasProfileImage
                                ? FileImage(File(_imageFile))
                                : const AssetImage(
                                    'images/placeholder_image.png',
                                  ) as ImageProvider,
                          ),
                        ),

                        // Tombol kamera
                        if (isSignedIn)
                          IconButton(
                            onPressed: _showPicker,

                            icon: Icon(
                              Icons.camera_alt,
                              color: Colors.deepPurple[50],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // TODO 3: ProfileInfo
                const SizedBox(height: 20),

                Divider(
                  color: Colors.deepPurple[100],
                ),

                const SizedBox(height: 4),

                // Informasi username
                Row(
                  children: [

                    SizedBox(
                      width: MediaQuery.of(context).size.width / 3,

                      child: const Row(
                        children: [

                          Icon(
                            Icons.lock,
                            color: Colors.amber,
                          ),

                          SizedBox(width: 8),

                          Text(
                            'Pengguna',

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Text(
                        ': $userName',

                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Divider(
                  color: Colors.deepPurple[100],
                ),

                const SizedBox(height: 4),

                // Informasi nama
                Row(
                  children: [

                    SizedBox(
                      width: MediaQuery.of(context).size.width / 3,

                      child: const Row(
                        children: [

                          Icon(
                            Icons.person,
                            color: Colors.blue,
                          ),

                          SizedBox(width: 8),

                          Text(
                            'Nama',

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Text(
                        ': $fullName',

                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Divider(
                  color: Colors.deepPurple[100],
                ),

                const SizedBox(height: 4),

                // Informasi Favorite
                Row(
                  children: [

                    SizedBox(
                      width: MediaQuery.of(context).size.width / 3,

                      child: const Row(
                        children: [

                          Icon(
                            Icons.favorite,
                            color: Colors.red,
                          ),

                          SizedBox(width: 8),

                          Text(
                            'Favorite',

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Text(
                        ': $favoriteCandiCount',

                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),

                // TODO 4: ProfileAction
                const SizedBox(height: 4),

                Divider(
                  color: Colors.deepPurple[100],
                ),

                const SizedBox(height: 20),

                // Tombol Sign In dan Sign Out
                isSignedIn

                    ? TextButton(
                        onPressed: signOut,
                        child: const Text('Sign Out'),
                      )

                    : TextButton(
                        onPressed: signIn,
                        child: const Text('Sign In'),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
