import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiApiService {
  // 🔽 ใส่ API Key **ใหม่** ของคุณที่นี่ให้ถูกต้อง
  final String _apiKey = 'AIzaSyAUO1Z-nak8m1XsqQhczI-mGviBKWJh76s';
  final String _url =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash-latest:generateContent';

  Future<String> getDiagnosis(String fullSymptomDetails) async {
    // --- ⭐️ โค้ดสำหรับ Debug ⭐️ ---
    // 1. เราจะสั่งให้พิมพ์ค่า Key ที่แอปเห็นจริงๆ ออกมาดู
    print('--- DEBUG: Checking API Key ---');
    print('The key currently being used is: $_apiKey');
    print('-----------------------------');

    // 2. เราจะคอมเมนต์ (ปิด) การตรวจสอบนี้ไปก่อนชั่วคราว
    /*
    if (_apiKey.startsWith('ใส่-API-KEY') || _apiKey.isEmpty) {
      return 'ข้อผิดพลาด: กรุณาใส่ Gemini API Key ของคุณก่อน';
    }
    */

    // --- Prompt ---
    final String prompt =
        """
      ในฐานะผู้ช่วย AI ด้านสุขภาพ วิเคราะห์อาการต่อไปนี้: "$fullSymptomDetails"
      แล้วตอบกลับตามรูปแบบนี้เท่านั้น:

      👨🏼‍⚕️ *ผลการวินิจฉัยที่เป็นไปได้*: (สรุปภาวะที่เป็นไปได้ 1-2 อย่าง)
      📌 *คำอธิบาย*: (อธิบายเหตุผลสั้นๆ)
      📋 *คำแนะนำ*: - (ข้อแนะนำที่ 1) - (ข้อแนะนำที่ 2)
      ❗️ *ข้อควรระวัง*: (ระบุสัญญาณอันตรายที่ควรรีบไปพบแพทย์)
      🛑 ***คำเตือน: ผลลัพธ์นี้เป็นเพียงการประเมินเบื้องต้นจาก AI ไม่สามารถใช้แทนความเห็นจากแพทย์ได้ ***
    """;

    // ... (ส่วนที่เหลือของโค้ดเหมือนเดิม) ...
    const maxRetries = 3;
    for (int i = 0; i < maxRetries; i++) {
      try {
        final response = await http.post(
          Uri.parse('$_url?key=$_apiKey'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'contents': [
              {
                'parts': [
                  {'text': prompt},
                ],
              },
            ],
            'safetySettings': [
              {
                'category': 'HARM_CATEGORY_DANGEROUS_CONTENT',
                'threshold': 'BLOCK_NONE',
              },
            ],
          }),
        );
        if (response.statusCode == 200) {
          final Map<String, dynamic> responseBody = jsonDecode(response.body);
          return responseBody['candidates'][0]['content']['parts'][0]['text']
              .trim();
        } else if (response.statusCode == 503 && i < maxRetries - 1) {
          await Future.delayed(const Duration(seconds: 2));
        } else {
          return 'เกิดข้อผิดพลาดในการเชื่อมต่อกับ AI\nStatus Code: ${response.statusCode}\nResponse: ${response.body}';
        }
      } catch (e) {
        if (i < maxRetries - 1) {
          await Future.delayed(const Duration(seconds: 3));
        } else {
          return 'เกิดข้อผิดพลาดในการเชื่อมต่อเครือข่าย: $e';
        }
      }
    }
    return 'ไม่สามารถเชื่อมต่อกับ AI ได้หลังจากพยายามหลายครั้ง โปรดลองใหม่อีกครั้งในภายหลัง';
  }
}
