import 'package:flutter/material.dart';

class ManageCategoriesScreen extends StatefulWidget {
  const ManageCategoriesScreen({super.key});

  @override
  State<ManageCategoriesScreen> createState() =>
      _ManageCategoriesScreenState();
}

class _ManageCategoriesScreenState
    extends State<ManageCategoriesScreen> {
  final Color background = const Color(0xFF071225);
  final Color cardColor = const Color(0xFF0D1A31);
  final Color blue = const Color(0xFF00B8FF);
  final Color cyan = const Color(0xFF19D3AE);

  final TextEditingController _searchController =
      TextEditingController();

  final List<String> departments = [
    'Public Works Department (PWD)',
    'Municipal Waste Department',
    'Electrical / Streetlight Department',
    'Traffic / Signal Authority',
  ];

  List<Map<String, dynamic>> categories = [
    {
      'name': 'Pothole',
      'description':
          'Road potholes and damaged road surfaces',
      'department':
          'Public Works Department (PWD)',
      'code': 'CAT001',
      'status': true,
      'icon': Icons.construction_rounded,
      'color': Colors.orange,
    },
    {
      'name': 'Garbage',
      'description':
          'Overflowing garbage and waste-related issues',
      'department':
          'Municipal Waste Department',
      'code': 'CAT002',
      'status': true,
      'icon': Icons.delete_outline_rounded,
      'color': Colors.green,
    },
    {
      'name': 'Streetlight',
      'description':
          'Broken or non-functional streetlights',
      'department':
          'Electrical / Streetlight Department',
      'code': 'CAT003',
      'status': true,
      'icon': Icons.lightbulb_outline_rounded,
      'color': Colors.amber,
    },
    {
      'name': 'Faulty Traffic Signal',
      'description':
          'Traffic signal malfunction and signal-related issues',
      'department':
          'Traffic / Signal Authority',
      'code': 'CAT004',
      'status': true,
      'icon': Icons.traffic_rounded,
      'color': Colors.redAccent,
    },
  ];

  List<Map<String, dynamic>> get filteredCategories {
    final query = _searchController.text
        .trim()
        .toLowerCase();

    if (query.isEmpty) {
      return categories;
    }

    return categories.where((category) {
      return category['name']
              .toString()
              .toLowerCase()
              .contains(query) ||
          category['description']
              .toString()
              .toLowerCase()
              .contains(query) ||
          category['department']
              .toString()
              .toLowerCase()
              .contains(query) ||
          category['code']
              .toString()
              .toLowerCase()
              .contains(query);
    }).toList();
  }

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
        title: const Text(
          'Manage Categories',
          style: TextStyle(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddCategoryDialog,
        backgroundColor: blue,
        foregroundColor: Colors.white,
        icon: const Icon(
          Icons.add_rounded,
        ),
        label: const Text(
          'Add Category',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            20,
            10,
            20,
            100,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Text(
                'Issue Categories',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 7),

              const Text(
                'Manage issue types and assign them to departments.',
                style: TextStyle(
                  color: Color(0xFF8997B3),
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 24),

              _buildSummaryCards(),

              const SizedBox(height: 24),

              _buildSearchBar(),

              const SizedBox(height: 20),

              if (filteredCategories.isEmpty)
                _buildEmptyState()
              else
                ...filteredCategories.map(
                  (category) =>
                      _buildCategoryCard(category),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // SUMMARY CARDS
  // ============================================================

  Widget _buildSummaryCards() {
    final activeCount = categories
        .where((category) => category['status'] == true)
        .length;

    final inactiveCount = categories
        .where((category) => category['status'] == false)
        .length;

    return Row(
      children: [
        Expanded(
          child: _summaryCard(
            '${categories.length}',
            'Total',
            Icons.category_outlined,
            blue,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _summaryCard(
            '$activeCount',
            'Active',
            Icons.check_circle_outline_rounded,
            cyan,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _summaryCard(
            '$inactiveCount',
            'Inactive',
            Icons.pause_circle_outline_rounded,
            Colors.orange,
          ),
        ),
      ],
    );
  }

  Widget _summaryCard(
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 15,
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(17),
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

          const SizedBox(height: 8),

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
            label,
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
        ),
        decoration: InputDecoration(
          hintText:
              'Search categories, departments or code...',
          hintStyle: const TextStyle(
            color: Color(0xFF60708C),
            fontSize: 12,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFF60708C),
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                  },
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Color(0xFF60708C),
                    size: 19,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(
            vertical: 15,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // CATEGORY CARD
  // ============================================================

  Widget _buildCategoryCard(
    Map<String, dynamic> category,
  ) {
    final bool isActive =
        category['status'] == true;

    final Color categoryColor =
        category['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 49,
                width: 49,
                decoration: BoxDecoration(
                  color:
                      categoryColor.withOpacity(0.10),
                  borderRadius:
                      BorderRadius.circular(14),
                ),
                child: Icon(
                  category['icon'] as IconData,
                  color: categoryColor,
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
                      category['name'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      category['code'],
                      style: TextStyle(
                        color: categoryColor,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: isActive
                      ? cyan.withOpacity(0.10)
                      : Colors.orange.withOpacity(0.10),
                  borderRadius:
                      BorderRadius.circular(8),
                ),
                child: Text(
                  isActive
                      ? 'ACTIVE'
                      : 'INACTIVE',
                  style: TextStyle(
                    color: isActive
                        ? cyan
                        : Colors.orange,
                    fontSize: 8.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Text(
            category['description'],
            style: const TextStyle(
              color: Color(0xFF8997B3),
              fontSize: 11.5,
              height: 1.4,
            ),
          ),

          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF09162A),
              borderRadius:
                  BorderRadius.circular(13),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.account_balance_outlined,
                  color: Color(0xFF71809D),
                  size: 18,
                ),

                const SizedBox(width: 9),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Assigned Department',
                        style: TextStyle(
                          color: Color(0xFF60708C),
                          fontSize: 9,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        category['department'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 13),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    _showCategoryDetails(
                      category,
                    );
                  },
                  icon: const Icon(
                    Icons.visibility_outlined,
                    size: 16,
                  ),
                  label: const Text(
                    'View',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: blue,
                    side: const BorderSide(
                      color: Color(0xFF21415F),
                    ),
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 11,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    _showEditCategoryDialog(
                      category,
                    );
                  },
                  icon: const Icon(
                    Icons.edit_outlined,
                    size: 16,
                  ),
                  label: const Text(
                    'Edit',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: cyan,
                    side: const BorderSide(
                      color: Color(0xFF21415F),
                    ),
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 11,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Container(
                decoration: BoxDecoration(
                  color: isActive
                      ? Colors.orange.withOpacity(0.08)
                      : cyan.withOpacity(0.08),
                  borderRadius:
                      BorderRadius.circular(10),
                ),
                child: IconButton(
                  tooltip: isActive
                      ? 'Deactivate'
                      : 'Activate',
                  onPressed: () {
                    _toggleCategory(category);
                  },
                  icon: Icon(
                    isActive
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: isActive
                        ? Colors.orange
                        : cyan,
                    size: 19,
                  ),
                ),
              ),

              const SizedBox(width: 5),

              Container(
                decoration: BoxDecoration(
                  color:
                      Colors.redAccent.withOpacity(0.08),
                  borderRadius:
                      BorderRadius.circular(10),
                ),
                child: IconButton(
                  tooltip: 'Delete',
                  onPressed: () {
                    _confirmDelete(category);
                  },
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: Colors.redAccent,
                    size: 19,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // EMPTY STATE
  // ============================================================

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 55,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF192D4B),
        ),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.category_outlined,
            color: Color(0xFF52617B),
            size: 50,
          ),
          SizedBox(height: 15),
          Text(
            'No categories found',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Try a different search term.',
            style: TextStyle(
              color: Color(0xFF71809D),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // VIEW DETAILS
  // ============================================================

  void _showCategoryDetails(
    Map<String, dynamic> category,
  ) {
    final bool isActive =
        category['status'] == true;

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0D1A31),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(26),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            20,
            25,
            20,
            30,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFF34445E),
                    borderRadius:
                        BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                children: [
                  Container(
                    height: 55,
                    width: 55,
                    decoration: BoxDecoration(
                      color: (category['color']
                              as Color)
                          .withOpacity(0.10),
                      borderRadius:
                          BorderRadius.circular(16),
                    ),
                    child: Icon(
                      category['icon'] as IconData,
                      color:
                          category['color'] as Color,
                      size: 27,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          category['name'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          category['code'],
                          style: TextStyle(
                            color:
                                category['color']
                                    as Color,
                            fontSize: 11,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              _detailRow(
                'Description',
                category['description'],
              ),

              _detailRow(
                'Department',
                category['department'],
              ),

              _detailRow(
                'Status',
                isActive
                    ? 'Active'
                    : 'Inactive',
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Close',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 15,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF60708C),
              fontSize: 10,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ADD CATEGORY
  // ============================================================

  void _showAddCategoryDialog() {
    final nameController =
        TextEditingController();

    final descriptionController =
        TextEditingController();

    String selectedDepartment =
        departments.first;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (
            context,
            setDialogState,
          ) {
            return AlertDialog(
              backgroundColor:
                  const Color(0xFF0D1A31),
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(22),
              ),
              title: const Text(
                'Add Category',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,
                  children: [
                    _dialogTextField(
                      nameController,
                      'Category Name',
                      Icons.category_outlined,
                    ),

                    const SizedBox(height: 12),

                    _dialogTextField(
                      descriptionController,
                      'Description',
                      Icons.description_outlined,
                    ),

                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      value: selectedDepartment,
                      dropdownColor:
                          const Color(0xFF13233D),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                      decoration:
                          _dropdownDecoration(
                        'Department',
                        Icons.account_balance_outlined,
                      ),
                      items: departments
                          .map(
                            (department) =>
                                DropdownMenuItem(
                              value: department,
                              child: Text(
                                department,
                                overflow:
                                    TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedDepartment =
                                value;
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
                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: Color(0xFF8997B3),
                    ),
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    if (nameController.text
                        .trim()
                        .isEmpty) {
                      _showMessage(
                        'Enter a category name',
                      );
                      return;
                    }

                    setState(() {
                      categories.add({
                        'name': nameController.text
                            .trim(),
                        'description':
                            descriptionController
                                .text
                                .trim()
                                .isEmpty
                            ? 'No description provided'
                            : descriptionController
                                .text
                                .trim(),
                        'department':
                            selectedDepartment,
                        'code':
                            'CAT${(categories.length + 1).toString().padLeft(3, '0')}',
                        'status': true,
                        'icon':
                            Icons.category_outlined,
                        'color': blue,
                      });
                    });

                    Navigator.pop(dialogContext);

                    _showMessage(
                      'Category added successfully',
                    );
                  },
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Add',
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ============================================================
  // EDIT CATEGORY
  // ============================================================

  void _showEditCategoryDialog(
    Map<String, dynamic> category,
  ) {
    final nameController =
        TextEditingController(
      text: category['name'],
    );

    final descriptionController =
        TextEditingController(
      text: category['description'],
    );

    String selectedDepartment =
        category['department'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (
            context,
            setDialogState,
          ) {
            return AlertDialog(
              backgroundColor:
                  const Color(0xFF0D1A31),
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(22),
              ),
              title: const Text(
                'Edit Category',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,
                  children: [
                    _dialogTextField(
                      nameController,
                      'Category Name',
                      Icons.category_outlined,
                    ),

                    const SizedBox(height: 12),

                    _dialogTextField(
                      descriptionController,
                      'Description',
                      Icons.description_outlined,
                    ),

                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      value: selectedDepartment,
                      dropdownColor:
                          const Color(0xFF13233D),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                      decoration:
                          _dropdownDecoration(
                        'Department',
                        Icons.account_balance_outlined,
                      ),
                      items: departments
                          .map(
                            (department) =>
                                DropdownMenuItem(
                              value: department,
                              child: Text(
                                department,
                                overflow:
                                    TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedDepartment =
                                value;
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
                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: Color(0xFF8997B3),
                    ),
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    if (nameController.text
                        .trim()
                        .isEmpty) {
                      _showMessage(
                        'Enter a category name',
                      );
                      return;
                    }

                    setState(() {
                      category['name'] =
                          nameController.text.trim();

                      category['description'] =
                          descriptionController.text
                                  .trim()
                                  .isEmpty
                              ? 'No description provided'
                              : descriptionController
                                  .text
                                  .trim();

                      category['department'] =
                          selectedDepartment;
                    });

                    Navigator.pop(dialogContext);

                    _showMessage(
                      'Category updated successfully',
                    );
                  },
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor: cyan,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Save Changes',
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ============================================================
  // TOGGLE STATUS
  // ============================================================

  void _toggleCategory(
    Map<String, dynamic> category,
  ) {
    setState(() {
      category['status'] =
          !(category['status'] == true);
    });

    final isActive =
        category['status'] == true;

    _showMessage(
      '${category['name']} is now ${isActive ? 'active' : 'inactive'}',
    );
  }

  // ============================================================
  // DELETE
  // ============================================================

  void _confirmDelete(
    Map<String, dynamic> category,
  ) {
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
            'Delete Category',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to delete "${category['name']}"?',
            style: const TextStyle(
              color: Color(0xFF8997B3),
              fontSize: 13,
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

            ElevatedButton(
              onPressed: () {
                setState(() {
                  categories.remove(category);
                });

                Navigator.pop(dialogContext);

                _showMessage(
                  'Category deleted successfully',
                );
              },
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Delete',
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // DIALOG TEXT FIELD
  // ============================================================

  Widget _dialogTextField(
    TextEditingController controller,
    String label,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 12,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Color(0xFF71809D),
          fontSize: 11,
        ),
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF60708C),
          size: 18,
        ),
        filled: true,
        fillColor: const Color(0xFF09162A),
        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF203451),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF00B8FF),
          ),
        ),
      ),
    );
  }

  InputDecoration _dropdownDecoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(
        color: Color(0xFF71809D),
        fontSize: 11,
      ),
      prefixIcon: Icon(
        icon,
        color: const Color(0xFF60708C),
        size: 18,
      ),
      filled: true,
      fillColor: const Color(0xFF09162A),
      enabledBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFF203451),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFF00B8FF),
        ),
      ),
    );
  }

  // ============================================================
  // SNACKBAR
  // ============================================================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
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