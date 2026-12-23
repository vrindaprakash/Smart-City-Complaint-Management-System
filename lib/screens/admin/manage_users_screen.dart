import 'package:flutter/material.dart';

class ManageUsersScreen extends StatefulWidget {
  const ManageUsersScreen({super.key});

  @override
  State<ManageUsersScreen> createState() => _ManageUsersScreenState();
}

class _ManageUsersScreenState extends State<ManageUsersScreen> {
  final Color background = const Color(0xFF071225);
  final Color cardColor = const Color(0xFF0D1A31);
  final Color blue = const Color(0xFF00B8FF);
  final Color cyan = const Color(0xFF19D3AE);

  final TextEditingController searchController =
      TextEditingController();

  String searchText = '';

  // Sample users for UI testing.
  // These will later come from MySQL.
  final List<Map<String, dynamic>> users = [
    {
      'name': 'Arjun Kumar',
      'email': 'arjun@gmail.com',
      'phone': '+91 9876543210',
      'location': 'Kochi, Kerala',
      'status': 'Active',
    },
    {
      'name': 'Ananya Nair',
      'email': 'ananya@gmail.com',
      'phone': '+91 9876543211',
      'location': 'Kozhikode, Kerala',
      'status': 'Active',
    },
    {
      'name': 'Rahul Menon',
      'email': 'rahul@gmail.com',
      'phone': '+91 9876543212',
      'location': 'Kannur, Kerala',
      'status': 'Inactive',
    },
    {
      'name': 'Meera Joseph',
      'email': 'meera@gmail.com',
      'phone': '+91 9876543213',
      'location': 'Thrissur, Kerala',
      'status': 'Active',
    },
    {
      'name': 'Vishnu Raj',
      'email': 'vishnu@gmail.com',
      'phone': '+91 9876543214',
      'location': 'Kollam, Kerala',
      'status': 'Active',
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get filteredUsers {
    if (searchText.trim().isEmpty) {
      return users;
    }

    return users.where((user) {
      final name = user['name'].toString().toLowerCase();
      final email = user['email'].toString().toLowerCase();

      return name.contains(searchText.toLowerCase()) ||
          email.contains(searchText.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manage Users',
              style: TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Registered citizens',
              style: TextStyle(
                color: Color(0xFF71809D),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopSection(),
            Expanded(
              child: _buildUserList(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        onPressed: _showAddUserDialog,
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: const Text(
          'Add User',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // TOP SECTION
  // ============================================================

  Widget _buildTopSection() {
    final activeUsers = users
        .where((user) => user['status'] == 'Active')
        .length;

    final inactiveUsers = users
        .where((user) => user['status'] == 'Inactive')
        .length;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        20,
        8,
        20,
        15,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _summaryCard(
                  users.length.toString(),
                  'Total Users',
                  Icons.people_alt_outlined,
                  blue,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _summaryCard(
                  activeUsers.toString(),
                  'Active',
                  Icons.check_circle_outline_rounded,
                  cyan,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _summaryCard(
                  inactiveUsers.toString(),
                  'Inactive',
                  Icons.pause_circle_outline_rounded,
                  Colors.orange,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          _buildSearchBar(),
        ],
      ),
    );
  }

  // ============================================================
  // SUMMARY CARD
  // ============================================================

  Widget _summaryCard(
    String value,
    String title,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 14,
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 21,
          ),

          const SizedBox(height: 7),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF71809D),
              fontSize: 9.5,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SEARCH
  // ============================================================

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: TextField(
        controller: searchController,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
        ),
        onChanged: (value) {
          setState(() {
            searchText = value;
          });
        },
        decoration: const InputDecoration(
          border: InputBorder.none,
          prefixIcon: Icon(
            Icons.search_rounded,
            color: Color(0xFF71809D),
          ),
          hintText: 'Search users by name or email...',
          hintStyle: TextStyle(
            color: Color(0xFF596983),
            fontSize: 12,
          ),
          contentPadding: EdgeInsets.symmetric(
            vertical: 15,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // USER LIST
  // ============================================================

  Widget _buildUserList() {
    final displayedUsers = filteredUsers;

    if (displayedUsers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: cardColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person_search_rounded,
                color: Color(0xFF71809D),
                size: 34,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'No users found',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Try another search.',
              style: TextStyle(
                color: Color(0xFF71809D),
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        20,
        0,
        20,
        100,
      ),
      itemCount: displayedUsers.length,
      itemBuilder: (context, index) {
        return _buildUserCard(
          displayedUsers[index],
        );
      },
    );
  }

  // ============================================================
  // USER CARD
  // ============================================================

  Widget _buildUserCard(
    Map<String, dynamic> user,
  ) {
    final bool isActive =
        user['status'] == 'Active';

    final String name = user['name'];
    final String email = user['email'];
    final String phone = user['phone'];
    final String location = user['location'];

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(15),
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
              // Avatar
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      blue,
                      cyan,
                    ],
                  ),
                ),
                child: Center(
                  child: Text(
                    _getInitials(name),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 13),

              // Name + email
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      email,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF71809D),
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ),

              _statusChip(
                isActive,
              ),
            ],
          ),

          const SizedBox(height: 15),

          Container(
            height: 1,
            color: const Color(0xFF192D4B),
          ),

          const SizedBox(height: 13),

          Row(
            children: [
              const Icon(
                Icons.phone_outlined,
                color: Color(0xFF60708C),
                size: 15,
              ),

              const SizedBox(width: 7),

              Expanded(
                child: Text(
                  phone,
                  style: const TextStyle(
                    color: Color(0xFF9AA7BD),
                    fontSize: 10.5,
                  ),
                ),
              ),

              const Icon(
                Icons.location_on_outlined,
                color: Color(0xFF60708C),
                size: 15,
              ),

              const SizedBox(width: 5),

              Expanded(
                child: Text(
                  location,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF9AA7BD),
                    fontSize: 10.5,
                  ),
                ),
              ),

              const SizedBox(width: 4),

              PopupMenuButton<String>(
                color: const Color(0xFF162544),
                icon: const Icon(
                  Icons.more_vert_rounded,
                  color: Color(0xFF71809D),
                  size: 20,
                ),
                onSelected: (value) {
                  if (value == 'view') {
                    _showUserDetails(user);
                  } else if (value == 'status') {
                    _toggleUserStatus(user);
                  } else if (value == 'delete') {
                    _deleteUser(user);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'view',
                    child: Row(
                      children: [
                        Icon(
                          Icons.visibility_outlined,
                          color: Colors.white,
                          size: 18,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'View Details',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'status',
                    child: Row(
                      children: [
                        Icon(
                          isActive
                              ? Icons.pause_circle_outline
                              : Icons.check_circle_outline,
                          color: isActive
                              ? Colors.orange
                              : cyan,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          isActive
                              ? 'Deactivate'
                              : 'Activate',
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.redAccent,
                          size: 18,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Delete User',
                          style: TextStyle(
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // STATUS CHIP
  // ============================================================

  Widget _statusChip(bool isActive) {
    final Color color =
        isActive ? cyan : Colors.orange;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            height: 6,
            width: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 5),

          Text(
            isActive ? 'Active' : 'Inactive',
            style: TextStyle(
              color: color,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INITIALS
  // ============================================================

  String _getInitials(String name) {
    final parts = name.trim().split(' ');

    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'
          .toUpperCase();
    }

    return name.isNotEmpty
        ? name[0].toUpperCase()
        : '?';
  }

  // ============================================================
  // VIEW USER DETAILS
  // ============================================================

  void _showUserDetails(
    Map<String, dynamic> user,
  ) {
    final bool isActive =
        user['status'] == 'Active';

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0D1A31),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            22,
            25,
            22,
            30,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      blue,
                      cyan,
                    ],
                  ),
                ),
                child: Center(
                  child: Text(
                    _getInitials(user['name']),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                user['name'],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                user['email'],
                style: const TextStyle(
                  color: Color(0xFF71809D),
                  fontSize: 11,
                ),
              ),

              const SizedBox(height: 22),

              _detailRow(
                Icons.phone_outlined,
                'Phone',
                user['phone'],
              ),

              _detailRow(
                Icons.location_on_outlined,
                'Location',
                user['location'],
              ),

              _detailRow(
                Icons.verified_user_outlined,
                'Status',
                isActive ? 'Active' : 'Inactive',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(
    IconData icon,
    String label,
    String value,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF111F38),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: blue,
            size: 18,
          ),

          const SizedBox(width: 12),

          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF71809D),
              fontSize: 11,
            ),
          ),

          const Spacer(),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // TOGGLE STATUS
  // ============================================================

  void _toggleUserStatus(
    Map<String, dynamic> user,
  ) {
    setState(() {
      user['status'] =
          user['status'] == 'Active'
              ? 'Inactive'
              : 'Active';
    });

    _showMessage(
      '${user['name']} is now ${user['status']}.',
    );
  }

  // ============================================================
  // DELETE USER
  // ============================================================

  void _deleteUser(
    Map<String, dynamic> user,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0D1A31),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Delete User?',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to delete ${user['name']}?',
            style: const TextStyle(
              color: Color(0xFF9AA7BD),
              fontSize: 13,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: Color(0xFF71809D),
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  users.remove(user);
                });

                Navigator.pop(context);

                _showMessage(
                  '${user['name']} deleted.',
                );
              },
              child: const Text(
                'Delete',
                style: TextStyle(
                  color: Colors.redAccent,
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
  // ADD USER
  // ============================================================

  void _showAddUserDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0D1A31),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Add New User',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dialogTextField(
                  controller: nameController,
                  hint: 'Full name',
                  icon: Icons.person_outline,
                ),

                const SizedBox(height: 12),

                _dialogTextField(
                  controller: emailController,
                  hint: 'Email address',
                  icon: Icons.email_outlined,
                ),

                const SizedBox(height: 12),

                _dialogTextField(
                  controller: phoneController,
                  hint: 'Phone number',
                  icon: Icons.phone_outlined,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: Color(0xFF71809D),
                ),
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    emailController.text.trim().isEmpty) {
                  _showMessage(
                    'Please enter name and email.',
                  );
                  return;
                }

                setState(() {
                  users.add({
                    'name': nameController.text.trim(),
                    'email': emailController.text.trim(),
                    'phone': phoneController.text.trim().isEmpty
                        ? 'Not provided'
                        : phoneController.text.trim(),
                    'location': 'Not provided',
                    'status': 'Active',
                  });
                });

                Navigator.pop(context);

                _showMessage(
                  'User added successfully.',
                );
              },
              child: const Text(
                'Add User',
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _dialogTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 13,
      ),
      decoration: InputDecoration(
        prefixIcon: Icon(
          icon,
          color: blue,
          size: 19,
        ),
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF60708C),
          fontSize: 12,
        ),
        filled: true,
        fillColor: const Color(0xFF111F38),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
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
        backgroundColor: const Color(0xFF162544),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}