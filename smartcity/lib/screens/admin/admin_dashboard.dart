import 'package:flutter/material.dart';
import '../auth/login_screen.dart';
import 'manage_users_screen.dart';
import 'manage_authorities_screen.dart';
import 'manage_departments_screen.dart';
import 'manage_categories_screen.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final Color background = const Color(0xFF071225);
  final Color cardColor = const Color(0xFF0D1A31);
  final Color blue = const Color(0xFF00B8FF);
  final Color cyan = const Color(0xFF19D3AE);

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            _buildDashboard(),
            _buildManagement(),
            _buildProfile(),
          ],
        ),
      ),

      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // ============================================================
  // ADMIN DASHBOARD
  // ============================================================

  Widget _buildDashboard() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        20,
        16,
        20,
        30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),

          const SizedBox(height: 28),

          const Text(
            'Welcome, Admin 👋',
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Manage and monitor the SmartCity system.',
            style: TextStyle(
              color: Color(0xFF8997B3),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 26),

          _buildSystemStatus(),

          const SizedBox(height: 28),

          _sectionTitle(
            'System Overview',
            'Current SmartCity statistics',
          ),

          const SizedBox(height: 14),

          _buildStatistics(),

          const SizedBox(height: 28),

          _sectionTitle(
            'Complaint Overview',
            'Monitor reported civic issues',
          ),

          const SizedBox(height: 14),

          _buildComplaintOverview(),

          const SizedBox(height: 28),

          _sectionTitle(
            'Quick Management',
            'Manage the SmartCity system',
          ),

          const SizedBox(height: 14),

          _buildManagementGrid(),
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
          height: 47,
          width: 47,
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
            Icons.admin_panel_settings_rounded,
            color: Colors.white,
            size: 26,
          ),
        ),

        const SizedBox(width: 12),

        const Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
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
                'Administration Panel',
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
        ),

        const SizedBox(width: 8),

        _headerIcon(
          Icons.person_outline_rounded,
        ),
      ],
    );
  }

  Widget _headerIcon(IconData icon) {
    return Container(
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
    );
  }

  // ============================================================
  // SYSTEM STATUS
  // ============================================================

  Widget _buildSystemStatus() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF0C4771),
            Color(0xFF0B294A),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: const Color(0xFF17638C),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: cyan.withOpacity(0.13),
            ),
            child: const Icon(
              Icons.check_circle_outline_rounded,
              color: Color(0xFF19D3AE),
              size: 28,
            ),
          ),

          const SizedBox(width: 14),

          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'System Operational',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  'All SmartCity services are running normally.',
                  style: TextStyle(
                    color: Color(0xFF9CAAC4),
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: cyan.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'ONLINE',
              style: TextStyle(
                color: Color(0xFF19D3AE),
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _sectionTitle(
    String title,
    String subtitle,
  ) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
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

  Widget _buildStatistics() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _statCard(
                '125',
                'Users',
                Icons.people_outline_rounded,
                blue,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _statCard(
                '18',
                'Authorities',
                Icons.badge_outlined,
                cyan,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _statCard(
                '04',
                'Departments',
                Icons.account_balance_outlined,
                Colors.orange,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _statCard(
                '04',
                'Categories',
                Icons.category_outlined,
                Colors.purpleAccent,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _statCard(
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 21,
            ),
          ),

          const SizedBox(width: 11),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF71809D),
                  fontSize: 10.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // COMPLAINT OVERVIEW
  // ============================================================

  Widget _buildComplaintOverview() {
    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _complaintStat(
                  '245',
                  'Total',
                  blue,
                ),
              ),

              _verticalDivider(),

              Expanded(
                child: _complaintStat(
                  '52',
                  'Pending',
                  Colors.orange,
                ),
              ),

              _verticalDivider(),

              Expanded(
                child: _complaintStat(
                  '193',
                  'Resolved',
                  cyan,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          ClipRRect(
            borderRadius:
                BorderRadius.circular(8),
            child: Row(
              children: [
                Expanded(
                  flex: 79,
                  child: Container(
                    height: 8,
                    color: cyan,
                  ),
                ),

                Expanded(
                  flex: 21,
                  child: Container(
                    height: 8,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              _legend(
                'Resolved',
                cyan,
              ),

              const SizedBox(width: 18),

              _legend(
                'Pending',
                Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _complaintStat(
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF71809D),
            fontSize: 10.5,
          ),
        ),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: 40,
      width: 1,
      color: const Color(0xFF203451),
    );
  }

  Widget _legend(
    String label,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          height: 7,
          width: 7,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),

        const SizedBox(width: 6),

        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF7D8BA6),
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // MANAGEMENT GRID
  // ============================================================

  Widget _buildManagementGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _managementCard(
                Icons.people_alt_outlined,
                'Manage Users',
                '125 registered users',
                blue,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const ManageUsersScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _managementCard(
                Icons.admin_panel_settings_outlined,
                'Authorities',
                '18 authorities',
                cyan,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const ManageAuthoritiesScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _managementCard(
                Icons.account_balance_outlined,
                'Departments',
                '04 departments',
                Colors.orange,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const ManageDepartmentsScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _managementCard(
                Icons.category_outlined,
                'Categories',
                '04 issue categories',
                Colors.purpleAccent,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const ManageCategoriesScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _managementCard(
    IconData icon,
    String title,
    String subtitle,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius:
          BorderRadius.circular(19),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius:
              BorderRadius.circular(19),
          border: Border.all(
            color: const Color(0xFF192D4B),
          ),
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: color.withOpacity(0.10),
                borderRadius:
                    BorderRadius.circular(13),
              ),
              child: Icon(
                icon,
                color: color,
                size: 23,
              ),
            ),

            const SizedBox(height: 13),

            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF71809D),
                fontSize: 10,
              ),
            ),

            const SizedBox(height: 10),

            const Align(
              alignment: Alignment.centerRight,
              child: Icon(
                Icons.arrow_forward_rounded,
                color: Color(0xFF52617B),
                size: 17,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // MANAGEMENT PAGE
  // ============================================================

  Widget _buildManagement() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        20,
        22,
        20,
        30,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Text(
            'Management',
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Control SmartCity users, authorities and configuration.',
            style: TextStyle(
              color: Color(0xFF8997B3),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 25),

          _managementListTile(
            Icons.people_alt_outlined,
            'Manage Users',
            'View and manage registered citizens',
            blue,
          ),

          _managementListTile(
            Icons.admin_panel_settings_outlined,
            'Manage Authorities',
            'Manage authority accounts and assignments',
            cyan,
          ),

          _managementListTile(
            Icons.account_balance_outlined,
            'Manage Departments',
            'Configure city departments',
            Colors.orange,
          ),

          _managementListTile(
            Icons.category_outlined,
            'Manage Categories',
            'Configure issue categories and routing',
            Colors.purpleAccent,
          ),
        ],
      ),
    );
  }

  Widget _managementListTile(
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius:
            BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 7,
        ),

        leading: Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            color: color.withOpacity(0.10),
            borderRadius:
                BorderRadius.circular(13),
          ),
          child: Icon(
            icon,
            color: color,
          ),
        ),

        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),

        subtitle: Padding(
          padding:
              const EdgeInsets.only(top: 4),
          child: Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF71809D),
              fontSize: 11,
            ),
          ),
        ),

        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: Color(0xFF52617B),
        ),

        onTap: () {
          if (title == 'Manage Users') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const ManageUsersScreen(),
              ),
            );
          } else if (title ==
              'Manage Authorities') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const ManageAuthoritiesScreen(),
              ),
            );
          } else if (title ==
              'Manage Departments') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const ManageDepartmentsScreen(),
              ),
            );
          } else if (title ==
              'Manage Categories') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const ManageCategoriesScreen(),
              ),
            );
          }
        },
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
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Color(0xFF00B8FF),
                  Color(0xFF1478FF),
                ],
              ),
            ),
            child: const Icon(
              Icons.admin_panel_settings_rounded,
              color: Colors.white,
              size: 45,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Administrator',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'SmartCity System Administrator',
            style: TextStyle(
              color: Color(0xFF71809D),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 30),

          _profileOption(
            Icons.person_outline_rounded,
            'Admin Information',
          ),

          _profileOption(
            Icons.security_outlined,
            'Security Settings',
          ),

          _profileOption(
            Icons.notifications_none_rounded,
            'Notifications',
          ),

          _profileOption(
            Icons.help_outline_rounded,
            'Help & Support',
          ),

          _profileOption(
            Icons.logout_rounded,
            'Logout',
            isLogout: true,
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
  }) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius:
            BorderRadius.circular(16),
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

        onTap: () {
          if (isLogout) {
            _logout();
          }
        },
      ),
    );
  }

  // ============================================================
  // LOGOUT
  // ============================================================

  void _logout() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor:
              const Color(0xFF0D1A31),

          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(22),
          ),

          title: const Text(
            'Logout',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),

          content: const Text(
            'Are you sure you want to logout?',
            style: TextStyle(
              color: Color(0xFF8997B3),
              fontSize: 14,
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: Color(0xFF8997B3),
                ),
              ),
            ),

            const SizedBox(width: 5),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const LoginScreen(),
                  ),
                  (route) => false,
                );
              },

              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.redAccent,
                foregroundColor:
                    Colors.white,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 11,
                ),
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(10),
                ),
              ),

              child: const Text(
                'Logout',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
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

        backgroundColor:
            const Color(0xFF09152A),

        elevation: 0,

        selectedItemColor:
            const Color(0xFF00B8FF),

        unselectedItemColor:
            const Color(0xFF60708C),

        type:
            BottomNavigationBarType.fixed,

        selectedFontSize: 11,

        unselectedFontSize: 11,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.dashboard_outlined,
            ),
            activeIcon: Icon(
              Icons.dashboard_rounded,
            ),
            label: 'Dashboard',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.settings_outlined,
            ),
            activeIcon: Icon(
              Icons.settings_rounded,
            ),
            label: 'Manage',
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

  // ============================================================
  // MESSAGE
  // ============================================================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(message),
        behavior:
            SnackBarBehavior.floating,
        backgroundColor:
            const Color(0xFF162544),
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(12),
        ),
      ),
    );
  }
}