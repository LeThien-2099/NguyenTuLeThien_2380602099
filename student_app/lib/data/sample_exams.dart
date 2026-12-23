import '../models/student_exam.dart';

const String defaultStudentName = 'Minh Anh';

const List<StudentExam> sampleStudentExams = [
  StudentExam(
    id: 'reading-v10',
    code: 'TOEIC-READ-V10',
    subject: ExamSubject.english,
    tagLine: 'Tiếng Anh • ETS TOEIC Reading v10',
    title: 'ETS Reading Test — Reading v10 (Part 5, 6, 7)',
    headerTitle: 'ETS Reading Test — Reading v10',
    durationMinutes: 75,
    displayQuestionCount: 100,
    defaultStatusText: 'Đề mới tải lên',
    questions: [
      StudentQuestion(
        number: 101,
        text:
            'Please contact the product distributor, not the retail store, if ------- need replacement parts.',
        options: [
          StudentExamOption(id: 'A', text: 'your'),
          StudentExamOption(id: 'B', text: 'you'),
          StudentExamOption(id: 'C', text: 'yourself'),
          StudentExamOption(id: 'D', text: 'yours'),
        ],
        correctOptionId: 'B',
      ),
      StudentQuestion(
        number: 102,
        text:
            "AGU Group's insurance rates have remained steady ------- the last three years.",
        options: [
          StudentExamOption(id: 'A', text: 'at'),
          StudentExamOption(id: 'B', text: 'by'),
          StudentExamOption(id: 'C', text: 'likewise'),
          StudentExamOption(id: 'D', text: 'for'),
        ],
        correctOptionId: 'D',
      ),
      StudentQuestion(
        number: 103,
        text:
            "Sage Bistro's menu features a ------- variety of seafood items than Almaner Pavilion's.",
        options: [
          StudentExamOption(id: 'A', text: 'wide'),
          StudentExamOption(id: 'B', text: 'widest'),
          StudentExamOption(id: 'C', text: 'wider'),
          StudentExamOption(id: 'D', text: 'widely'),
        ],
        correctOptionId: 'C',
      ),
      StudentQuestion(
        number: 104,
        text:
            'Frequent training enables our technicians to resolve most computer problems -------.',
        options: [
          StudentExamOption(id: 'A', text: 'swiftly'),
          StudentExamOption(id: 'B', text: 'avoidably'),
          StudentExamOption(id: 'C', text: 'doubtfully'),
          StudentExamOption(id: 'D', text: 'rigidly'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 105,
        text:
            'Most of the manufacturing sector has reported higher profits as a result of the trade -------.',
        options: [
          StudentExamOption(id: 'A', text: 'agreement'),
          StudentExamOption(id: 'B', text: 'agreeing'),
          StudentExamOption(id: 'C', text: 'agreeably'),
          StudentExamOption(id: 'D', text: 'agrees'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 106,
        text:
            'The cooking instructions call for reducing the heat and letting the sauce simmer ------- it thickens.',
        options: [
          StudentExamOption(id: 'A', text: 'whereas'),
          StudentExamOption(id: 'B', text: 'once'),
          StudentExamOption(id: 'C', text: 'instead'),
          StudentExamOption(id: 'D', text: 'until'),
        ],
        correctOptionId: 'D',
      ),
      StudentQuestion(
        number: 107,
        text:
            'The Cullingford Bridge took a ------- short amount of time to be repaired.',
        options: [
          StudentExamOption(id: 'A', text: 'surprise'),
          StudentExamOption(id: 'B', text: 'surprisingly'),
          StudentExamOption(id: 'C', text: 'surprising'),
          StudentExamOption(id: 'D', text: 'surprised'),
        ],
        correctOptionId: 'B',
      ),
      StudentQuestion(
        number: 108,
        text:
            "The company's summer picnic is held ------- outside town, in Warren County Lakeside Park.",
        options: [
          StudentExamOption(id: 'A', text: 'apart'),
          StudentExamOption(id: 'B', text: 'always'),
          StudentExamOption(id: 'C', text: 'much'),
          StudentExamOption(id: 'D', text: 'far'),
        ],
        correctOptionId: 'B',
      ),
      StudentQuestion(
        number: 109,
        text:
            'Ms. Navarro wants to fill the administrative assistant ------- as soon as possible.',
        options: [
          StudentExamOption(id: 'A', text: 'worker'),
          StudentExamOption(id: 'B', text: 'employment'),
          StudentExamOption(id: 'C', text: 'position'),
          StudentExamOption(id: 'D', text: 'experience'),
        ],
        correctOptionId: 'C',
      ),
      StudentQuestion(
        number: 110,
        text:
            'The item that Ms. Bak ordered from our catalog is ------- until 16 October.',
        options: [
          StudentExamOption(id: 'A', text: 'unavailable'),
          StudentExamOption(id: 'B', text: 'occupied'),
          StudentExamOption(id: 'C', text: 'uneventful'),
          StudentExamOption(id: 'D', text: 'delivered'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 131,
        passageLabel: 'Part 6 • Questions 131–134 (Server Maintenance Memo)',
        passage:
            'To: All Employees | Subject: Server Maintenance Reminder (March 11). Please be advised it is time for the IT department to [131] mandatory server maintenance and updates. [132] There will be no Internet service in the building from 7:00 P.M. Wednesday, March 12, until 9:00 A.M. Thursday, March 13. [133] this regularly scheduled maintenance, you will not have access to your e-mail, calendar, or contacts. We [134] any inconvenience this may cause.',
        text: 'Chọn từ thích hợp điền vào chỗ trống [131]:',
        options: [
          StudentExamOption(id: 'A', text: 'suggest'),
          StudentExamOption(id: 'B', text: 'perform'),
          StudentExamOption(id: 'C', text: 'cancel'),
          StudentExamOption(id: 'D', text: 'revise'),
        ],
        correctOptionId: 'B',
      ),
      StudentQuestion(
        number: 132,
        passageLabel: 'Part 6 • Questions 131–134 (Server Maintenance Memo)',
        passage:
            'To: All Employees | Subject: Server Maintenance Reminder (March 11). Please be advised it is time for the IT department to [131] mandatory server maintenance and updates. [132] There will be no Internet service in the building from 7:00 P.M. Wednesday, March 12, until 9:00 A.M. Thursday, March 13.',
        text: 'Chọn câu thích hợp điền vào chỗ trống [132]:',
        options: [
          StudentExamOption(
            id: 'A',
            text: 'The updates will be e-mailed to all employees.',
          ),
          StudentExamOption(
            id: 'B',
            text: 'Please reply if you would like to participate.',
          ),
          StudentExamOption(
            id: 'C',
            text: 'The process will begin tomorrow evening.',
          ),
          StudentExamOption(
            id: 'D',
            text: 'A memo will be distributed indicating the start time.',
          ),
        ],
        correctOptionId: 'C',
      ),
      StudentQuestion(
        number: 133,
        passageLabel: 'Part 6 • Questions 131–134 (Server Maintenance Memo)',
        passage:
            '[133] this regularly scheduled maintenance, you will not have access to your e-mail, calendar, or contacts. Employees should plan accordingly. We [134] any inconvenience this may cause.',
        text: 'Chọn từ thích hợp điền vào chỗ trống [133]:',
        options: [
          StudentExamOption(id: 'A', text: 'During'),
          StudentExamOption(id: 'B', text: 'Now'),
          StudentExamOption(id: 'C', text: 'When'),
          StudentExamOption(id: 'D', text: 'Finally'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 134,
        passageLabel: 'Part 6 • Questions 131–134 (Server Maintenance Memo)',
        passage:
            'Employees should plan accordingly. We [134] any inconvenience this may cause.',
        text: 'Chọn từ thích hợp điền vào chỗ trống [134]:',
        options: [
          StudentExamOption(id: 'A', text: 'regret'),
          StudentExamOption(id: 'B', text: 'regretting'),
          StudentExamOption(id: 'C', text: 'regrettable'),
          StudentExamOption(id: 'D', text: 'regrettably'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 147,
        passageLabel: "Part 7 • Questions 147–148 (Siobhan's Receipt)",
        passage:
            "Siobhan's — Toronto, Ontario (Dine-in). 1 Medium Coffee \$2.25, 1 Large Coffee \$2.75, 2 Croissants \$4.00. Total \$10.17. Tell us how we did today and get a free medium coffee! Just fill out our online survey at www.siobhans.ca/survey to receive a code for a free medium coffee when you buy any regular-priced pastry.",
        text: 'What type of business most likely provided the receipt?',
        options: [
          StudentExamOption(id: 'A', text: 'A caterer'),
          StudentExamOption(id: 'B', text: 'A vegetable market'),
          StudentExamOption(id: 'C', text: 'A café'),
          StudentExamOption(id: 'D', text: 'An online retailer'),
        ],
        correctOptionId: 'C',
      ),
      StudentQuestion(
        number: 148,
        passageLabel: "Part 7 • Questions 147–148 (Siobhan's Receipt)",
        passage:
            "Siobhan's — Toronto, Ontario (Dine-in). 1 Medium Coffee \$2.25, 1 Large Coffee \$2.75, 2 Croissants \$4.00. Total \$10.17. Tell us how we did today and get a free medium coffee! Just fill out our online survey at www.siobhans.ca/survey to receive a code for a free medium coffee when you buy any regular-priced pastry.",
        text: 'How much money can survey participants save?',
        options: [
          StudentExamOption(id: 'A', text: '\$2.25'),
          StudentExamOption(id: 'B', text: '\$2.75'),
          StudentExamOption(id: 'C', text: '\$4.00'),
          StudentExamOption(id: 'D', text: '\$9.00'),
        ],
        correctOptionId: 'A',
      ),
    ],
  ),
  StudentExam(
    id: 'toan-01',
    code: 'MATH-2026-01',
    subject: ExamSubject.math,
    tagLine: 'Toán học • Đề chuẩn 2026',
    title: 'Đề thi thử THPT Quốc gia môn Toán — Số 01',
    headerTitle: 'Đề thi thử Toán — Số 01',
    durationMinutes: 75,
    displayQuestionCount: 50,
    defaultStatusText: 'Chưa làm bài',
    questions: [
      StudentQuestion(
        number: 1,
        text:
            'Cho hàm số y = x³ - 3x + 2. Giá trị cực đại của hàm số đã cho bằng bao nhiêu?',
        options: [
          StudentExamOption(id: 'A', text: 'y = 4'),
          StudentExamOption(id: 'B', text: 'y = 0'),
          StudentExamOption(id: 'C', text: 'y = -1'),
          StudentExamOption(id: 'D', text: 'y = 2'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 2,
        text: 'Nghiệm của phương trình log₂(x - 1) = 3 là giá trị nào sau đây?',
        options: [
          StudentExamOption(id: 'A', text: 'x = 7'),
          StudentExamOption(id: 'B', text: 'x = 9'),
          StudentExamOption(id: 'C', text: 'x = 10'),
          StudentExamOption(id: 'D', text: 'x = 8'),
        ],
        correctOptionId: 'B',
      ),
      StudentQuestion(
        number: 3,
        text:
            'Trong không gian Oxyz, vectơ nào dưới đây là một vectơ pháp tuyến của mặt phẳng (P): 2x - y + 3z - 5 = 0?',
        options: [
          StudentExamOption(id: 'A', text: 'n = (2; 1; 3)'),
          StudentExamOption(id: 'B', text: 'n = (2; -1; -5)'),
          StudentExamOption(id: 'C', text: 'n = (2; -1; 3)'),
          StudentExamOption(id: 'D', text: 'n = (-2; -1; 3)'),
        ],
        correctOptionId: 'C',
      ),
      StudentQuestion(
        number: 4,
        text:
            'Nguyên hàm của hàm số f(x) = eˣ + 2x là hàm số nào dưới đây?',
        options: [
          StudentExamOption(id: 'A', text: 'eˣ + x² + C'),
          StudentExamOption(id: 'B', text: 'eˣ + 2x² + C'),
          StudentExamOption(id: 'C', text: 'eˣ + 2 + C'),
          StudentExamOption(id: 'D', text: 'x·eˣ + x² + C'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 5,
        text:
            'Thể tích khối chóp có diện tích đáy B = 12 và chiều cao h = 5 bằng bao nhiêu?',
        options: [
          StudentExamOption(id: 'A', text: '60'),
          StudentExamOption(id: 'B', text: '20'),
          StudentExamOption(id: 'C', text: '30'),
          StudentExamOption(id: 'D', text: '15'),
        ],
        correctOptionId: 'B',
      ),
    ],
  ),
  StudentExam(
    id: 'ly-102',
    code: 'PHY-102',
    subject: ExamSubject.physics,
    tagLine: 'Vật lý • Tổng hợp',
    title: 'Đề kiểm tra tổng hợp Vật lý — Mã đề 102',
    headerTitle: 'Kiểm tra Vật lý — Mã 102',
    durationMinutes: 75,
    displayQuestionCount: 40,
    defaultStatusText: 'Đã làm: 7.50 điểm',
    questions: [
      StudentQuestion(
        number: 1,
        text:
            'Một vật dao động điều hòa với phương trình x = 5cos(2πt) (cm). Biên độ dao động của vật là:',
        options: [
          StudentExamOption(id: 'A', text: '5 cm'),
          StudentExamOption(id: 'B', text: '10 cm'),
          StudentExamOption(id: 'C', text: '2π cm'),
          StudentExamOption(id: 'D', text: '2,5 cm'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 2,
        text: 'Đơn vị của cường độ dòng điện trong hệ SI là gì?',
        options: [
          StudentExamOption(id: 'A', text: 'Vôn (V)'),
          StudentExamOption(id: 'B', text: 'Ôm (Ω)'),
          StudentExamOption(id: 'C', text: 'Ampe (A)'),
          StudentExamOption(id: 'D', text: 'Oát (W)'),
        ],
        correctOptionId: 'C',
      ),
      StudentQuestion(
        number: 3,
        text:
            'Sóng cơ có tần số f = 50 Hz và tốc độ truyền sóng v = 100 m/s. Bước sóng λ bằng bao nhiêu?',
        options: [
          StudentExamOption(id: 'A', text: '0,5 m'),
          StudentExamOption(id: 'B', text: '2 m'),
          StudentExamOption(id: 'C', text: '5 m'),
          StudentExamOption(id: 'D', text: '50 m'),
        ],
        correctOptionId: 'B',
      ),
      StudentQuestion(
        number: 4,
        text:
            'Hiện tượng nào sau đây chứng tỏ ánh sáng có tính chất sóng?',
        options: [
          StudentExamOption(id: 'A', text: 'Hiện tượng quang điện ngoài'),
          StudentExamOption(id: 'B', text: 'Hiện tượng giao thoa ánh sáng'),
          StudentExamOption(id: 'C', text: 'Hiện tượng phát quang'),
          StudentExamOption(id: 'D', text: 'Sự ion hóa chất khí'),
        ],
        correctOptionId: 'B',
      ),
    ],
  ),
  StudentExam(
    id: 'hoa-03',
    code: 'CHEM-03',
    subject: ExamSubject.chemistry,
    tagLine: 'Hóa học • Chuyên đề',
    title: 'Đề luyện tập Hóa học Hữu cơ & Este — Số 03',
    headerTitle: 'Hóa học Hữu cơ — Số 03',
    durationMinutes: 50,
    displayQuestionCount: 40,
    defaultStatusText: 'Chưa làm bài',
    questions: [
      StudentQuestion(
        number: 1,
        text: 'Công thức cấu tạo thu gọn của etyl axetat là:',
        options: [
          StudentExamOption(id: 'A', text: 'HCOOCH₃'),
          StudentExamOption(id: 'B', text: 'CH₃COOC₂H₅'),
          StudentExamOption(id: 'C', text: 'C₂H₅COOCH₃'),
          StudentExamOption(id: 'D', text: 'CH₃COOCH₃'),
        ],
        correctOptionId: 'B',
      ),
      StudentQuestion(
        number: 2,
        text:
            'Thủy phân hoàn toàn este X trong dung dịch NaOH đun nóng thu được CH₃COONa và CH₃OH. X là:',
        options: [
          StudentExamOption(id: 'A', text: 'Metyl axetat'),
          StudentExamOption(id: 'B', text: 'Etyl axetat'),
          StudentExamOption(id: 'C', text: 'Metyl fomat'),
          StudentExamOption(id: 'D', text: 'Etyl fomat'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 3,
        text:
            'Chất nào sau đây có khả năng tham gia phản ứng tráng bạc với dung dịch AgNO₃/NH₃?',
        options: [
          StudentExamOption(id: 'A', text: 'Saccarozơ'),
          StudentExamOption(id: 'B', text: 'Tinh bột'),
          StudentExamOption(id: 'C', text: 'Glucozơ'),
          StudentExamOption(id: 'D', text: 'Xenlulozơ'),
        ],
        correctOptionId: 'C',
      ),
      StudentQuestion(
        number: 4,
        text:
            'Ở điều kiện thường, chất béo ở trạng thái lỏng chứa chủ yếu gốc axit béo nào?',
        options: [
          StudentExamOption(id: 'A', text: 'Gốc axit béo no'),
          StudentExamOption(id: 'B', text: 'Gốc axit béo không no'),
          StudentExamOption(id: 'C', text: 'Gốc axit vô cơ'),
          StudentExamOption(id: 'D', text: 'Gốc amino axit'),
        ],
        correctOptionId: 'B',
      ),
    ],
  ),
  StudentExam(
    id: 'anh-2026',
    code: 'ENG-2026',
    subject: ExamSubject.english,
    tagLine: 'Tiếng Anh • Đọc hiểu',
    title: 'Đề thi thử Tiếng Anh — Cấu trúc mới 2026',
    headerTitle: 'Tiếng Anh — Cấu trúc 2026',
    durationMinutes: 60,
    displayQuestionCount: 50,
    defaultStatusText: 'Chưa làm bài',
    questions: [
      StudentQuestion(
        number: 1,
        text:
            'By the time the seminar begins, all participants ------- their registration badges.',
        options: [
          StudentExamOption(id: 'A', text: 'will have collected'),
          StudentExamOption(id: 'B', text: 'collected'),
          StudentExamOption(id: 'C', text: 'are collecting'),
          StudentExamOption(id: 'D', text: 'collect'),
        ],
        correctOptionId: 'A',
      ),
      StudentQuestion(
        number: 2,
        text:
            'Neither the manager nor the team members ------- available for the afternoon briefing.',
        options: [
          StudentExamOption(id: 'A', text: 'is'),
          StudentExamOption(id: 'B', text: 'was'),
          StudentExamOption(id: 'C', text: 'are'),
          StudentExamOption(id: 'D', text: 'has been'),
        ],
        correctOptionId: 'C',
      ),
      StudentQuestion(
        number: 3,
        text:
            'The newly renovated library offers a much quieter study environment ------- the student lounge.',
        options: [
          StudentExamOption(id: 'A', text: 'as'),
          StudentExamOption(id: 'B', text: 'than'),
          StudentExamOption(id: 'C', text: 'from'),
          StudentExamOption(id: 'D', text: 'since'),
        ],
        correctOptionId: 'B',
      ),
      StudentQuestion(
        number: 4,
        text:
            'Because of heavy rain, the outdoor graduation ceremony was ------- until Sunday morning.',
        options: [
          StudentExamOption(id: 'A', text: 'attended'),
          StudentExamOption(id: 'B', text: 'postponed'),
          StudentExamOption(id: 'C', text: 'completed'),
          StudentExamOption(id: 'D', text: 'accepted'),
        ],
        correctOptionId: 'B',
      ),
    ],
  ),
];
