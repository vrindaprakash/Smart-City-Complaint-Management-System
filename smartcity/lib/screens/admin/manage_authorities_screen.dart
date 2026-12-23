import 'package:flutter/material.dart';

class ManageAuthoritiesScreen extends StatefulWidget {
  const ManageAuthoritiesScreen({super.key});

  @override
  State<ManageAuthoritiesScreen> createState() =>
      _ManageAuthoritiesScreenState();
}

class _ManageAuthoritiesScreenState
    extends State<ManageAuthoritiesScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _authorities = [
    {
      'name': 'Suresh Kumar',
      'email': 'suresh@smartcity.com',
      'phone': '+91 9876543220',
      'department': 'Public Works Department (PWD)',
      'employeeId': 'AUTH001',
      'status': 'Active',
    },
    {
      'name': 'Anjali Menon',
      'email': 'anjali@smartcity.com',
      'phone': '+91 9876543221',
      'department': 'Municipal Waste Department',
      'employeeId': 'AUTH002',
      'status': 'Active',
    },
    {
      'name': 'Ramesh Nair',
      'email': 'ramesh@smartcity.com',
      'phone': '+91 9876543222',
      'department': 'Electrical / Streetlight Department',
      'employeeId': 'AUTH003',
      'status': 'Inactive',
    },
    {
      'name': 'Priya Joseph',
      'email': 'priya@smartcity.com',
      'phone': '+91 9876543223',
      'department': 'Traffic / Signal Authority',
      'employeeId': 'AUTH004',
      'status': 'Active',
    },
  ];

  List<Map<String, dynamic>> get _filteredAuthorities {
    final query = _searchController.text.toLowerCase().trim();

    if (query.isEmpty) {
      return _authorities;
    }

    return _authorities.where((authority) {
      return authority['name']
              .toString()
              .toLowerCase()
              .contains(query) ||
          authority['email']
              .toString()
              .toLowerCase()
              .contains(query) ||
          authority['department']
              .toString()
              .toLowerCase()
              .contains(query) ||
          authority['employeeId']
              .toString()
              .toLowerCase()
              .contains(query);
    }).toList();
  }

  int get _activeCount =>
      _authorities.where((a) => a['status'] == 'Active').length;

  int get _inactiveCount =>
      _authorities.where((a) => a['status'] == 'Inactive').length;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07111F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF07111F),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Manage Authorities',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF00C2FF),
        foregroundColor: Colors.black,
        onPressed: _showAddAuthorityDialog,
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text(
          'Add Authority',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildSummaryCards(),
            _buildSearchBar(),
            Expanded(
              child: _filteredAuthorities.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        16,
                        8,
                        16,
                        100,
                      ),
                      itemCount: _filteredAuthorities.length,
                      itemBuilder: (context, index) {
                        return _buildAuthorityCard(
                          _filteredAuthorities[index],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      child: Row(
        children: [
          Expanded(
            child: _summaryCard(
              'Total',
              _authorities.length.toString(),
              Icons.groups_rounded,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _summaryCard(
              'Active',
              _activeCount.toString(),
              Icons.check_circle_rounded,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _summaryCard(
              'Inactive',
              _inactiveCount.toString(),
              Icons.pause_circle_rounded,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B2A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF1B344A),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xFF00C2FF),
            size: 22,
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search authorities...',
          hintStyle: const TextStyle(
            color: Colors.white38,
          ),
          prefixIcon: const Icon(
            Icons.search,
            color: Color(0xFF00C2FF),
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(
                    Icons.clear,
                    color: Colors.white54,
                  ),
                  onPressed: () {
                    _searchController.clear();
                  },
                )
              : null,
          filled: true,
          fillColor: const Color(0xFF0D1B2A),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFF1B344A),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFF1B344A),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFF00C2FF),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuthorityCard(
    Map<String, dynamic> authority,
  ) {
    final bool isActive = authority['status'] == 'Active';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B2A),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF1B344A),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF00C2FF)
                      .withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.admin_panel_settings_rounded,
                  color: Color(0xFF00C2FF),
                  size: 26,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      authority['name'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      authority['employeeId'],
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              _statusBadge(
                authority['status'],
              ),
            ],
          ),

          const SizedBox(height: 16),

          _infoRow(
            Icons.email_outlined,
            authority['email'],
          ),

          const SizedBox(height: 8),

          _infoRow(
            Icons.phone_outlined,
            authority['phone'],
          ),

          const SizedBox(height: 8),

          _infoRow(
            Icons.business_outlined,
            authority['department'],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    _showAuthorityDetails(
                      authority,
                    );
                  },
                  icon: const Icon(
                    Icons.visibility_outlined,
                    size: 18,
                  ),
                  label: const Text('View'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor:
                        const Color(0xFF00C2FF),
                    side: const BorderSide(
                      color: Color(0xFF00C2FF),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    _toggleAuthorityStatus(
                      authority,
                    );
                  },
                  icon: Icon(
                    isActive
                        ? Icons.pause_circle_outline
                        : Icons.play_circle_outline,
                    size: 18,
                  ),
                  label: Text(
                    isActive ? 'Deactivate' : 'Activate',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: isActive
                        ? Colors.orangeAccent
                        : Colors.greenAccent,
                    side: BorderSide(
                      color: isActive
                          ? Colors.orangeAccent
                          : Colors.greenAccent,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  _deleteAuthority(
                    authority,
                  );
                },
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.redAccent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoRow(
    IconData icon,
    String text,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.white38,
          size: 18,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(String status) {
    final bool active = status == 'Active';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: active
            ? Colors.green.withOpacity(0.12)
            : Colors.red.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: active
              ? Colors.greenAccent
              : Colors.redAccent,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            color: Colors.white24,
            size: 60,
          ),
          SizedBox(height: 12),
          Text(
            'No authorities found',
            style: TextStyle(
              color: Colors.white60,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  void _showAuthorityDetails(
    Map<String, dynamic> authority,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0D1B2A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Text(
                'Authority Details',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              _detailItem(
                'Name',
                authority['name'],
              ),
              _detailItem(
                'Authority ID',
                authority['employeeId'],
              ),
              _detailItem(
                'Email',
                authority['email'],
              ),
              _detailItem(
                'Phone',
                authority['phone'],
              ),
              _detailItem(
                'Department',
                authority['department'],
              ),
              _detailItem(
                'Status',
                authority['status'],
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Widget _detailItem(
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 105,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white38,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleAuthorityStatus(
    Map<String, dynamic> authority,
  ) {
    setState(() {
      authority['status'] =
          authority['status'] == 'Active'
              ? 'Inactive'
              : 'Active';
    });

    _showMessage(
      '${authority['name']} is now ${authority['status']}',
    );
  }

  void _deleteAuthority(
    Map<String, dynamic> authority,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0D1B2A),
          title: const Text(
            'Delete Authority?',
            style: TextStyle(color: Colors.white),
          ),
          content: Text(
            'Are you sure you want to delete ${authority['name']}?',
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _authorities.remove(authority);
                });

                Navigator.pop(context);

                _showMessage(
                  'Authority deleted successfully',
                );
              },
              child: const Text(
                'Delete',
                style: TextStyle(
                  color: Colors.redAccent,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showAddAuthorityDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();

    String selectedDepartment =
        'Public Works Department (PWD)';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor:
                  const Color(0xFF0D1B2A),
              title: const Text(
                'Add Authority',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _dialogField(
                      nameController,
                      'Full Name',
                      Icons.person_outline,
                    ),
                    const SizedBox(height: 12),
                    _dialogField(
                      emailController,
                      'Email',
                      Icons.email_outlined,
                    ),
                    const SizedBox(height: 12),
                    _dialogField(
                      phoneController,
                      'Phone',
                      Icons.phone_outlined,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: selectedDepartment,
                      dropdownColor:
                          const Color(0xFF16283A),
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        labelText: 'Department',
                        labelStyle: const TextStyle(
                          color: Colors.white54,
                        ),
                        prefixIcon: const Icon(
                          Icons.business_outlined,
                          color: Color(0xFF00C2FF),
                        ),
                        enabledBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(
                            color: Color(0xFF1B344A),
                          ),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value:
                              'Public Works Department (PWD)',
                          child: Text(
                            'Public Works Department (PWD)',
                          ),
                        ),
                        DropdownMenuItem(
                          value:
                              'Municipal Waste Department',
                          child: Text(
                            'Municipal Waste Department',
                          ),
                        ),
                        DropdownMenuItem(
                          value:
                              'Electrical / Streetlight Department',
                          child: Text(
                            'Electrical / Streetlight Department',
                          ),
                        ),
                        DropdownMenuItem(
                          value:
                              'Traffic / Signal Authority',
                          child: Text(
                            'Traffic / Signal Authority',
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedDepartment = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (nameController.text
                            .trim()
                            .isEmpty ||
                        emailController.text
                            .trim()
                            .isEmpty) {
                      _showMessage(
                        'Please enter name and email',
                      );
                      return;
                    }

                    setState(() {
                      _authorities.add({
                        'name':
                            nameController.text.trim(),
                        'email':
                            emailController.text.trim(),
                        'phone':
                            phoneController.text.trim(),
                        'department':
                            selectedDepartment,
                        'employeeId':
                            'AUTH${(_authorities.length + 1).toString().padLeft(3, '0')}',
                        'status': 'Active',
                      });
                    });

                    Navigator.pop(context);

                    _showMessage(
                      'Authority added successfully',
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF00C2FF),
                    foregroundColor: Colors.black,
                  ),
                  child: const Text('Add'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _dialogField(
    TextEditingController controller,
    String label,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      style: const TextStyle(
        color: Colors.white,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Colors.white54,
        ),
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF00C2FF),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF1B344A),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF00C2FF),
          ),
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF102A43),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}