import 'package:flutter/material.dart';
import 'package:vitapulse/main.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  bool _isEditing = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();

  String _selectedGender = 'หญิง';

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  void _loadUserProfile() {
    _nameController.text = userProfile['name'] ?? '';
    _phoneController.text = userProfile['phone'] ?? '';
    _ageController.text = userProfile['age'] ?? '';
    _emailController.text = userProfile['email'] ?? '';
    _selectedGender = userProfile['gender'] ?? 'หญิง';
    _imageUrlController.text = userProfile['imageUrl'] ?? '';
  }

  void _saveChanges() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isEditing = false;
        userProfile['name'] = _nameController.text;
        userProfile['phone'] = _phoneController.text;
        userProfile['age'] = _ageController.text;
        userProfile['email'] = _emailController.text;
        userProfile['gender'] = _selectedGender;
        userProfile['imageUrl'] = _imageUrlController.text;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('บันทึกข้อมูลเรียบร้อยแล้ว')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? 'แก้ไขข้อมูลส่วนตัว' : 'โปรไฟล์',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.blue.shade700,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // ส่วนหัว (Header) ที่ออกแบบใหม่
            _buildProfileHeader(),
            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: _isEditing ? _buildEditMode() : _buildDisplayMode(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 3,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'หน้าหลัก'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'วินิจฉัย'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'ประวัติ'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'โปรไฟล์'),
        ],
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/menu');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/diagnose');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/history');
          } else if (index == 3) {
            // Do nothing
          }
        },
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40.0),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 80, // ปรับขนาดรูปโปรไฟล์ให้ใหญ่ขึ้น
            backgroundColor: Colors.blue.shade200,
            backgroundImage: _imageUrlController.text.isNotEmpty
                ? NetworkImage(_imageUrlController.text)
                : null,
            child: _imageUrlController.text.isEmpty
                ? Icon(Icons.person, size: 90, color: Colors.blue.shade700)
                : null,
          ),
          const SizedBox(height: 16),
          Text(
            _nameController.text.isNotEmpty
                ? _nameController.text
                : 'ชื่อ-นามสกุล',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'อายุ ${_ageController.text} ปี | ${_selectedGender}',
            style: TextStyle(fontSize: 18, color: Colors.blue.shade700),
          ),
        ],
      ),
    );
  }

  Widget _buildDisplayMode() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildInfoCard(
          icon: Icons.phone,
          label: 'เบอร์โทรศัพท์',
          value: _phoneController.text,
        ),
        _buildInfoCard(
          icon: Icons.email,
          label: 'อีเมล',
          value: _emailController.text,
        ),
        _buildInfoCard(icon: Icons.wc, label: 'เพศ', value: _selectedGender),
        _buildInfoCard(
          icon: Icons.cake,
          label: 'อายุ',
          value: '${_ageController.text} ปี',
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => setState(() => _isEditing = true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade700,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'แก้ไขข้อมูลส่วนตัว',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ),
        // ปุ่มออกจากระบบถูกนำออก
      ],
    );
  }

  Widget _buildEditMode() {
    return Form(
      key: _formKey,
      child: Column(
        children: <Widget>[
          _buildCustomTextField(
            'URL รูปโปรไฟล์',
            _imageUrlController,
            hintText: 'https://placehold.co/150x150',
          ),
          const SizedBox(height: 16),
          _buildCustomTextField(
            'ชื่อ-นามสกุล',
            _nameController,
            validator: (value) =>
                value!.isEmpty ? 'กรุณาระบุชื่อ-นามสกุล' : null,
          ),
          const SizedBox(height: 16),
          _buildCustomTextField(
            'เบอร์โทรศัพท์',
            _phoneController,
            keyboardType: TextInputType.phone,
            validator: (value) =>
                value!.isEmpty ? 'กรุณาระบุเบอร์โทรศัพท์' : null,
          ),
          const SizedBox(height: 16),
          _buildGenderSection(),
          const SizedBox(height: 16),
          _buildCustomTextField(
            'อายุ',
            _ageController,
            keyboardType: TextInputType.number,
            validator: (value) => value!.isEmpty ? 'กรุณาระบุอายุ' : null,
          ),
          const SizedBox(height: 16),
          _buildCustomTextField(
            'อีเมล',
            _emailController,
            keyboardType: TextInputType.emailAddress,
            validator: (value) => value!.isEmpty ? 'กรุณาระบุอีเมล' : null,
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saveChanges,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'บันทึกการแก้ไข',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () {
              setState(() {
                _isEditing = false;
                _loadUserProfile();
              });
            },
            child: const Text(
              'ยกเลิก',
              style: TextStyle(fontSize: 16, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomTextField(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    String? hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.black54),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.grey.shade100,
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildGenderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'เพศ',
          style: TextStyle(fontSize: 16, color: Colors.black54),
        ),
        Row(
          children: [
            _buildGenderRadio('ชาย'),
            _buildGenderRadio('หญิง'),
            _buildGenderRadio('อื่นๆ'),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderRadio(String gender) {
    return Expanded(
      child: Row(
        children: [
          Radio<String>(
            value: gender,
            groupValue: _selectedGender,
            onChanged: _isEditing
                ? (String? value) {
                    setState(() {
                      if (value != null) {
                        _selectedGender = value;
                      }
                    });
                  }
                : null,
          ),
          Text(
            gender,
            style: TextStyle(
              color: _isEditing ? Colors.black87 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value.isNotEmpty ? value : '-',
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
