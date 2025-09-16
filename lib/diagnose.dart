import 'package:flutter/material.dart';

import 'package:vitapulse/gemini_api_service.dart';

import 'package:vitapulse/main.dart';

class DiagnosePage extends StatefulWidget {
  const DiagnosePage({super.key});

  @override
  State<DiagnosePage> createState() => _DiagnosePageState();
}

class _DiagnosePageState extends State<DiagnosePage> {
  final GeminiApiService _apiService = GeminiApiService();

  bool _isLoading = false;

  String? _selectedSymptom;

  String? _selectedDuration;

  String? _selectedFrequency;

  bool _isUsingMedicine = false;

  bool _hasAllergies = false;

  final TextEditingController _medicineController = TextEditingController();

  final TextEditingController _allergiesController = TextEditingController();

  final Map<String, bool> _symptomCheckboxes = {
    'ชัก': false,

    'อาเจียนเป็นเลือด': false,

    'ถ่ายเป็นเลือด': false,

    'หายใจไม่ทัน': false,

    'เจ็บแน่นหน้าอก': false,

    'หมดสติ': false,

    'แขนขาอ่อนแรงเฉียบพลัน': false,

    'ปวดหัวรุนแรง': false,

    'วิงเวียนศีรษะ': false,

    'ไข้สูง': false,

    'ผื่นขึ้นตามตัว': false,
  };

  String _diagnosisResult = 'ผลการวินิจฉัยจะแสดงที่นี่...';

  // --- ⭐️ นี่คือฟังก์ชันที่ได้รับการแก้ไขแล้ว ⭐️ ---

  void _performDiagnosis() async {
    setState(() {
      _isLoading = true;

      _diagnosisResult = 'AI กำลังวิเคราะห์ข้อมูลของคุณ...';
    });

    // --- ปรับปรุงการรวบรวมข้อมูลให้เป็นประโยคที่กระชับ ---

    List<String> details = [];

    String mainSymptomSentence = '';

    if (_selectedSymptom != null) {
      mainSymptomSentence = "มีอาการหลักคือ ${_selectedSymptom}";

      if (_selectedDuration != null) {
        mainSymptomSentence += " เป็นมา ${_selectedDuration}";
      }

      if (_selectedFrequency != null) {
        mainSymptomSentence += " (${_selectedFrequency})";
      }

      details.add(mainSymptomSentence);
    }

    final checkedSymptoms = _symptomCheckboxes.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();

    if (checkedSymptoms.isNotEmpty) {
      details.add(
        'อาการรุนแรงอื่นๆ ที่พบร่วมด้วยคือ: ${checkedSymptoms.join(', ')}',
      );
    }

    if (_isUsingMedicine && _medicineController.text.trim().isNotEmpty) {
      details.add('กำลังใช้ยา: ${_medicineController.text.trim()}');
    }

    if (_hasAllergies && _allergiesController.text.trim().isNotEmpty) {
      details.add('มีประวัติแพ้: ${_allergiesController.text.trim()}');
    }

    if (details.isEmpty) {
      setState(() {
        _isLoading = false;

        _diagnosisResult =
            'กรุณาเลือกอาการอย่างน้อยหนึ่งอย่างเพื่อทำการวินิจฉัย';
      });

      return;
    }

    final fullSymptomDetails = details.join('. '); // ใช้ . คั่นแต่ละส่วน

    // --- เรียกใช้ AI ---

    final result = await _apiService.getDiagnosis(fullSymptomDetails);

    // --- บันทึกประวัติ ---

    diagnosisHistory.add({
      'date': DateTime.now().toString().substring(0, 16),

      'diagnosis': result,

      'advice': 'โปรดดูคำแนะนำจากผลการวินิจฉัย',
    });

    setState(() {
      _diagnosisResult = result;

      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'วินิจฉัยโรคเบื้องต้น',

          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: <Widget>[
            _buildSection(
              children: [
                _buildDropdownSection(
                  'เลือกอาการ',

                  ['ไข้', 'ปวดหัว', 'ไอ', 'เจ็บคอ'],

                  (value) => setState(() => _selectedSymptom = value),

                  _selectedSymptom,
                ),

                _buildDivider(),

                _buildDropdownSection(
                  'ระยะเวลาอาการ',

                  ['น้อยกว่า 1 วัน', '1-3 วัน', 'มากกว่า 3 วัน'],

                  (value) => setState(() => _selectedDuration = value),

                  _selectedDuration,
                ),

                _buildDivider(),

                _buildDropdownSection(
                  'อาการเกิดขึ้นบ่อยแค่ไหน?',

                  ['นานๆครั้ง', 'เป็นบางครั้ง', 'เกิดขึ้นบ่อยครั้ง'],

                  (value) => setState(() => _selectedFrequency = value),

                  _selectedFrequency,
                ),

                _buildDivider(),

                _buildRadioWithTextfield(
                  'คุณกำลังใช้ยารักษาอยู่หรือไม่?',

                  _isUsingMedicine,

                  (value) => setState(() => _isUsingMedicine = value),

                  _medicineController,

                  'ระบุชื่อยา',
                ),

                _buildDivider(),

                _buildRadioWithTextfield(
                  'คุณเคยแพ้ยา หรืออาหารบางประเภท หรือไม่?',

                  _hasAllergies,

                  (value) => setState(() => _hasAllergies = value),

                  _allergiesController,

                  'ระบุประเภท',
                ),
              ],
            ),

            const SizedBox(height: 30),

            _buildSection(
              children: [
                _buildSectionTitle('มีอาการอื่นที่น่าเป็นห่วงหรือไม่?'),

                ..._symptomCheckboxes.keys
                    .map(
                      (String key) =>
                          _buildCheckboxList(key, _symptomCheckboxes[key]!),
                    )
                    .toList(),
              ],
            ),

            const SizedBox(height: 30),

            Center(
              child: SizedBox(
                width: 300,

                child: ElevatedButton(
                  onPressed: _isLoading ? null : _performDiagnosis,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,

                    foregroundColor: Colors.white,

                    padding: const EdgeInsets.symmetric(vertical: 20),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),

                    elevation: 5,
                  ),

                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'วินิจฉัย',

                          style: TextStyle(
                            fontSize: 22,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            _buildSection(
              children: [
                _buildSectionTitle('ผลการวินิจฉัย'),

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,

                    borderRadius: BorderRadius.circular(10),

                    border: Border.all(color: Colors.grey.shade300),
                  ),

                  child: SelectableText(
                    _diagnosisResult,

                    style: const TextStyle(color: Colors.black87, fontSize: 18, height: 1.6,),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        currentIndex: 1,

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
            // Do nothing, already on this page
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/history');
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/profile');
          }
        },
      ),
    );
  }

  // Helper Methods สำหรับสร้าง UI

  Widget _buildSection({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(15),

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
        crossAxisAlignment: CrossAxisAlignment.start,

        children: children,
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),

      child: Text(
        title,

        style: TextStyle(
          fontSize: 24,

          fontWeight: FontWeight.bold,

          color: Colors.blue.shade700,
        ),
      ),
    );
  }

  Widget _buildDropdownSection(
    String title,

    List<String> items,

    ValueChanged<String?> onChanged,

    String? value,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          title,

          style: const TextStyle(
            fontSize: 16,

            fontWeight: FontWeight.bold,

            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 8),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),

            borderRadius: BorderRadius.circular(10),
          ),

          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,

              value: value,

              hint: const Text('เลือก...'),

              items: items.map((String item) {
                return DropdownMenuItem<String>(value: item, child: Text(item));
              }).toList(),

              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRadioWithTextfield(
    String title,

    bool value,

    ValueChanged<bool> onChanged,

    TextEditingController controller,

    String hintText,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          title,

          style: const TextStyle(
            fontSize: 16,

            fontWeight: FontWeight.bold,

            color: Colors.black54,
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.start,

          children: [
            Expanded(
              child: Row(
                children: [
                  Radio<bool>(
                    value: true,

                    groupValue: value,

                    onChanged: (bool? newValue) {
                      if (newValue != null) onChanged(newValue);
                    },
                  ),

                  const Text('ใช่'),

                  Radio<bool>(
                    value: false,

                    groupValue: value,

                    onChanged: (bool? newValue) {
                      if (newValue != null) onChanged(newValue);
                    },
                  ),

                  const Text('ไม่ใช่'),
                ],
              ),
            ),
          ],
        ),

        if (value)
          TextField(
            controller: controller,

            decoration: InputDecoration(
              hintText: hintText,

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),

                borderSide: BorderSide(color: Colors.grey.shade400),
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),

                borderSide: BorderSide(color: Colors.grey.shade300),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),

                borderSide: BorderSide(color: Colors.blue.shade700, width: 2),
              ),

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,

                vertical: 12,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCheckboxList(String label, bool isChecked) {
    return Column(
      children: [
        Row(
          children: [
            Checkbox(
              value: isChecked,

              onChanged: (bool? value) {
                if (value != null) {
                  setState(() {
                    _symptomCheckboxes[label] = value;
                  });
                }
              },
            ),

            Expanded(
              child: Text(
                label,

                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 10.0),

      child: Divider(color: Colors.grey, height: 1),
    );
  }
}
