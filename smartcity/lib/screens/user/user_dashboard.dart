import 'package:flutter/material.dart';
import 'report_issue_screen.dart';
import '../auth/login_screen.dart';

class UserDashboard extends StatefulWidget {
  const UserDashboard({super.key});

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  int selectedIndex = 0;

  final Color background = const Color(0xFF071225);
  final Color cardColor = const Color(0xFF0D1A31);
  final Color blue = const Color(0xFF00B8FF);
  final Color cyan = const Color(0xFF19D3AE);

  // ============================================================
  // OPEN REPORT ISSUE
  // ============================================================

  void _openReportIssue() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ReportIssueScreen(),
      ),
    );
  }

  // ============================================================
  // LOGOUT
  // ============================================================

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            _buildHome(),
            _buildReports(),
            _buildProfile(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // ============================================================
  // HOME
  // ============================================================

  Widget _buildHome() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),

          const SizedBox(height: 28),

          const Text(
            'Good morning 👋',
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Together, we can make our city better.',
            style: TextStyle(
              color: Color(0xFF8997B3),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 24),

          // ONE REPORT BUTTON ONLY
          _buildReportHero(),

          const SizedBox(height: 28),

          _buildSectionTitle(
            'Your Activity',
            'Track your reported issues',
          ),

          const SizedBox(height: 14),

          _buildStats(),

          const SizedBox(height: 28),

          _buildSectionTitle(
            'Recent Issues',
            'Your latest reports',
          ),

          const SizedBox(height: 14),

          _buildIssueCard(
            icon: Icons.warning_amber_rounded,
            title: 'Pothole',
            location: 'MG Road',
            severity: 'High',
            status: 'In Progress',
            statusColor: Colors.orange,
          ),

          const SizedBox(height: 12),

          _buildIssueCard(
            icon: Icons.delete_outline_rounded,
            title: 'Garbage',
            location: 'Market Road',
            severity: 'Medium',
            status: 'Submitted',
            statusColor: blue,
          ),

          const SizedBox(height: 12),

          _buildIssueCard(
            icon: Icons.lightbulb_outline_rounded,
            title: 'Streetlight',
            location: 'Main Junction',
            severity: 'Low',
            status: 'Resolved',
            statusColor: cyan,
          ),

          const SizedBox(height: 12),

          _buildIssueCard(
            icon: Icons.traffic_rounded,
            title: 'Faulty Traffic Signal',
            location: 'City Centre',
            severity: 'High',
            status: 'In Progress',
            statusColor: Colors.orange,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF00B8FF),
                Color(0xFF1478FF),
              ],
            ),
          ),
          child: const Icon(
            Icons.location_city_rounded,
            color: Colors.white,
            size: 25,
          ),
        ),

        const SizedBox(width: 12),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SmartCity',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Kochi • Kerala',
                style: TextStyle(
                  color: Color(0xFF72809D),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),

        _headerIcon(
          Icons.notifications_none_rounded,
          onTap: () {},
        ),

        const SizedBox(width: 8),

        _headerIcon(
          Icons.person_outline_rounded,
          onTap: () {
            setState(() {
              selectedIndex = 2;
            });
          },
        ),
      ],
    );
  }

  Widget _headerIcon(
    IconData icon, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: const Color(0xFF1A2D4C),
          ),
        ),
        child: Icon(
          icon,
          color: const Color(0xFFA8B5CD),
          size: 21,
        ),
      ),
    );
  }

  // ============================================================
  // REPORT HERO
  // ============================================================

  Widget _buildReportHero() {
    return GestureDetector(
      onTap: _openReportIssue,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF0C4771),
              Color(0xFF0B294A),
              Color(0xFF0D1B34),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: const Color(0xFF17638C),
          ),
          boxShadow: [
            BoxShadow(
              color: blue.withOpacity(0.10),
              blurRadius: 25,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(19),
                color: blue.withOpacity(0.15),
              ),
              child: Icon(
                Icons.camera_alt_outlined,
                color: blue,
                size: 32,
              ),
            ),

            const SizedBox(width: 17),

            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Report an Issue',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    'Upload a photo and let AI identify the issue, severity and department.',
                    style: TextStyle(
                      color: Color(0xFF9CAAC4),
                      fontSize: 12.5,
                      height: 1.45,
                    ),
                  ),

                  SizedBox(height: 12),

                  Row(
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        color: Color(0xFF19D3AE),
                        size: 15,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'AI-powered reporting',
                        style: TextStyle(
                          color: Color(0xFF19D3AE),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Color(0xFF6E9FBE),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _buildSectionTitle(
    String title,
    String subtitle,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFF71809D),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // STATISTICS
  // ============================================================

  Widget _buildStats() {
    return Row(
      children: [
        Expanded(
          child: _statCard(
            value: '05',
            label: 'Reported',
            icon: Icons.assignment_outlined,
            iconColor: blue,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _statCard(
            value: '02',
            label: 'Resolved',
            icon: Icons.check_circle_outline_rounded,
            iconColor: cyan,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _statCard(
            value: '02',
            label: 'Pending',
            icon: Icons.schedule_rounded,
            iconColor: Colors.orange,
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required String value,
    required String label,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 17,
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 21,
          ),

          const SizedBox(height: 9),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF73819D),
              fontSize: 10.5,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ISSUE CARD
  // ============================================================

  Widget _buildIssueCard({
    required IconData icon,
    required String title,
    required String location,
    required String severity,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 47,
            width: 47,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: blue.withOpacity(0.10),
            ),
            child: Icon(
              icon,
              color: blue,
              size: 23,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: Color(0xFF697895),
                      size: 13,
                    ),

                    const SizedBox(width: 3),

                    Expanded(
                      child: Text(
                        location,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF71809D),
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    _severityBadge(severity),
                    const SizedBox(width: 7),
                    _statusBadge(
                      status,
                      statusColor,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right_rounded,
            color: Color(0xFF52617B),
          ),
        ],
      ),
    );
  }

  Widget _severityBadge(String severity) {
    Color textColor;

    if (severity == 'High') {
      textColor = Colors.redAccent;
    } else if (severity == 'Medium') {
      textColor = Colors.orangeAccent;
    } else {
      textColor = cyan;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: textColor.withOpacity(0.10),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        severity.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 8.5,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _statusBadge(
    String status,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 8.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ============================================================
  // REPORTS PAGE
  // ============================================================

  Widget _buildReports() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        20,
        20,
        20,
        30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My Reports',
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Track the progress of your complaints.',
            style: TextStyle(
              color: Color(0xFF8997B3),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 25),

          _reportTrackingCard(
            'Pothole',
            'MG Road',
            'High',
            'In Progress',
            Icons.warning_amber_rounded,
            Colors.orange,
          ),

          const SizedBox(height: 12),

          _reportTrackingCard(
            'Garbage',
            'Market Road',
            'Medium',
            'Submitted',
            Icons.delete_outline_rounded,
            blue,
          ),

          const SizedBox(height: 12),

          _reportTrackingCard(
            'Streetlight',
            'Main Junction',
            'Low',
            'Resolved',
            Icons.lightbulb_outline_rounded,
            cyan,
          ),

          const SizedBox(height: 12),

          _reportTrackingCard(
            'Faulty Traffic Signal',
            'City Centre',
            'High',
            'In Progress',
            Icons.traffic_rounded,
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _reportTrackingCard(
    String title,
    String location,
    String severity,
    String status,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: color,
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      location,
                      style: const TextStyle(
                        color: Color(0xFF71809D),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              _statusBadge(status, color),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              const Text(
                'AI Severity',
                style: TextStyle(
                  color: Color(0xFF71809D),
                  fontSize: 11,
                ),
              ),

              const Spacer(),

              _severityBadge(severity),
            ],
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: status == 'Resolved'
                  ? 1.0
                  : status == 'In Progress'
                      ? 0.65
                      : 0.25,
              minHeight: 5,
              backgroundColor: const Color(0xFF1A2C48),
              valueColor: AlwaysStoppedAnimation<Color>(
                color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PROFILE
  // ============================================================

  Widget _buildProfile() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        20,
        25,
        20,
        30,
      ),
      child: Column(
        children: [
          Container(
            height: 88,
            width: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF00B8FF),
                  Color(0xFF1478FF),
                ],
              ),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: Colors.white,
              size: 45,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'User Profile',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'SmartCity Citizen',
            style: TextStyle(
              color: Color(0xFF71809D),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 30),

          _profileOption(
            Icons.person_outline_rounded,
            'Personal Information',
          ),

          _profileOption(
            Icons.notifications_none_rounded,
            'Notifications',
          ),

          _profileOption(
            Icons.security_outlined,
            'Privacy & Security',
          ),

          _profileOption(
            Icons.help_outline_rounded,
            'Help & Support',
          ),

          // LOGOUT
          _profileOption(
            Icons.logout_rounded,
            'Logout',
            isLogout: true,
            onTap: _logout,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PROFILE OPTION
  // ============================================================

  Widget _profileOption(
    IconData icon,
    String title, {
    bool isLogout = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isLogout
              ? Colors.redAccent
              : blue,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isLogout
                ? Colors.redAccent
                : Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: Color(0xFF53627D),
        ),
        onTap: onTap ?? () {},
      ),
    );
  }

  // ============================================================
  // BOTTOM NAVIGATION
  // ============================================================

  Widget _buildBottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF09152A),
        border: Border(
          top: BorderSide(
            color: Color(0xFF172944),
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        backgroundColor: const Color(0xFF09152A),
        elevation: 0,
        selectedItemColor: blue,
        unselectedItemColor: const Color(0xFF60708C),
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_outlined,
            ),
            activeIcon: Icon(
              Icons.home_rounded,
            ),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.assignment_outlined,
            ),
            activeIcon: Icon(
              Icons.assignment_rounded,
            ),
            label: 'Reports',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.person_outline_rounded,
            ),
            activeIcon: Icon(
              Icons.person_rounded,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}