import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String _selectedDrawerItem = 'Hộp thư';

  final List<Widget> _pages = const [
    UserFormPage(),
    TravelTabPage(),
    CameraPlaceholderPage(),
  ];

  void _onDrawerItemTap(String title) {
    Navigator.pop(context);
    setState(() {
      _selectedDrawerItem = title;
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Bạn đã chọn: $title'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Widget _buildDrawerTile({
    required IconData icon,
    required String title,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      selected: _selectedDrawerItem == title,
      selectedColor: Colors.blue,
      onTap: () => _onDrawerItemTap(title),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lê Thị Cẩm Giang'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: _selectedIndex == 1 ? 0 : 2,
        scrolledUnderElevation: _selectedIndex == 1 ? 0 : 2,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              accountName: Text(
                'Lê Thị Cẩm Giang',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              accountEmail: Text('002216301@student.dthu.edu.vn'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  'G',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
            _buildDrawerTile(
              icon: Icons.all_inbox,
              title: 'Hộp thư',
            ),
            _buildDrawerTile(
              icon: Icons.inbox,
              title: 'Chính',
            ),
            _buildDrawerTile(
              icon: Icons.people,
              title: 'Mạng xã hội',
            ),
            _buildDrawerTile(
              icon: Icons.local_offer,
              title: 'Khuyến mãi',
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Trang chủ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Tìm kiếm',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Chụp ảnh',
          ),
        ],
      ),
    );
  }
}

// ============================================================
// BƯỚC 3: FORM THU THẬP THÔNG TIN NGƯỜI DÙNG (Tab Trang chủ)
// ============================================================
class UserFormPage extends StatefulWidget {
  const UserFormPage({super.key});

  @override
  State<UserFormPage> createState() => _UserFormPageState();
}

class _UserFormPageState extends State<UserFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  String _gender = 'Nữ';
  double _age = 20;

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 20, now.month, now.day),
      firstDate: DateTime(1900),
      lastDate: now,
    );

    if (picked != null) {
      final String day = picked.day.toString().padLeft(2, '0');
      final String month = picked.month.toString().padLeft(2, '0');
      final String year = picked.year.toString();
      setState(() {
        _dobController.text = '$day/$month/$year';
      });
    }
  }

  String? _validateMinLength(String? value) {
    if (value == null || value.trim().length <= 3) {
      return 'Bắt buộc nhập > 3 ký tự';
    }
    return null;
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final String lastName = _lastNameController.text.trim();
    final String firstName = _firstNameController.text.trim();
    final String dob = _dobController.text.trim();
    final String gender = _gender;
    final int age = _age.round();

    _formKey.currentState!.reset();
    _lastNameController.clear();
    _firstNameController.clear();
    _dobController.clear();
    setState(() {
      _gender = 'Nữ';
      _age = 20;
    });

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text('Chúc mừng!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Bạn đã gửi thông tin thành công:'),
            const SizedBox(height: 12),
            Text('Họ và tên: $lastName $firstName'),
            Text('Giới tính: $gender'),
            Text('Độ tuổi: $age'),
            Text('Ngày sinh: $dob'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Thông tin người dùng',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Họ và Tên trên cùng 1 hàng ngang (Row + Expanded)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _lastNameController,
                            decoration: const InputDecoration(
                              labelText: 'Họ',
                              hintText: 'VD: Nguyễn',
                              prefixIcon: Icon(Icons.person_outline),
                              border: OutlineInputBorder(),
                            ),
                            validator: _validateMinLength,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _firstNameController,
                            decoration: const InputDecoration(
                              labelText: 'Tên',
                              hintText: 'VD: Cẩm Giang',
                              prefixIcon: Icon(Icons.badge_outlined),
                              border: OutlineInputBorder(),
                            ),
                            validator: _validateMinLength,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Giới tính (RadioButton)
                    const Text(
                      'Giới tính',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: RadioListTile<String>(
                              title: const Text('Nam'),
                              value: 'Nam',
                              groupValue: _gender,
                              contentPadding: EdgeInsets.zero,
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _gender = value);
                                }
                              },
                            ),
                          ),
                          Expanded(
                            child: RadioListTile<String>(
                              title: const Text('Nữ'),
                              value: 'Nữ',
                              groupValue: _gender,
                              contentPadding: EdgeInsets.zero,
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _gender = value);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Độ tuổi (Slider từ 0 đến 100)
                    Text(
                      'Độ tuổi: ${_age.round()} tuổi',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Slider(
                      value: _age,
                      min: 0,
                      max: 100,
                      divisions: 100,
                      label: '${_age.round()}',
                      onChanged: (value) {
                        setState(() => _age = value);
                      },
                    ),
                    const SizedBox(height: 8),

                    // Ngày sinh có biểu tượng lịch mở showDatePicker
                    TextFormField(
                      controller: _dobController,
                      readOnly: true,
                      onTap: () => _selectDate(context),
                      decoration: InputDecoration(
                        labelText: 'Ngày sinh',
                        hintText: 'Chọn ngày sinh (dd/mm/yyyy)',
                        prefixIcon: const Icon(Icons.cake_outlined),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.calendar_today),
                          onPressed: () => _selectDate(context),
                        ),
                        border: const OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().length <= 3) {
                          return 'Vui lòng chọn ngày sinh (> 3 ký tự)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Nút xác nhận
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _submitForm,
                        icon: const Icon(Icons.send),
                        label: const Text(
                          'Gửi thông tin',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// BƯỚC 2: TABBAR VÀ TABBARVIEW DU LỊCH (Tab Tìm kiếm)
// ============================================================
class TravelTabPage extends StatelessWidget {
  const TravelTabPage({super.key});

  Widget _buildTabContent({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 130, color: color),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const Material(
            color: Colors.blue,
            child: TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              tabs: [
                Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
                Tab(icon: Icon(Icons.directions_train), text: 'Tàu hỏa'),
                Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildTabContent(
                  icon: Icons.directions_car,
                  color: Colors.blue,
                  title: 'Xe hơi',
                  subtitle: 'Phương tiện di chuyển đường bộ tiện nghi',
                ),
                _buildTabContent(
                  icon: Icons.directions_train,
                  color: Colors.teal,
                  title: 'Tàu hỏa',
                  subtitle: 'Phương tiện di chuyển đường sắt đường dài',
                ),
                _buildTabContent(
                  icon: Icons.directions_bike,
                  color: Colors.orange,
                  title: 'Xe đạp',
                  subtitle: 'Phương tiện thân thiện với môi trường',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TAB CHỤP ẢNH (Camera)
// ============================================================
class CameraPlaceholderPage extends StatelessWidget {
  const CameraPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.camera_alt_outlined,
              size: 110,
              color: Colors.grey.shade500,
            ),
            const SizedBox(height: 16),
            const Text(
              'Chụp ảnh',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Màn hình mô phỏng chức năng Camera.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(
                      content: Text('Chức năng Camera sẵn sàng để mở rộng!'),
                    ),
                  );
              },
              icon: const Icon(Icons.camera),
              label: const Text('Mở Camera'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}