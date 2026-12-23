import 'dart:ui';

import 'package:flutter/material.dart';
import '../auth/login_screen.dart';

class AuthorityDashboard extends StatefulWidget {
  const AuthorityDashboard({super.key});

  @override
  State<AuthorityDashboard> createState() =>
      _AuthorityDashboardState();
}

class _AuthorityDashboardState
    extends State<AuthorityDashboard> {
  int _selectedIndex = 0;

  // ------------------------------------------------------------
  // SAMPLE REPORT DATA
  // ------------------------------------------------------------

  final List<Map<String, dynamic>> _reports = [
    {
      'title': 'Large Pothole',
      'location': 'MG Road, Kochi',
      'category': 'Road',
      'department': 'PWD',
      'severity': 'HIGH',
      'status': 'In Progress',
      'image': 'assets/images/pothole.jpg',
      'icon': Icons.warning_amber_rounded,
    },
    {
      'title': 'Faulty Traffic Signal',
      'location': 'Main Junction, Kochi',
      'category': 'Traffic Signal',
      'department': 'Traffic Department',
      'severity': 'MEDIUM',
      'status': 'Pending',
      'image': 'assets/images/traffic_signal.jpg',
      'icon': Icons.traffic_rounded,
    },
    {
      'title': 'Broken Street Light',
      'location': 'Market Road, Kochi',
      'category': 'Street Light',
      'department': 'KSEB',
      'severity': 'MEDIUM',
      'status': 'Resolved',
      'image': 'assets/images/streetlight.jpg',
      'icon': Icons.lightbulb_outline_rounded,
    },
    {
      'title': 'Overflowing Garbage',
      'location': 'Town Market, Kochi',
      'category': 'Waste',
      'department': 'Municipality',
      'severity': 'LOW',
      'status': 'Submitted',
      'image': 'assets/images/garbage.jpg',
      'icon': Icons.delete_outline_rounded,
    },
  ];

  // ------------------------------------------------------------
  // BUILD
  // ------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF061A38),
      body: Stack(
        children: [
          // Background glows
          _buildGlow(
            top: -150,
            left: -120,
            size: 420,
          ),

          _buildGlow(
            top: 300,
            right: -180,
            size: 420,
          ),

          _buildGlow(
            bottom: -200,
            left: 180,
            size: 400,
          ),

          SafeArea(
            child: IndexedStack(
              index: _selectedIndex,
              children: [
                _buildHome(),
                _buildReports(),
                _buildAnalytics(),
                _buildProfile(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // ------------------------------------------------------------
  // BACKGROUND GLOW
  // ------------------------------------------------------------

  Widget _buildGlow({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required double size,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF168BFF).withOpacity(0.10),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 90,
            sigmaY: 90,
          ),
          child: Container(
            color: Colors.transparent,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HOME
  // ============================================================

  Widget _buildHome() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        20,
        18,
        20,
        30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),

          const SizedBox(height: 28),

          _buildWelcomeCard(),

          const SizedBox(height: 22),

          _buildStatistics(),

          const SizedBox(height: 28),

          _buildSectionHeader(
            'Priority Alerts',
            'View all',
            () {
              setState(() {
                _selectedIndex = 1;
              });
            },
          ),

          const SizedBox(height: 14),

          _buildPriorityAlert(),

          const SizedBox(height: 30),

          _buildSectionHeader(
            'Recent Reports',
            'View all',
            () {
              setState(() {
                _selectedIndex = 1;
              });
            },
          ),

          const SizedBox(height: 14),

          ..._reports.skip(1).map(
            (report) => Padding(
              padding: const EdgeInsets.only(
                bottom: 13,
              ),
              child: _buildReportCard(report),
            ),
          ),

          const SizedBox(height: 20),

          _buildInfoBanner(),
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
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF1678FF),
                Color(0xFF20B8FF),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF168BFF)
                    .withOpacity(0.30),
                blurRadius: 18,
              ),
            ],
          ),
          child: const Icon(
            Icons.location_city_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),

        const SizedBox(width: 13),

        Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Smart',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(
                    text: 'City',
                    style: TextStyle(
                      color: Color(0xFF20B8FF),
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),

            Text(
              'AUTHORITY PORTAL',
              style: TextStyle(
                color: Colors.white.withOpacity(0.48),
                fontSize: 8,
                letterSpacing: 2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        const Spacer(),

        // Notification
        GestureDetector(
          onTap: () {
            _showMessage(
              'You have 3 priority notifications.',
            );
          },
          child: Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.07),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white.withOpacity(0.12),
              ),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: Colors.white,
                    size: 23,
                  ),
                ),

                Positioned(
                  right: 10,
                  top: 8,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Color(0xFF20B8FF),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // WELCOME CARD
  // ============================================================

  Widget _buildWelcomeCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 20,
          sigmaY: 20,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF16477C)
                    .withOpacity(0.75),
                const Color(0xFF0B294E)
                    .withOpacity(0.75),
              ],
            ),
            border: Border.all(
              color: const Color(0xFF35BFFF)
                  .withOpacity(0.28),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good Morning 👋',
                      style: TextStyle(
                        color: Colors.white
                            .withOpacity(0.60),
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Welcome, Authority',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Manage and resolve civic issues\n'
                      'assigned to your department.',
                      style: TextStyle(
                        color: Colors.white
                            .withOpacity(0.60),
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                width: 75,
                height: 75,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF20B8FF)
                      .withOpacity(0.10),
                  border: Border.all(
                    color: const Color(0xFF20B8FF)
                        .withOpacity(0.30),
                  ),
                ),
                child: const Icon(
                  Icons.account_balance_rounded,
                  color: Color(0xFF62D4FF),
                  size: 38,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // STATISTICS
  // ============================================================

  Widget _buildStatistics() {
    return Row(
      children: [
        Expanded(
          child: _statCard(
            '12',
            'Total Reports',
            Icons.description_outlined,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _statCard(
            '05',
            'Pending',
            Icons.pending_actions_rounded,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _statCard(
            '03',
            'High Priority',
            Icons.priority_high_rounded,
          ),
        ),
      ],
    );
  }

  Widget _statCard(
    String number,
    String title,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.055),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withOpacity(0.10),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: const Color(0xFF43C8FF),
            size: 23,
          ),

          const SizedBox(height: 10),

          Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.50),
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION HEADER
  // ============================================================

  Widget _buildSectionHeader(
    String title,
    String action,
    VoidCallback onTap,
  ) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),

        const Spacer(),

        GestureDetector(
          onTap: onTap,
          child: Text(
            action,
            style: const TextStyle(
              color: Color(0xFF20B8FF),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // PRIORITY ALERT
  // ============================================================

  Widget _buildPriorityAlert() {
    final report = _reports[0];

    return GestureDetector(
      onTap: () {
        _showReportDetails(report);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(21),
          gradient: LinearGradient(
            colors: [
              const Color(0xFF173B66)
                  .withOpacity(0.90),
              const Color(0xFF0B294D)
                  .withOpacity(0.90),
            ],
          ),
          border: Border.all(
            color: const Color(0xFF20B8FF)
                .withOpacity(0.35),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF168BFF)
                  .withOpacity(0.08),
              blurRadius: 20,
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                report['image'],
                width: 72,
                height: 72,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) {
                  return Container(
                    width: 72,
                    height: 72,
                    color: const Color(0xFF163A63),
                    child: const Icon(
                      Icons.warning_amber_rounded,
                      color: Color(0xFF48CFFF),
                      size: 30,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _severityBadge(
                        report['severity'],
                      ),

                      const Spacer(),

                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white38,
                        size: 14,
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    report['title'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: Color(0xFF54CFFF),
                        size: 14,
                      ),

                      const SizedBox(width: 4),

                      Expanded(
                        child: Text(
                          report['location'],
                          overflow:
                              TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white
                                .withOpacity(0.52),
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 7),

                  _statusBadge(
                    report['status'],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // REPORT CARD
  // ============================================================

  Widget _buildReportCard(
    Map<String, dynamic> report,
  ) {
    return GestureDetector(
      onTap: () {
        _showReportDetails(report);
      },
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.055),
          borderRadius: BorderRadius.circular(19),
          border: Border.all(
            color: Colors.white.withOpacity(0.09),
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: Image.asset(
                report['image'],
                width: 62,
                height: 62,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) {
                  return Container(
                    width: 62,
                    height: 62,
                    color: const Color(0xFF163A63),
                    child: Icon(
                      report['icon'],
                      color: const Color(0xFF48CFFF),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: 13),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    report['title'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: Color(0xFF43C8FF),
                        size: 13,
                      ),

                      const SizedBox(width: 3),

                      Expanded(
                        child: Text(
                          report['location'],
                          overflow:
                              TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white
                                .withOpacity(0.48),
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 7),

                  Row(
                    children: [
                      _severityBadge(
                        report['severity'],
                        small: true,
                      ),

                      const SizedBox(width: 7),

                      _statusBadge(
                        report['status'],
                        small: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.white38,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // BADGES
  // ============================================================

  Widget _severityBadge(
    String severity, {
    bool small = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 7 : 9,
        vertical: small ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: _severityColor(severity)
            .withOpacity(0.13),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: _severityColor(severity)
              .withOpacity(0.28),
        ),
      ),
      child: Text(
        severity,
        style: TextStyle(
          color: _severityColor(severity),
          fontSize: small ? 8 : 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Color _severityColor(String severity) {
    switch (severity) {
      case 'HIGH':
        return const Color(0xFFFF6B81);
      case 'MEDIUM':
        return const Color(0xFFFFC857);
      default:
        return const Color(0xFF4DDBA5);
    }
  }

  Widget _statusBadge(
    String status, {
    bool small = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 7 : 9,
        vertical: small ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF20B8FF)
            .withOpacity(0.10),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: const Color(0xFF66D7FF),
          fontSize: small ? 8 : 9,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ============================================================
  // INFO BANNER
  // ============================================================

  Widget _buildInfoBanner() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFF20B8FF)
            .withOpacity(0.07),
        border: Border.all(
          color: const Color(0xFF20B8FF)
              .withOpacity(0.16),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.auto_awesome_outlined,
            color: Color(0xFF46C9FF),
            size: 24,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              'AI automatically prioritises reports '
              'based on issue severity.',
              style: TextStyle(
                color: Colors.white.withOpacity(0.55),
                fontSize: 11,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // REPORTS PAGE
  // ============================================================

  Widget _buildReports() {
    return Column(
      children: [
        _pageHeader(
          'Reports',
          'All civic issues assigned to you',
        ),

        Expanded(
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              20,
              10,
              20,
              25,
            ),
            itemCount: _reports.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(
                  bottom: 14,
                ),
                child: _buildLargeReportCard(
                  _reports[index],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLargeReportCard(
    Map<String, dynamic> report,
  ) {
    return GestureDetector(
      onTap: () {
        _showReportDetails(report);
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.055),
          borderRadius: BorderRadius.circular(21),
          border: Border.all(
            color: Colors.white.withOpacity(0.10),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    report['image'],
                    width: 82,
                    height: 82,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (context, error, stackTrace) {
                      return Container(
                        width: 82,
                        height: 82,
                        color: const Color(0xFF163A63),
                        child: Icon(
                          report['icon'],
                          color:
                              const Color(0xFF48CFFF),
                          size: 32,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              report['title'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight:
                                    FontWeight.w800,
                              ),
                            ),
                          ),

                          _severityBadge(
                            report['severity'],
                            small: true,
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      Text(
                        report['category'],
                        style: const TextStyle(
                          color: Color(0xFF51CAFF),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            color:
                                Color(0xFF43C8FF),
                            size: 14,
                          ),

                          const SizedBox(width: 4),

                          Expanded(
                            child: Text(
                              report['location'],
                              overflow:
                                  TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white
                                    .withOpacity(0.50),
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: _detailChip(
                    Icons.business_outlined,
                    report['department'],
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: _detailChip(
                    Icons.info_outline_rounded,
                    report['status'],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // ANALYTICS
  // ============================================================

  Widget _buildAnalytics() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        20,
        18,
        20,
        30,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          _pageHeader(
            'Analytics',
            'Department performance overview',
          ),

          const SizedBox(height: 22),

          _buildAnalyticsSummary(),

          const SizedBox(height: 22),

          const Text(
            'Issues by Category',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 15),

          _analyticsBar(
            'Road',
            0.78,
            '42%',
          ),

          _analyticsBar(
            'Street Light',
            0.55,
            '25%',
          ),

          _analyticsBar(
            'Traffic Signal',
            0.40,
            '18%',
          ),

          _analyticsBar(
            'Waste',
            0.30,
            '15%',
          ),

          const SizedBox(height: 22),

          _buildResolutionCard(),
        ],
      ),
    );
  }

  Widget _buildAnalyticsSummary() {
    return Row(
      children: [
        Expanded(
          child: _analyticsNumber(
            '78%',
            'Resolution Rate',
            Icons.trending_up_rounded,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _analyticsNumber(
            '2.4',
            'Avg. Days',
            Icons.timer_outlined,
          ),
        ),
      ],
    );
  }

  Widget _analyticsNumber(
    String number,
    String title,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.055),
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: Colors.white.withOpacity(0.10),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xFF42C8FF),
            size: 25,
          ),

          const SizedBox(height: 12),

          Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.50),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _analyticsBar(
    String title,
    double value,
    String percentage,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.70),
                  fontSize: 12,
                ),
              ),

              const Spacer(),

              Text(
                percentage,
                style: const TextStyle(
                  color: Color(0xFF55CEFF),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 7,
              backgroundColor:
                  Colors.white.withOpacity(0.08),
              valueColor:
                  const AlwaysStoppedAnimation(
                Color(0xFF20B8FF),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResolutionCard() {
    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            const Color(0xFF144A7D)
                .withOpacity(0.60),
            const Color(0xFF0A284B)
                .withOpacity(0.60),
          ],
        ),
        border: Border.all(
          color: const Color(0xFF20B8FF)
              .withOpacity(0.20),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF20B8FF)
                  .withOpacity(0.12),
            ),
            child: const Icon(
              Icons.check_circle_outline_rounded,
              color: Color(0xFF4DDBA5),
              size: 28,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Great Progress!',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  '23 issues were resolved this month.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.50),
                    fontSize: 11,
                  ),
                ),
              ],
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
        18,
        20,
        30,
      ),
      child: Column(
        children: [
          _pageHeader(
            'Profile',
            'Authority account',
          ),

          const SizedBox(height: 28),

          Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF1678FF),
                  Color(0xFF20B8FF),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF168BFF)
                      .withOpacity(0.30),
                  blurRadius: 25,
                ),
              ],
            ),
            child: const Icon(
              Icons.account_balance_rounded,
              color: Colors.white,
              size: 43,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Authority Officer',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            'Public Works Department',
            style: TextStyle(
              color: Colors.white.withOpacity(0.50),
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 28),

          _profileItem(
            Icons.badge_outlined,
            'Authority ID',
            'AUTH-001',
          ),

          _profileItem(
            Icons.business_outlined,
            'Department',
            'PWD',
          ),

          _profileItem(
            Icons.location_on_outlined,
            'Location',
            'Kochi, Kerala',
          ),

          _profileItem(
            Icons.email_outlined,
            'Email',
            'authority@smartcity.com',
          ),

          const SizedBox(height: 15),

          GestureDetector(
            onTap: _logout,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: 16,
              ),
              decoration: BoxDecoration(
                color: Colors.redAccent.withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.redAccent.withOpacity(0.20),
                ),
              ),
              child: const Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.logout_rounded,
                    color: Colors.redAccent,
                    size: 20,
                  ),

                  SizedBox(width: 9),

                  Text(
                    'Logout',
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileItem(
    IconData icon,
    String title,
    String value,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.055),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF48CFFF),
            size: 21,
          ),

          const SizedBox(width: 13),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.40),
                  fontSize: 9,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PAGE HEADER
  // ============================================================

  Widget _pageHeader(
    String title,
    String subtitle,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 2,
        right: 2,
        top: 4,
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.45),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DETAIL CHIP
  // ============================================================

  Widget _detailChip(
    IconData icon,
    String text,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.045),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF43C8FF),
            size: 14,
          ),

          const SizedBox(width: 6),

          Expanded(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withOpacity(0.55),
                fontSize: 9,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BOTTOM NAVIGATION
  // ============================================================

  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF071D3A)
            .withOpacity(0.96),
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.08),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceAround,
            children: [
              _navItem(
                0,
                Icons.dashboard_outlined,
                Icons.dashboard_rounded,
                'Home',
              ),

              _navItem(
                1,
                Icons.description_outlined,
                Icons.description_rounded,
                'Reports',
              ),

              _navItem(
                2,
                Icons.bar_chart_outlined,
                Icons.bar_chart_rounded,
                'Analytics',
              ),

              _navItem(
                3,
                Icons.person_outline_rounded,
                Icons.person_rounded,
                'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    int index,
    IconData icon,
    IconData activeIcon,
    String title,
  ) {
    final bool selected =
        _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 200,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF168BFF)
                  .withOpacity(0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selected ? activeIcon : icon,
              color: selected
                  ? const Color(0xFF32C2FF)
                  : Colors.white.withOpacity(0.40),
              size: 22,
            ),

            const SizedBox(height: 4),

            Text(
              title,
              style: TextStyle(
                color: selected
                    ? const Color(0xFF32C2FF)
                    : Colors.white.withOpacity(0.40),
                fontSize: 9,
                fontWeight: selected
                    ? FontWeight.w700
                    : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // REPORT DETAILS
  // ============================================================

  void _showReportDetails(
    Map<String, dynamic> report,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(
            20,
            12,
            20,
            25,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFF0A2649),
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(30),
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 45,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius:
                            BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(20),
                    child: Image.asset(
                      report['image'],
                      width: double.infinity,
                      height: 190,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (context, error, stackTrace) {
                        return Container(
                          height: 190,
                          color:
                              const Color(0xFF163A63),
                          child: Center(
                            child: Icon(
                              report['icon'],
                              color:
                                  const Color(0xFF48CFFF),
                              size: 60,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 18),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          report['title'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight:
                                FontWeight.w800,
                          ),
                        ),
                      ),

                      _severityBadge(
                        report['severity'],
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  _detailRow(
                    Icons.location_on_outlined,
                    'Location',
                    report['location'],
                  ),

                  _detailRow(
                    Icons.category_outlined,
                    'Category',
                    report['category'],
                  ),

                  _detailRow(
                    Icons.business_outlined,
                    'Department',
                    report['department'],
                  ),

                  _detailRow(
                    Icons.info_outline_rounded,
                    'Status',
                    report['status'],
                  ),

                  const SizedBox(height: 18),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _showResolveDialog(report);
                      },
                      icon: const Icon(
                        Icons.camera_alt_outlined,
                      ),
                      label: const Text(
                        'Resolve & Upload Proof',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF168BFF),
                        foregroundColor: Colors.white,
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _detailRow(
    IconData icon,
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFF20B8FF)
                  .withOpacity(0.08),
              borderRadius:
                  BorderRadius.circular(11),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF48CFFF),
              size: 19,
            ),
          ),

          const SizedBox(width: 12),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.40),
                  fontSize: 9,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // RESOLVE DIALOG
  // ============================================================

  void _showResolveDialog(
    Map<String, dynamic> report,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0C2B50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: const Text(
            'Resolve Issue',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: Text(
            'Upload a proof photo after resolving '
            '"${report['title']}".',
            style: TextStyle(
              color: Colors.white.withOpacity(0.60),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.55),
                ),
              ),
            ),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                _showMessage(
                  'Proof upload will be connected to the backend.',
                );
              },
              icon: const Icon(
                Icons.camera_alt_outlined,
                size: 18,
              ),
              label: const Text('Upload Proof'),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF168BFF),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        );
      },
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
          backgroundColor: const Color(0xFF0C2B50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: const Text(
            'Logout',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: Text(
            'Are you sure you want to logout?',
            style: TextStyle(
              color: Colors.white.withOpacity(0.60),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.55),
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                // Close logout dialog first
                Navigator.pop(dialogContext);

                // Completely remove the authority
                // dashboard from the navigation stack
                // and return to Login Screen.
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const LoginScreen(),
                  ),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // MESSAGE
  // ============================================================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF123B70),
      ),
    );
  }
}