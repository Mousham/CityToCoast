import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const SitterApp());
}

// Main application widget
class SitterApp extends StatelessWidget {
  const SitterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sitter Booking App',
      theme: ThemeData(
        // Use the Inter font, mirroring the HTML version
        // fontFamily: GoogleFonts.inter().fontFamily,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// The main home page widget
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header and Search Section
                _buildHeader(),
                const SizedBox(height: 32),

                // Section 1: Top-Rated Sitters (Horizontal Scroll)
                _buildHorizontalSitterFeed(),
                const SizedBox(height: 32),

                // Section 2: Featured Sitter (Large Card)
                _buildFeaturedSitter(),
                const SizedBox(height: 32),

                // Section 3: Happy Client Stories (Grid)
                _buildClientStories(),
                const SizedBox(height: 32),

                // Section 4: Recommended Sitters (Vertical List)
                _buildRecommendedSitters(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget to build the header and search bar
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Welcome Back!',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937), // gray-900
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Find your perfect sitter for pets or kids.',
          style: TextStyle(
            fontSize: 18,
            color: Color(0xFF4B5563), // gray-600
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Color(0xFF9CA3AF)), // gray-400
                    hintText: 'Search for sitters by name or location...',
                    hintStyle: TextStyle(color: Color(0xFF6B7280)), // gray-500
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB), // blue-600
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.filter_list, color: Colors.white),
                onPressed: () {
                  // Filter action
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Widget for the horizontally-scrolling sitter feed
  Widget _buildHorizontalSitterFeed() {
    // Sitter data for this section
    final List<Map<String, String>> sitters = [
      {'name': 'Jane D.', 'rating': '4.9', 'reviews': '85', 'service': 'Babysitting & Pet Sitting', 'image': 'https://placehold.co/600x400/D1D5DB/1F2937?text=Sitter+Profile'},
      {'name': 'Mark T.', 'rating': '5.0', 'reviews': '42', 'service': 'Dog Walking & Daycare', 'image': 'https://placehold.co/600x400/9CA3AF/1F2937?text=Sitter+Profile'},
      {'name': 'Sarah K.', 'rating': '4.8', 'reviews': '112', 'service': 'Babysitting & Tutoring', 'image': 'https://placehold.co/600x400/E5E7EB/1F2937?text=Sitter+Profile'},
      {'name': 'David M.', 'rating': '5.0', 'reviews': '28', 'service': 'Cat Sitting & House Sitting', 'image': 'https://placehold.co/600x400/F3F4F6/1F2937?text=Sitter+Profile'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Top-Rated Sitters Near You',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 250, // Height for the horizontal list
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: sitters.length,
            itemBuilder: (context, index) {
              final sitter = sitters[index];
              return Container(
                width: 192, // w-64 in Tailwind
                margin: const EdgeInsets.only(right: 16),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        child: 
                        // Image.network(
                        //   sitter['image']!,
                        //   height: 144, // h-36 in Tailwind
                        //   width: double.infinity,
                        //   fit: BoxFit.cover,
                        // ),
                        const Icon(
                          Icons.android, // Replace 'android' with the icon you want to use
                          size: 100.0,
                          color: Colors.green, // Optional: change the color of the icon
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  sitter['name']!,
                                  style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.amber, size: 14),
                                    Text(
                                      '${sitter['rating']!} (${sitter['reviews']})',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              sitter['service']!,
                              style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12), // gray-500
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF3B82F6), // blue-500
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                                minimumSize: const Size(double.infinity, 36),
                              ),
                              child: const Text('Book Now', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Widget for the large "Sitter Spotlight" card
  Widget _buildFeaturedSitter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sitter Spotlight',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage('https://placehold.co/400x400/F3E6EE/966F87?text=Olivia+P.'),
                    ),
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Olivia P.',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1F2937)),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: const [
                          Icon(Icons.star, color: Colors.amber, size: 16),
                          SizedBox(width: 4),
                          Text(
                            '5.0 (156 reviews)',
                            style: TextStyle(fontSize: 16, color: Color(0xFF4B5563)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'I love spending time with kids and pets! I\'m a certified nanny with 5 years of experience and a lifelong dog owner. I believe in creating a safe and fun environment for your loved ones.',
                        style: TextStyle(color: Color(0xFF374151), height: 1.5),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildTag('Background Checked', const Color(0xFFF3E8FF), const Color(0xFF6B21A8)), // purple-100 & purple-700
                          _buildTag('CPR Certified', const Color(0xFFD1FAE5), const Color(0xFF065F46)), // green-100 & green-700
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Helper widget for building tags
  Widget _buildTag(String text, Color backgroundColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: textColor),
      ),
    );
  }

  // Widget for the testimonial grid
  Widget _buildClientStories() {
    // Testimonial data
    final List<Map<String, String>> testimonials = [
      {'text': '"Our dog, Buddy, absolutely loves his walks with Mark! He\'s so reliable and sends us the cutest photo updates."', 'author': '- The Miller Family', 'image': 'https://placehold.co/200x200/B5CAD9/1F2937?text=Client+Photo'},
      {'text': '"We feel so comfortable leaving our cat with Sarah. We come home to a happy, well-fed cat every time. A true lifesaver!"', 'author': '- Lisa R.', 'image': 'https://placehold.co/200x200/94A6B8/1F2937?text=Client+Photo'},
      {'text': '"Jane is amazing with our two kids! They always have a blast and she is incredibly responsible and trustworthy."', 'author': '- Alex and Ben', 'image': 'https://placehold.co/200x200/D4BDBE/1F2937?text=Client+Photo'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Happy Client Stories',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1, // Single column on small screens
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.2, // Adjust as needed
          ),
          itemCount: testimonials.length,
          itemBuilder: (context, index) {
            final testimonial = testimonials[index];
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(testimonial['image']!),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      testimonial['text']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontStyle: FontStyle.italic, color: Color(0xFF374151)),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      testimonial['author']!,
                      style: const TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF1F2937)),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // Widget for the vertical list of recommended sitters
  Widget _buildRecommendedSitters() {
    // Sitter data for this section
    final List<Map<String, String>> recommendedSitters = [
      {'name': 'David L.', 'service': 'Pet Sitting, Dog Walking', 'rating': '4.7', 'reviews': '65', 'price': '22', 'image': 'https://placehold.co/200x200/A1B6B2/1F2937?text=David+L.'},
      {'name': 'Maria G.', 'service': 'Babysitting, House Sitting', 'rating': '5.0', 'reviews': '99', 'price': '20', 'image': 'https://placehold.co/200x200/8B9CB2/1F2937?text=Maria+G.'},
      {'name': 'Chris S.', 'service': 'Pet Sitting (Cats Only)', 'rating': '4.9', 'reviews': '45', 'price': '18', 'image': 'https://placehold.co/200x200/F4E3C5/1F2937?text=Chris+S.'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recommended for You',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(), // Prevent inner list scrolling
          itemCount: recommendedSitters.length,
          itemBuilder: (context, index) {
            final sitter = recommendedSitters[index];
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundImage: NetworkImage(sitter['image']!),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                sitter['name']!,
                                style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                              ),
                              Text(
                                '\$${sitter['price']!}/hr',
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF374151)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            sitter['service']!,
                            style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                '${sitter['rating']!} (${sitter['reviews']})',
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
