import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'data/first_aid_data.dart';
import 'pages/detail_page.dart';
import 'pages/all_topics_page.dart';
import 'pages/account_page.dart';
import 'pages/saved_page.dart';
import 'pages/find_hospital_page.dart';
import 'pages/treatment_search_page.dart';
import 'pages/quiz_page.dart';
import 'utils/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class IFirsAidHomePage extends StatefulWidget {
  final ValueNotifier<ThemeMode> themeNotifier;
  final ValueNotifier<Locale> localeNotifier;

  const IFirsAidHomePage({
    super.key,
    required this.themeNotifier,
    required this.localeNotifier,
  });

  @override
  State<IFirsAidHomePage> createState() => _IFirsAidHomePageState();
}

class _IFirsAidHomePageState extends State<IFirsAidHomePage> {
  int _selectedBottomNav = 0;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(loc),
      body: _buildHomeContent(loc),
      bottomNavigationBar: _buildBottomNavigationBar(loc),
    );
  }

  PreferredSizeWidget _buildAppBar(AppLocalizations loc) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4.0),
            decoration: BoxDecoration(
              color: Colors.teal[800],
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 8),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'i',
                  style: GoogleFonts.poppins(
                    color: Colors.red[800],
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                TextSpan(
                  text: 'firstaid',
                  style: GoogleFonts.poppins(
                    color: Colors.red[800],
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                   final current = widget.localeNotifier.value.languageCode;
                   if (current == 'en') {
                     widget.localeNotifier.value = const Locale('ml');
                   } else if (current == 'ml') {
                     widget.localeNotifier.value = const Locale('hi');
                   } else {
                     widget.localeNotifier.value = const Locale('en');
                   }
                },
                child: Row(
                   children: [
                     const Icon(Icons.language, color: Colors.blue),
                     const SizedBox(width: 4),
                     Text(widget.localeNotifier.value.languageCode.toUpperCase(), 
                          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
                   ]
                )
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.call, color: Colors.white, size: 20),
              onPressed: () async {
                 final Uri url = Uri.parse('tel:112');
                 if (await canLaunchUrl(url)) {
                   await launchUrl(url);
                 }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHomeContent(AppLocalizations loc) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSearchBar(loc),
            const SizedBox(height: 24),
            _buildTopicsGrid(loc),
            const SizedBox(height: 24),
            _buildFindHospitalSection(loc),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TreatmentSearchPage()),
                );
              },
              child: _buildPromoBanner(
                title: "Find Treatment",
                subtitle: "Search vaccines & injections",
                iconData: Icons.medical_services,
                iconColor: Colors.deepOrange,
                bgColor: Colors.orange[50]!,
              ),
            ),
            const SizedBox(height: 20),
            _buildPromoBanner(
              title: "Household",
              subtitle: "Coming Soon",
              iconData: Icons.home_repair_service_outlined,
              iconColor: Colors.blue[800]!,
              bgColor: Colors.blue[50]!,
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuizPage()),
                );
              },
              child: _buildPromoBanner(
                title: "LEARN",
                subtitle: "First Aid Quiz",
                iconData: Icons.school,
                iconColor: Colors.deepPurple,
                bgColor: Colors.purple[50]!,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(AppLocalizations loc) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: loc.translate('search') == '' ? "Search" : loc.translate('search'),
          hintStyle: GoogleFonts.poppins(color: Colors.grey),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildTopicsGrid(AppLocalizations loc) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 0.85,
      children: [
        _buildTopicCard("CPR", Icons.favorite, Colors.red, 0),
        _buildTopicCard("Bleeding", Icons.bloodtype, Colors.red, 1),
        _buildTopicCard("Burns", Icons.local_fire_department, Colors.red, 2),
        _buildTopicCard("Choking", Icons.sick, Colors.red, 3),
        _buildTopicCard("Poisons", Icons.warning, Colors.red, 4),
        _buildAllTopicsCard(loc),
      ],
    );
  }

  Widget _buildTopicCard(String title, IconData iconData, Color color, int index) {
    return GestureDetector(
      onTap: () {
         final topics = getFirstAidTopics(Localizations.localeOf(context));
         if (index < topics.length) {
            Navigator.push(
               context,
               MaterialPageRoute(builder: (context) => DetailPage(topic: topics[index])),
            );
         }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: color.withOpacity(0.5), width: 2),
              ),
              child: Icon(iconData, color: color, size: 32),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildAllTopicsCard(AppLocalizations loc) {
    return GestureDetector(
      onTap: () => Navigator.push(
         context, MaterialPageRoute(builder: (_) => const AllTopicsPage())),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.red[50],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            loc.translate('view_all').isEmpty ? "All Topics" : loc.translate('view_all'),
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.red[800],
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFindHospitalSection(AppLocalizations loc) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FindHospitalPage())),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.teal[50],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.local_hospital, color: Colors.teal[800], size: 28),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.translate('find_hospital').isEmpty ? "Find Hospital" : loc.translate('find_hospital'),
                      style: GoogleFonts.poppins(
                        color: Colors.teal[800],
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      loc.translate('locate_hospital').isEmpty ? "Locate nearest facilities" : loc.translate('locate_hospital'),
                      style: GoogleFonts.poppins(
                        color: Colors.teal[800]?.withOpacity(0.7),
                        fontSize: 12,
                      ),
                    ),
                  ],
                )
              ],
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.teal[800], size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoBanner({
    required String title,
    required String subtitle,
    required IconData iconData,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(iconData, color: iconColor, size: 36),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: iconColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: GoogleFonts.poppins(
                  color: iconColor.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar(AppLocalizations loc) {
    return BottomNavigationBar(
      currentIndex: _selectedBottomNav,
      onTap: (index) {
        setState(() => _selectedBottomNav = index);
        if (index == 1) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AllTopicsPage()));
        } else if (index == 2) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const SavedPage()));
        } else if (index == 3) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountPage()));
        }
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.red[800],
      unselectedItemColor: Colors.grey[800],
      selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 12),
      unselectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w400, fontSize: 12),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.grid_view),
          activeIcon: Icon(Icons.grid_view_rounded),
          label: 'Topics',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark_outline),
          activeIcon: Icon(Icons.bookmark),
          label: 'Saved',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

}
