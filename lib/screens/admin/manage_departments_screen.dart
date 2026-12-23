import 'package:flutter/material.dart';

class ManageDepartmentsScreen extends StatefulWidget {
  const ManageDepartmentsScreen({super.key});

  @override
  State<ManageDepartmentsScreen> createState() =>
      _ManageDepartmentsScreenState();
}

class _ManageDepartmentsScreenState
    extends State<ManageDepartmentsScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  final List<Map<String, dynamic>> _departments = [
    {
      'name': 'Public Works Department (PWD)',
      'code': 'PWD',
      'description': 'Handles roads, potholes and public infrastructure.',
      'authorities': 6,
      'status': 'Active',
    },
    {
      'name': 'Municipal Waste Department',
      'code': 'MWD',
      'description': 'Handles garbage collection and waste management.',
      'authorities': 5,
      'status': 'Active',
    },
    {
      'name': 'Electrical / Streetlight Department',
      'code': 'ESD',
      'description': 'Handles streetlights and electrical complaints.',
      'authorities': 4,
      'status': 'Active',
    },
    {
      'name': 'Traffic / Signal Authority',
      'code': 'TSA',
      'description': 'Handles traffic signals and related issues.',
      'authorities': 3,
      'status': 'Active',
    },
  ];

  String _searchText = '';

  final Color navy = const Color(0xFF071525);
  final Color cardColor = const Color(0xFF0D2033);
  final Color cyan = const Color(0xFF00D9FF);
  final Color white = Colors.white;
  final Color muted = const Color(0xFF91A4B7);

  @override
  void initState() {
    super.initState();

    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredDepartments {
    if (_searchText.isEmpty) {
      return _departments;
    }

    return _departments.where((department) {
      final name =
          department['name'].toString().toLowerCase();
      final code =
          department['code'].toString().toLowerCase();

      return name.contains(_searchText) ||
          code.contains(_searchText);
    }).toList();
  }

  int get _activeCount =>
      _departments.where((d) => d['status'] == 'Active').length;

  int get _inactiveCount =>
      _departments.where((d) => d['status'] == 'Inactive').length;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF132B40),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _viewDepartment(Map<String, dynamic> department) {
    showModalBottomSheet(
      context: context,
      backgroundColor: navy,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: cyan.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.business_outlined,
                      color: cyan,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      department['name'],
                      style: TextStyle(
                        color: white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              _detailRow(
                'Department Code',
                department['code'],
              ),

              _detailRow(
                'Description',
                department['description'],
              ),

              _detailRow(
                'Assigned Authorities',
                '${department['authorities']}',
              ),

              _detailRow(
                'Status',
                department['status'],
              ),

              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: muted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _toggleStatus(int index) {
    setState(() {
      _departments[index]['status'] =
          _departments[index]['status'] == 'Active'
              ? 'Inactive'
              : 'Active';
    });

    _showMessage(
      '${_departments[index]['name']} is now ${_departments[index]['status']}',
    );
  }

  void _deleteDepartment(int index) {
    final department = _departments[index];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: Text(
            'Delete Department?',
            style: TextStyle(color: white),
          ),
          content: Text(
            'Are you sure you want to delete ${department['name']}?',
            style: TextStyle(color: muted),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(color: muted),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _departments.removeAt(index);
                });

                Navigator.pop(context);

                _showMessage('Department deleted');
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.redAccent),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showAddDepartmentDialog() {
    final nameController = TextEditingController();
    final codeController = TextEditingController();
    final descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Add Department',
            style: TextStyle(
              color: white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              children: [
                _dialogField(
                  controller: nameController,
                  label: 'Department Name',
                  icon: Icons.business_outlined,
                ),
                const SizedBox(height: 14),
                _dialogField(
                  controller: codeController,
                  label: 'Department Code',
                  icon: Icons.code,
                ),
                const SizedBox(height: 14),
                _dialogField(
                  controller: descriptionController,
                  label: 'Description',
                  icon: Icons.description_outlined,
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(color: muted),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: cyan,
                foregroundColor: navy,
              ),
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    codeController.text.trim().isEmpty) {
                  _showMessage(
                    'Please enter department name and code',
                  );
                  return;
                }

                setState(() {
                  _departments.add({
                    'name': nameController.text.trim(),
                    'code': codeController.text.trim(),
                    'description':
                        descriptionController.text.trim().isEmpty
                            ? 'No description provided.'
                            : descriptionController.text.trim(),
                    'authorities': 0,
                    'status': 'Active',
                  });
                });

                Navigator.pop(context);

                _showMessage('Department added successfully');
              },
              child: const Text(
                'Add Department',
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

  Widget _dialogField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: TextStyle(color: white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: muted),
        prefixIcon: Icon(icon, color: cyan),
        filled: true,
        fillColor: navy,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: cyan,
            width: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _summaryCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: Colors.white.withOpacity(0.06),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: cyan,
              size: 22,
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                color: white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              title,
              style: TextStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _departmentCard(
    Map<String, dynamic> department,
    int index,
  ) {
    final bool active = department['status'] == 'Active';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.06),
        ),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: cyan.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.business_outlined,
                  color: cyan,
                  size: 25,
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      department['name'],
                      style: TextStyle(
                        color: white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      'Code: ${department['code']}',
                      style: TextStyle(
                        color: cyan,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      department['description'],
                      style: TextStyle(
                        color: muted,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_vert,
                  color: muted,
                ),
                color: cardColor,
                onSelected: (value) {
                  if (value == 'view') {
                    _viewDepartment(department);
                  } else if (value == 'status') {
                    _toggleStatus(index);
                  } else if (value == 'delete') {
                    _deleteDepartment(index);
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'view',
                    child: Text(
                      'View Details',
                      style: TextStyle(color: white),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'status',
                    child: Text(
                      active
                          ? 'Deactivate'
                          : 'Activate',
                      style: TextStyle(color: white),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: const Text(
                      'Delete',
                      style: TextStyle(
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: active
                      ? Colors.green.withOpacity(0.12)
                      : Colors.red.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: active
                          ? Colors.greenAccent
                          : Colors.redAccent,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      department['status'],
                      style: TextStyle(
                        color: active
                            ? Colors.greenAccent
                            : Colors.redAccent,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              Icon(
                Icons.people_outline,
                size: 17,
                color: muted,
              ),

              const SizedBox(width: 5),

              Text(
                '${department['authorities']} authorities',
                style: TextStyle(
                  color: muted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,

      appBar: AppBar(
        backgroundColor: navy,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Manage Departments',
          style: TextStyle(
            color: white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDepartmentDialog,
        backgroundColor: cyan,
        foregroundColor: navy,
        icon: const Icon(Icons.add),
        label: const Text(
          'Add Department',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                18,
                8,
                18,
                14,
              ),
              child: Row(
                children: [
                  _summaryCard(
                    'Total',
                    '${_departments.length}',
                    Icons.business_outlined,
                  ),
                  const SizedBox(width: 10),
                  _summaryCard(
                    'Active',
                    '$_activeCount',
                    Icons.check_circle_outline,
                  ),
                  const SizedBox(width: 10),
                  _summaryCard(
                    'Inactive',
                    '$_inactiveCount',
                    Icons.pause_circle_outline,
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
              ),
              child: TextField(
                controller: _searchController,
                style: TextStyle(color: white),
                decoration: InputDecoration(
                  hintText: 'Search departments...',
                  hintStyle: TextStyle(color: muted),
                  prefixIcon: Icon(
                    Icons.search,
                    color: cyan,
                  ),
                  suffixIcon: _searchText.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            Icons.clear,
                            color: muted,
                          ),
                          onPressed: () {
                            _searchController.clear();
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: cardColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: _filteredDepartments.isEmpty
                  ? Center(
                      child: Text(
                        'No departments found',
                        style: TextStyle(
                          color: muted,
                          fontSize: 15,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        18,
                        0,
                        18,
                        100,
                      ),
                      itemCount: _filteredDepartments.length,
                      itemBuilder: (context, index) {
                        final department =
                            _filteredDepartments[index];

                        final originalIndex =
                            _departments.indexOf(department);

                        return _departmentCard(
                          department,
                          originalIndex,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}