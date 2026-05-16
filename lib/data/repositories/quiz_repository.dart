import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quiz_model.dart';

class QuizRepository extends ChangeNotifier {
  final SharedPreferences _prefs;
  List<QuizResult> _scoreHistory = [];

  QuizRepository(this._prefs) {
    _loadScoreHistory();
  }

  List<QuizResult> get scoreHistory => _scoreHistory;

  int get bestScore => _scoreHistory.isEmpty
      ? 0
      : _scoreHistory.map((r) => r.score).reduce((a, b) => a > b ? a : b);

  double get averageScore => _scoreHistory.isEmpty
      ? 0
      : _scoreHistory.map((r) => r.score).reduce((a, b) => a + b) / _scoreHistory.length;

  void _loadScoreHistory() {
    final jsonString = _prefs.getString('quiz_score_history');
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      _scoreHistory = jsonList.map((j) => QuizResult.fromJson(j)).toList();
    }
  }

  Future<void> saveQuizResult(QuizResult result) async {
    _scoreHistory.insert(0, result);
    if (_scoreHistory.length > 20) {
      _scoreHistory = _scoreHistory.take(20).toList();
    }
    final jsonList = _scoreHistory.map((r) => r.toJson()).toList();
    await _prefs.setString('quiz_score_history', json.encode(jsonList));
    notifyListeners();
  }

  Future<void> clearHistory() async {
    _scoreHistory.clear();
    await _prefs.remove('quiz_score_history');
    notifyListeners();
  }

  static final List<QuizModel> _quizzes = [
    const QuizModel(
      id: 'quiz_001',
      title: 'Pura & Keagamaan Bali',
      description: 'Uji pengetahuanmu tentang pura-pura bersejarah dan tradisi keagamaan Hindu di Bali',
      category: 'Pura & Candi',
      imagePath: 'assets/images/destinations/besakih/besakih.jpg',
      timeLimitSeconds: 300,
      difficulty: 'Menengah',
      totalPoints: 100,
      questions: [
        QuizQuestion(
          id: 'q1_1',
          question: 'Pura terbesar dan terpenting di Bali yang dijuluki sebagai "Mother Temple of Bali" adalah?',
          options: [
            'Pura Tanah Lot',
            'Pura Besakih',
            'Pura Uluwatu',
            'Pura Lempuyang',
          ],
          correctIndex: 1,
          explanation: 'Pura Besakih adalah kompleks pura terbesar di Bali yang terdiri dari 86 pura dan berdiri di lereng Gunung Agung. Pura ini dijuluki "Mother Temple of Bali" karena menjadi pusat spiritual bagi seluruh umat Hindu Bali.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q1_2',
          question: 'Siapakah tokoh yang mendirikan Pura Tanah Lot pada abad ke-15?',
          options: [
            'Raja Dalem Baturenggong',
            'Dang Hyang Nirartha',
            'Rsi Markandya',
            'Empu Kuturan',
          ],
          correctIndex: 1,
          explanation: 'Pura Tanah Lot didirikan oleh Dang Hyang Nirartha, seorang pendeta Hindu yang berasal dari Jawa. Beliau mendirikan pura ini selama perjalanan spiritualnya di seluruh Bali pada abad ke-15 setelah merasakan kekuatan spiritual dari batu karang di tepi laut tersebut.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q1_3',
          question: 'Upacara paling sakral di Pura Besakih yang hanya diselenggarakan sekali dalam seabad disebut?',
          options: [
            'Ngaben',
            'Melasti',
            'Eka Dasa Rudra',
            'Galungan',
          ],
          correctIndex: 2,
          explanation: 'Eka Dasa Rudra adalah upacara terbesar dan paling sakral di Pura Besakih yang dilaksanakan hanya sekali dalam seratus tahun. Upacara ini merupakan ritual penyucian seluruh alam semesta dalam kepercayaan Hindu Bali.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q1_4',
          question: 'Sistem irigasi pertanian tradisional Bali yang telah diakui UNESCO sebagai Warisan Budaya Dunia disebut?',
          options: [
            'Gotong Royong',
            'Subak',
            'Sekaha',
            'Banjar',
          ],
          correctIndex: 1,
          explanation: 'Subak adalah sistem kooperatif pengelolaan irigasi sawah yang telah berlangsung lebih dari 1.000 tahun di Bali. UNESCO mengakui sistem Subak sebagai Warisan Budaya Dunia pada tahun 2012 sebagai bagian dari "Lanskap Budaya Bali: Sistem Subak sebagai Manifestasi Filosofi Tri Hita Karana".',
          points: 10,
        ),
        QuizQuestion(
          id: 'q1_5',
          question: 'Filosofi Tri Hita Karana yang menjadi dasar sistem Subak mengajarkan tentang?',
          options: [
            'Tiga kekuatan alam semesta',
            'Keselarasan hubungan manusia dengan Tuhan, sesama, dan alam',
            'Tiga cara bertani yang baik',
            'Tiga dewa utama Hindu Bali',
          ],
          correctIndex: 1,
          explanation: 'Tri Hita Karana adalah filosofi Hindu Bali yang mengajarkan tiga sumber keselarasan hidup: Parahyangan (hubungan manusia dengan Tuhan), Pawongan (hubungan manusia dengan sesama manusia), dan Palemahan (hubungan manusia dengan alam). Filosofi ini menjadi landasan sistem pertanian Subak di Bali.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q1_6',
          question: 'Berapa jumlah pura yang terdapat dalam kompleks Pura Besakih?',
          options: [
            '46 pura',
            '66 pura',
            '86 pura',
            '106 pura',
          ],
          correctIndex: 2,
          explanation: 'Kompleks Pura Besakih terdiri dari 86 pura yang tersebar di lereng Gunung Agung pada ketinggian sekitar 900-1.100 meter di atas permukaan laut, menjadikannya kompleks pura terbesar di Bali.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q1_7',
          question: 'Hewan apa yang dianggap sebagai penjaga kesakralan Pura Tanah Lot?',
          options: [
            'Kura-kura laut',
            'Lumba-lumba',
            'Ular laut berbisa',
            'Kepiting raja',
          ],
          correctIndex: 2,
          explanation: 'Ular-ular laut berbisa yang hidup di goa-goa batu karang sekitar Pura Tanah Lot diyakini sebagai penjaga kesakralan pura. Ular-ular ini dianggap sebagai hewan suci dalam kepercayaan setempat.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q1_8',
          question: 'Pada tahun berapa Gunung Agung mengalami letusan dahsyat yang melanda area sekitar Pura Besakih?',
          options: [
            '1945',
            '1963',
            '1979',
            '2002',
          ],
          correctIndex: 1,
          explanation: 'Gunung Agung meletus dahsyat pada tahun 1963. Meskipun lava dan abu vulkanik meluncur di sekitar pura, area utama Pura Besakih tidak mengalami kerusakan parah, yang diyakini sebagai mukjizat oleh masyarakat Bali.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q1_9',
          question: 'Kata "Tanah Lot" dalam bahasa Bali kuno memiliki arti?',
          options: [
            'Tanah di tengah laut',
            'Batu yang suci',
            'Daratan di lautan',
            'Pura di atas air',
          ],
          correctIndex: 2,
          explanation: 'Nama "Tanah Lot" berasal dari kata "tanah" yang berarti daratan dan "lot" yang merujuk pada lautan dalam bahasa Bali kuno, sehingga secara harfiah bermakna "daratan di lautan" yang menggambarkan posisi pura yang berdiri di atas batu karang di tengah laut.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q1_10',
          question: 'Tiga pura kuno yang terdapat di dalam kawasan Ubud Sacred Monkey Forest adalah?',
          options: [
            'Pura Ulun Danu, Pura Batur, Pura Kehen',
            'Pura Dalem Agung, Pura Beji, Pura Prajapati',
            'Pura Taman Saraswati, Pura Gunung Lebah, Pura Campuhan',
            'Pura Tirta Empul, Pura Goa Gajah, Pura Yeh Pulu',
          ],
          correctIndex: 1,
          explanation: 'Dalam kawasan Ubud Sacred Monkey Forest terdapat tiga pura kuno yaitu Pura Dalem Agung Padangtegal (pura utama), Pura Beji (pura untuk penyucian), dan Pura Prajapati (pura yang berkaitan dengan ritual kematian).',
          points: 10,
        ),
      ],
    ),
    const QuizModel(
      id: 'quiz_002',
      title: 'Pantai & Alam Bali',
      description: 'Seberapa dalam pengetahuanmu tentang keindahan pantai dan alam di Pulau Bali?',
      category: 'Pantai',
      imagePath: 'assets/images/destinations/nusa_penida/nusa_penida.jpg',
      timeLimitSeconds: 300,
      difficulty: 'Mudah',
      totalPoints: 100,
      questions: [
        QuizQuestion(
          id: 'q2_1',
          question: 'Pantai di Nusa Penida yang terkenal dengan formasi tebing kapur berbentuk kepala dinosaurus dan viral di dunia adalah?',
          options: [
            'Pantai Crystal Bay',
            'Pantai Kelingking',
            'Angel Billabong',
            'Broken Beach',
          ],
          correctIndex: 1,
          explanation: 'Pantai Kelingking di Nusa Penida terkenal dengan formasi tebing kapur dramatis yang menyerupai kepala dinosaurus atau kepala ular raksasa. Pantai ini menjadi salah satu spot foto paling viral di Indonesia dan masuk dalam daftar pantai terindah dunia.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q2_2',
          question: 'Sistem pertanian sawah terasering Tegalalang diakui UNESCO sebagai Warisan Budaya Dunia pada tahun?',
          options: [
            '2005',
            '2008',
            '2010',
            '2012',
          ],
          correctIndex: 3,
          explanation: 'UNESCO mengakui sistem Subak Bali, termasuk sawah terasering Tegalalang, sebagai Warisan Budaya Dunia pada tahun 2012. Pengakuan ini diberikan sebagai "Lanskap Budaya Bali: Sistem Subak sebagai Manifestasi Filosofi Tri Hita Karana".',
          points: 10,
        ),
        QuizQuestion(
          id: 'q2_3',
          question: 'Siapakah pedagang asal Denmark yang mendirikan kamp perdagangan di Kuta pada tahun 1839?',
          options: [
            'Harald Bluetooth',
            'Mads Lange',
            'Erik Eriksson',
            'Lars Larsen',
          ],
          correctIndex: 1,
          explanation: 'Mads Lange adalah pedagang asal Denmark yang mendirikan kamp perdagangan di Kuta pada tahun 1839. Ia menjalin hubungan dagang dengan raja-raja Bali dan menggunakan Kuta sebagai pelabuhan ekspor, menjadikannya salah satu orang pertama yang memperkenalkan Kuta ke dunia internasional.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q2_4',
          question: 'Berapa luas kawasan hutan di Ubud Sacred Monkey Forest?',
          options: [
            '5,5 hektar',
            '8,5 hektar',
            '12,5 hektar',
            '20,5 hektar',
          ],
          correctIndex: 2,
          explanation: 'Ubud Sacred Monkey Forest memiliki luas 12,5 hektar dan dihuni oleh lebih dari 700 ekor kera ekor panjang (Macaca fascicularis). Kawasan ini berfungsi sebagai hutan konservasi sekaligus destinasi wisata unggulan di Ubud.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q2_5',
          question: 'Tiga pulau kecil yang berada di sebelah tenggara Bali adalah?',
          options: [
            'Nusa Penida, Nusa Lembongan, Nusa Ceningan',
            'Nusa Dua, Nusa Indah, Nusa Kambangan',
            'Nusa Penida, Nusa Dua, Nusa Lembongan',
            'Nusa Tenggara, Nusa Penida, Nusa Barung',
          ],
          correctIndex: 0,
          explanation: 'Tiga pulau kecil di sebelah tenggara Bali adalah Nusa Penida (yang terbesar), Nusa Lembongan, dan Nusa Ceningan. Ketiga pulau ini termasuk dalam wilayah administrasi Kabupaten Klungkung, Bali.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q2_6',
          question: 'Spesies kera yang menghuni kawasan Ubud Sacred Monkey Forest adalah?',
          options: [
            'Orangutan (Pongo pygmaeus)',
            'Kera ekor panjang (Macaca fascicularis)',
            'Lutung (Trachypithecus auratus)',
            'Bekantan (Nasalis larvatus)',
          ],
          correctIndex: 1,
          explanation: 'Kera yang menghuni Ubud Sacred Monkey Forest adalah Kera Ekor Panjang atau Long-tailed Macaque dengan nama ilmiah Macaca fascicularis, spesies primata yang paling umum ditemukan di Asia Tenggara.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q2_7',
          question: 'Berapa panjang garis pantai di Pantai Kuta?',
          options: [
            'Sekitar 1 kilometer',
            'Sekitar 2 kilometer',
            'Sekitar 5 kilometer',
            'Sekitar 8 kilometer',
          ],
          correctIndex: 1,
          explanation: 'Pantai Kuta membentang sepanjang sekitar 2 kilometer dengan pasir putih yang lembut. Pantai ini adalah salah satu pantai tersibuk dan terpopuler di Bali serta menjadi pusat pariwisata internasional.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q2_8',
          question: 'Bali dalam mitologi Hindu sering disebut sebagai "Pulau Dewata" yang berarti?',
          options: [
            'Pulau para dewa',
            'Pulau yang indah',
            'Pulau penuh ritual',
            'Pulau di surga',
          ],
          correctIndex: 0,
          explanation: 'Bali disebut "Pulau Dewata" yang secara harfiah berarti "Pulau Para Dewa". Sebutan ini mencerminkan keyakinan Hindu Bali yang kuat bahwa para dewa dan roh suci bersemayam di pulau ini, terutama di gunung-gunung suci seperti Gunung Agung.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q2_9',
          question: 'Ritual di Nusa Penida yang berkaitan dengan tokoh legendaris Jero Gede Mecaling untuk mengusir roh jahat disebut?',
          options: [
            'Kecak Dance',
            'Barong Nusa',
            'Legong Keraton',
            'Sanghyang Dedari',
          ],
          correctIndex: 1,
          explanation: 'Barong Nusa adalah tradisi ritual yang berasal dari Nusa Penida dan dibawa ke Bali daratan. Ritual ini berkaitan dengan Jero Gede Mecaling, tokoh legendaris Bali yang dipercaya bersemayam di Nusa Penida, dan digunakan untuk mengusir roh jahat serta menjaga keseimbangan alam.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q2_10',
          question: 'Sawah terasering Tegalalang terletak berapa kilometer dari pusat kota Ubud?',
          options: [
            '2 kilometer',
            '5 kilometer',
            '8 kilometer',
            '15 kilometer',
          ],
          correctIndex: 2,
          explanation: 'Tegalalang Rice Terrace berlokasi sekitar 8 kilometer sebelah utara pusat kota Ubud. Kawasan ini sangat mudah diakses dengan kendaraan bermotor dan menjadi salah satu destinasi wisata alam paling populer di sekitar Ubud.',
          points: 10,
        ),
      ],
    ),
    const QuizModel(
      id: 'quiz_003',
      title: 'Budaya & Tradisi Bali',
      description: 'Eksplorasi kekayaan budaya, seni, dan tradisi yang membuat Bali begitu istimewa di mata dunia',
      category: 'Budaya',
      imagePath: 'assets/images/destinations/ubud/ubud.jpg',
      timeLimitSeconds: 360,
      difficulty: 'Sulit',
      totalPoints: 100,
      questions: [
        QuizQuestion(
          id: 'q3_1',
          question: 'Tari tradisional Bali yang menampilkan cerita Ramayana dengan iringan gamelan Kecak dan biasanya dipentaskan di Pura Uluwatu adalah?',
          options: [
            'Tari Legong',
            'Tari Barong',
            'Tari Kecak',
            'Tari Pendet',
          ],
          correctIndex: 2,
          explanation: 'Tari Kecak adalah tari khas Bali yang menampilkan pertunjukan dramatari berdasarkan kisah Ramayana, khususnya adegan penyelamatan Dewi Sita. Pertunjukan ini diiringi suara "cak" dari puluhan penari laki-laki sebagai pengganti gamelan dan paling sering dipentaskan di Pura Uluwatu saat matahari terbenam.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q3_2',
          question: 'Hari Raya umat Hindu Bali yang merayakan kemenangan Dharma atas Adharma dan dirayakan setiap 210 hari sekali adalah?',
          options: [
            'Nyepi',
            'Galungan',
            'Kuningan',
            'Saraswati',
          ],
          correctIndex: 1,
          explanation: 'Galungan adalah hari raya penting umat Hindu Bali yang merayakan kemenangan kebaikan (Dharma) atas kejahatan (Adharma). Hari raya ini dirayakan setiap 210 hari sekali berdasarkan kalender Pawukon Bali dan ditandai dengan pemasangan penjor (bambu melengkung berhias) di depan setiap rumah.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q3_3',
          question: 'Batik Bali yang bermotif gambar alam, tumbuhan, dan fauna khas pulau Bali dikenal dengan sebutan?',
          options: [
            'Batik Parang',
            'Batik Endek',
            'Batik Mega Mendung',
            'Batik Kawung',
          ],
          correctIndex: 1,
          explanation: 'Endek adalah kain tenun tradisional Bali yang dibuat menggunakan teknik ikat. Endek memiliki motif-motif khas Bali seperti flora, fauna, dan ornamen tradisional. Kain Endek telah mendapat pengakuan dari UNESCO sebagai warisan budaya tak benda dan sering digunakan dalam upacara adat serta pakaian formal.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q3_4',
          question: 'Sistem kemasyarakatan terkecil di Bali yang mengatur kehidupan sosial, adat, dan keagamaan warganya disebut?',
          options: [
            'Desa',
            'Kelurahan',
            'Banjar',
            'Pakraman',
          ],
          correctIndex: 2,
          explanation: 'Banjar adalah unit sosial kemasyarakatan terkecil dalam sistem adat Bali yang mengatur kehidupan sosial, adat, dan keagamaan anggotanya. Setiap banjar memiliki balai pertemuan (Bale Banjar) sebagai pusat kegiatan dan dikepalai oleh Kelian Banjar.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q3_5',
          question: 'Upacara pembakaran jenazah dalam adat Hindu Bali yang merupakan salah satu upacara paling spektakuler disebut?',
          options: [
            'Melasti',
            'Ngaben',
            'Metatah',
            'Pawiwahan',
          ],
          correctIndex: 1,
          explanation: 'Ngaben adalah upacara kremasi atau pembakaran jenazah dalam tradisi Hindu Bali. Upacara ini dianggap sebagai ritual penyucian jiwa orang yang telah meninggal agar dapat bersatu dengan alam semesta. Ngaben sering dilaksanakan secara besar-besaran dengan prosesi yang meriah dan melibatkan seluruh komunitas banjar.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q3_6',
          question: 'Hari Raya "Nyepi" di Bali merupakan tahun baru berdasarkan kalender?',
          options: [
            'Kalender Gregorian',
            'Kalender Hijriah',
            'Kalender Saka Hindu',
            'Kalender Pawukon',
          ],
          correctIndex: 2,
          explanation: 'Nyepi merupakan Hari Raya Tahun Baru Saka Hindu Bali yang jatuh pada tanggal 1 bulan Kesanga (bulan ke-9) dalam kalender Saka. Nyepi dirayakan dengan "Catur Brata Penyepian" yakni tidak menyalakan api (Amati Geni), tidak bekerja (Amati Karya), tidak bepergian (Amati Lelungan), dan tidak bersenang-senang (Amati Lelanguan).',
          points: 10,
        ),
        QuizQuestion(
          id: 'q3_7',
          question: 'Pertunjukan tari dramatik Bali yang menceritakan pertarungan antara kebaikan (Barong) dan kejahatan (Rangda) disebut?',
          options: [
            'Tari Legong',
            'Tari Pendet',
            'Tari Barong',
            'Tari Baris',
          ],
          correctIndex: 2,
          explanation: 'Tari Barong adalah pertunjukan dramatari tradisional Bali yang menceritakan pertarungan abadi antara Barong (simbol kebaikan yang berwujud seperti singa) melawan Rangda (simbol kejahatan yang berwujud seperti ratu setan). Tari ini memiliki makna filosofis mendalam tentang keseimbangan alam semesta.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q3_8',
          question: 'Sentra seni dan budaya Bali yang paling terkenal, dikenal sebagai pusat tari, lukisan, dan kerajinan Bali adalah?',
          options: [
            'Seminyak',
            'Sanur',
            'Ubud',
            'Canggu',
          ],
          correctIndex: 2,
          explanation: 'Ubud adalah kota yang dikenal sebagai pusat seni dan budaya Bali. Di sini terdapat banyak sanggar tari, galeri seni, museum, dan studio kerajinan tangan. Ubud juga dikenal dengan komunitas seniman internasional yang telah menetap di sana sejak era 1930-an.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q3_9',
          question: 'Ornamen hiasan bambu melengkung yang dipasang di depan rumah saat Galungan disebut?',
          options: [
            'Canang Sari',
            'Gebogan',
            'Penjor',
            'Tamiang',
          ],
          correctIndex: 2,
          explanation: 'Penjor adalah ornamen dari bambu panjang yang melengkung dan dihiasi dengan berbagai aksesori seperti janur (daun kelapa muda), buah-buahan, bunga, dan kain. Penjor dipasang di depan setiap rumah dan pura selama perayaan Galungan sebagai simbol syukur dan penghormatan kepada Tuhan.',
          points: 10,
        ),
        QuizQuestion(
          id: 'q3_10',
          question: 'Kain tenun tradisional Bali yang dibuat dengan teknik double ikat sehingga motifnya simetris dan sulit dibuat disebut?',
          options: [
            'Endek',
            'Songket',
            'Gringsing',
            'Poleng',
          ],
          correctIndex: 2,
          explanation: 'Gringsing adalah kain tenun langka yang dibuat dengan teknik double ikat (geringsing) di desa Tenganan, Karangasem. Proses pembuatannya sangat rumit dan membutuhkan waktu bertahun-tahun karena motif harus dibuat pada benang lungsi dan pakan secara bersamaan sebelum ditenun. Gringsing diyakini memiliki kekuatan magis pelindung bagi pemakainya.',
          points: 10,
        ),
      ],
    ),
  ];

  List<QuizModel> getAllQuizzes() => _quizzes;

  QuizModel? getQuizById(String id) {
    try {
      return _quizzes.firstWhere((q) => q.id == id);
    } catch (_) {
      return null;
    }
  }

  List<QuizModel> getQuizzesByCategory(String category) {
    if (category == 'Semua') return _quizzes;
    return _quizzes.where((q) => q.category == category).toList();
  }
}