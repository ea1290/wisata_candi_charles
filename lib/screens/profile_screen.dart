
import 'package:flutter/material.dart';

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
    }
  }

  // TODO 6: Implementasi fungsi signOut
  void signOut() {
    setState(() {
      isSignedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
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
            padding: const EdgeInsets.symmetric(horizontal: 16),

            child: Column(
              children: [

                // TODO 2: ProfileHeader yang berisi gambar profile
                Align(
                  alignment: Alignment.topCenter,

                  child: Padding(
                    padding: const EdgeInsets.only(top: 150),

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

                          child: const CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage(
                              'images/placeholder_image.png',
                            ),
                          ),
                        ),

                        if (isSignedIn)
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.camera_alt,
                              color: Colors.deepPurple[50],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // TODO 3: ProfileInfo yang berisi informasi profile
                const SizedBox(height: 20),

                Divider(color: Colors.deepPurple[100]),

                const SizedBox(height: 4),

                // Informasi username
                Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 3,

                      child: const Row(
                        children: [
                          Icon(Icons.lock, color: Colors.amber),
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
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Divider(color: Colors.deepPurple[100]),

                const SizedBox(height: 4),

                // Informasi nama
                Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 3,

                      child: const Row(
                        children: [
                          Icon(Icons.person, color: Colors.blue),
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
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Divider(color: Colors.deepPurple[100]),

                const SizedBox(height: 4),

                // Informasi jumlah favorite
                Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 3,

                      child: const Row(
                        children: [
                          Icon(Icons.favorite, color: Colors.red),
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
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),

                // TODO 4: ProfileAction
                const SizedBox(height: 4),

                Divider(color: Colors.deepPurple[100]),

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
