import '../models/destination_model.dart';

class DestinationRepository {
  static final List<DestinationModel> _destinations = [
    const DestinationModel(
      id: 'dest_001',
      name: 'Pura Tanah Lot',
      category: 'Pura & Candi',
      location: 'Beraban, Tabanan',
      district: 'Kabupaten Tabanan',
      shortDescription:
          'Pura ikonik yang berdiri megah di atas batu karang di tepi laut, menjadi simbol keagungan budaya dan spiritualitas Bali.',
      fullDescription:
          'Pura Tanah Lot merupakan salah satu destinasi wisata paling terkenal di Bali dan menjadi ikon pariwisata pulau ini. Pura ini berdiri di atas formasi batu karang besar yang menjulang dari tengah lautan, sehingga tampak seolah "mengapung" di atas air laut saat air pasang. Pemandangan matahari terbenam (sunset) di Tanah Lot sudah diakui dunia sebagai salah satu yang terbaik dan paling dramatis. Pura ini dibangun pada abad ke-15 atas prakarsa Dang Hyang Nirartha, seorang pendeta Hindu dari Jawa yang menyebarkan agama Hindu di Bali. Nama "Tanah Lot" sendiri berasal dari kata "tanah" yang berarti daratan dan "lot" yang merujuk pada lautan dalam bahasa Bali kuno. Kompleks pura ini terdiri dari beberapa pura, yakni Pura Tanah Lot sebagai pura utama, Pura Penyawang yang berada di daratan, dan Pura Batu Bolong yang terletak di atas batu berlubang di tepi pantai.',
      history:
          'Menurut lontar (naskah kuno Bali), Pura Tanah Lot dibangun oleh Dang Hyang Nirartha sekitar abad ke-15 Masehi ketika beliau melakukan perjalanan spiritual di seluruh Bali. Dikisahkan bahwa Nirartha merasakan aura spiritual yang kuat dari batu karang yang dilihatnya dari pantai. Beliau kemudian beristirahat dan bermeditasi di atas batu tersebut, dan memerintahkan para nelayan setempat untuk mendirikan pura di lokasi itu sebagai tempat pemujaan dewa-dewa penjaga laut. Pura ini diyakini dijaga oleh ular-ular laut berbisa yang hidup di goa-goa di sekitar batu karang sebagai penjaga kesakralan pura. Hingga saat ini, Pura Tanah Lot masih aktif digunakan oleh umat Hindu Bali untuk berbagai upacara keagamaan, terutama Odalan Pura Tanah Lot yang berlangsung setiap 210 hari sekali.',
      tips:
          'Kunjungi saat sore hari (15:00-18:00 WITA) untuk menyaksikan sunset terbaik. Gunakan sarung dan selendang yang bisa disewa di pintu masuk. Saat air surut, pengunjung bisa berjalan mendekati batu karang pura. Datang lebih awal di hari biasa untuk menghindari keramaian.',
      openingHours: '07.00 - 19.00 WITA',
      ticketPrice: 'Dewasa: Rp 60.000 | Anak-anak: Rp 30.000',
      latitude: -8.6209,
      longitude: 115.0868,
      imagePath: 'assets/images/destinations/tanah_lot/tanah_lot.jpg',
      galleryImages: [
        'assets/images/destinations/tanah_lot/tanah_lot_1.jpg',
        'assets/images/destinations/tanah_lot/tanah_lot_2.jpg',
        'assets/images/destinations/tanah_lot/tanah_lot_3.jpg',
      ],
      highlights: [
        'Pura di atas batu karang tengah laut',
        'Sunset spektakuler bertaraf internasional',
        'Ular suci penjaga pura',
        'Arsitektur pura tradisional Bali',
        'Ritual keagamaan Hindu yang otentik',
      ],
      rating: 4.8,
      reviewCount: 15420,
      isFeatured: true,
    ),
    const DestinationModel(
      id: 'dest_002',
      name: 'Pantai Kuta',
      category: 'Pantai',
      location: 'Kuta, Badung',
      district: 'Kabupaten Badung',
      shortDescription:
          'Pantai legendaris dengan pasir putih dan ombak yang sempurna untuk berselancar, pusat pariwisata Bali yang paling ramai dan bersejarah.',
      fullDescription:
          'Pantai Kuta adalah pantai paling terkenal di Bali dan menjadi salah satu destinasi wisata pantai terpopuler di dunia. Pantai ini membentang sepanjang sekitar 2 kilometer dengan pasir putih yang lembut dan ombak yang ramah untuk berselancar. Pantai Kuta dikenal sebagai "birthplace of Bali tourism" karena menjadi titik awal berkembangnya industri pariwisata Bali sejak era 1960-an. Pantai ini memiliki fasilitas lengkap mulai dari area parkir, toilet umum, penyewaan papan selancar, penjaga pantai, hingga berbagai pilihan restoran dan kafe di sepanjang tepi pantai. Selain berselancar, pengunjung dapat menikmati berbagai aktivitas seperti berjemur, bermain voli pantai, atau sekadar berjalan-jalan menikmati keindahan panorama laut. Kawasan Kuta juga dikenal sebagai pusat perbelanjaan, hiburan malam, dan akomodasi dengan berbagai pilihan harga.',
      history:
          'Pantai Kuta mulai dikenal oleh dunia internasional ketika seorang pedagang asal Denmark bernama Mads Lange mendirikan kamp perdagangan di daerah ini pada tahun 1839. Ia menjalin hubungan dagang yang erat dengan raja-raja Bali dan menggunakan Kuta sebagai pelabuhan ekspor barang-barang lokal. Pada awal abad ke-20, Kuta mulai dikunjungi oleh wisatawan asing, terutama seniman dan bohemian dari Eropa yang tertarik dengan keindahan alam dan budaya Bali. Boom pariwisata besar terjadi pada era 1970-an ketika backpacker dari Australia mulai menjadikan Kuta sebagai destinasi favorit. Peristiwa bom Bali pada tahun 2002 memberikan pukulan berat bagi pariwisata Kuta, namun kawasan ini berhasil bangkit dan terus berkembang sebagai salah satu destinasi wisata pantai tersibuk di Asia.',
      tips:
          'Datang sore hari untuk sunset yang memukau. Waspadai arus bawah laut dan ikuti arahan penjaga pantai. Bagi pemula berselancar, tersedia banyak sekolah surf dengan instruktur berpengalaman. Simpan barang berharga dengan aman karena kawasan ini cukup ramai.',
      openingHours: '24 Jam (tanpa biaya masuk)',
      ticketPrice: 'Gratis (biaya parkir berlaku)',
      latitude: -8.7184,
      longitude: 115.1686,
      imagePath: 'assets/images/destinations/kuta_beach/kuta_beach.jpg',
      galleryImages: [
        'assets/images/destinations/kuta_beach/kuta_beach_1.jpg',
        'assets/images/destinations/kuta_beach/kuta_beach_2.jpg',
        'assets/images/destinations/kuta_beach/kuta_beach_3.jpg',
      ],
      highlights: [
        'Pantai berselancar legendaris',
        'Sunset yang memukau',
        'Pusat kuliner dan hiburan',
        'Penyewaan peralatan water sport',
        'Sekolah selancar internasional',
      ],
      rating: 4.5,
      reviewCount: 28750,
      isFeatured: true,
    ),
    const DestinationModel(
      id: 'dest_003',
      name: 'Tegalalang Rice Terrace',
      category: 'Alam',
      location: 'Tegalalang, Gianyar',
      district: 'Kabupaten Gianyar',
      shortDescription:
          'Sawah terasering spektakuler dengan sistem irigasi tradisional Subak yang telah diakui UNESCO sebagai Warisan Budaya Dunia.',
      fullDescription:
          'Tegalalang Rice Terrace atau Sawah Terasering Tegalalang adalah salah satu destinasi wisata alam paling ikonik di Bali. Terletak sekitar 8 kilometer sebelah utara Ubud, hamparan sawah berundak-undak ini menciptakan pemandangan yang luar biasa indah dengan latar belakang hutan tropis yang rimbun. Sistem pertanian terasering di Tegalalang menggunakan metode irigasi tradisional Bali yang disebut "Subak", sebuah sistem kooperatif pengelolaan air untuk pertanian padi yang telah berlangsung selama lebih dari 1.000 tahun. Sistem Subak di Bali telah diakui dan dicatatkan sebagai Warisan Budaya Dunia oleh UNESCO pada tahun 2012 sebagai bagian dari "Lanskap Budaya Bali: Sistem Subak sebagai Manifestasi Filosofi Tri Hita Karana". Pengunjung dapat menikmati pemandangan dari berbagai sudut, mulai dari tepi jalan utama, warung-warung di tepi sawah, hingga berjalan langsung di antara pematang sawah dengan membayar biaya akses tambahan.',
      history:
          'Sistem pertanian terasering di kawasan Tegalalang diperkirakan sudah ada sejak abad ke-9 Masehi, bersamaan dengan perkembangan sistem irigasi Subak di Bali. Subak merupakan organisasi kemasyarakatan yang mengatur sistem irigasi sawah berdasarkan nilai-nilai agama Hindu Bali, khususnya konsep Tri Hita Karana yaitu keselarasan hubungan antara manusia dengan Tuhan, manusia dengan sesama manusia, dan manusia dengan alam. Sistem ini diatur melalui musyawarah antar petani yang tergabung dalam satu kelompok Subak, dengan panduan dari pura-pura yang berkaitan dengan pertanian seperti Pura Ulun Danu dan Pura Ulun Swi. Pengakuan UNESCO pada tahun 2012 tidak hanya memperkuat nilai budaya sistem Subak, tetapi juga mendorong meningkatnya kunjungan wisatawan ke lokasi-lokasi sawah terasering di Bali, termasuk Tegalalang.',
      tips:
          'Kunjungi pagi hari (07:00-09:00) untuk cahaya terbaik dan suasana lebih sepi. Gunakan alas kaki yang nyaman jika ingin berjalan di antara sawah. Siapkan uang tunai karena ada biaya masuk untuk akses jalur pejalan kaki. Berhati-hati karena jalan setapak bisa licin saat hujan.',
      openingHours: '08.00 - 18.00 WITA',
      ticketPrice: 'Rp 15.000 - Rp 50.000 (tergantung area)',
      latitude: -8.4313,
      longitude: 115.2780,
      imagePath: 'assets/images/destinations/tegalalang/tegalalang.jpg',
      galleryImages: [
        'assets/images/destinations/tegalalang/tegalalang_1.jpg',
        'assets/images/destinations/tegalalang/tegalalang_2.jpg',
        'assets/images/destinations/tegalalang/tegalalang_3.jpg',
      ],
      highlights: [
        'UNESCO World Heritage Site',
        'Sistem irigasi Subak berusia 1.000 tahun',
        'Pemandangan terasering yang memukau',
        'Aktivitas swing dan ATV tersedia',
        'Foto instagram terbaik di Bali',
      ],
      rating: 4.6,
      reviewCount: 12340,
      isFeatured: true,
    ),
    const DestinationModel(
      id: 'dest_004',
      name: 'Ubud Sacred Monkey Forest',
      category: 'Alam',
      location: 'Padangtegal, Ubud, Gianyar',
      district: 'Kabupaten Gianyar',
      shortDescription:
          'Hutan suci yang dihuni ratusan kera ekor panjang, terdapat tiga pura kuno bersejarah dalam lingkungan alam hutan tropis yang asri.',
      fullDescription:
          'Ubud Sacred Monkey Forest atau Mandala Wisata Wenara Wana adalah kawasan hutan suci seluas 12,5 hektar yang berlokasi di jantung kota Ubud. Hutan ini dihuni oleh lebih dari 700 ekor kera ekor panjang (Macaca fascicularis) yang hidup bebas dan sudah terbiasa dengan kehadiran manusia. Di dalam kawasan hutan ini terdapat tiga pura kuno yang masih aktif digunakan, yaitu Pura Dalem Agung Padangtegal (pura utama), Pura Beji (pura untuk penyucian), dan Pura Prajapati (pura yang berkaitan dengan ritual kematian). Keberadaan hutan ini tidak hanya penting dari sisi pariwisata, tetapi juga berperan krusial sebagai kawasan konservasi satwa liar dan pelestarian hutan tropis di tengah kota. Pengelolaan hutan dilakukan secara kolaboratif antara Desa Adat Padangtegal dan tim peneliti dari berbagai universitas untuk memastikan keseimbangan antara pariwisata dan konservasi.',
      history:
          'Kawasan Monkey Forest telah dianggap suci oleh masyarakat Hindu Bali setempat selama berabad-abad. Keberadaan pura-pura di dalam hutan menunjukkan bahwa kawasan ini telah menjadi bagian integral dari kehidupan spiritual masyarakat Ubud jauh sebelum era pariwisata modern. Kera-kera di hutan ini dianggap sebagai penjaga pura dan dipercaya memiliki hubungan spiritual dengan dewa-dewa Hindu. Pada masa lampau, hutan ini menjadi tempat di mana para penjaga pura (pemangku) melakukan ritual dan meditasi. Sejak dibuka untuk umum sebagai destinasi wisata pada tahun 1990-an, Monkey Forest telah berkembang menjadi salah satu atraksi wisata utama di Ubud dan berhasil memadukan aspek pariwisata, konservasi, dan kelestarian budaya secara berkelanjutan.',
      tips:
          'Jangan bawa kantong plastik karena kera sangat tertarik dan bisa merebut. Simpan makanan dan minuman dengan aman di dalam tas tertutup. Jangan menatap mata kera secara langsung karena dianggap sebagai tantangan. Ikuti aturan berpakaian sopan dan gunakan sarung saat memasuki area pura.',
      openingHours: '09.00 - 17.00 WITA',
      ticketPrice: 'Dewasa: Rp 80.000 | Anak-anak: Rp 60.000',
      latitude: -8.5185,
      longitude: 115.2593,
      imagePath: 'assets/images/destinations/monkey_forest/monkey_forest.jpg',
      galleryImages: [
        'assets/images/destinations/monkey_forest/monkey_forest_1.jpg',
        'assets/images/destinations/monkey_forest/monkey_forest_2.jpg',
        'assets/images/destinations/monkey_forest/monkey_forest_3.jpg',
      ],
      highlights: [
        '700+ kera ekor panjang liar',
        'Tiga pura kuno bersejarah',
        'Hutan tropis seluas 12,5 hektar',
        'Program konservasi aktif',
        'Penelitian satwa liar internasional',
      ],
      rating: 4.4,
      reviewCount: 9870,
      isFeatured: false,
    ),
    const DestinationModel(
      id: 'dest_005',
      name: 'Pura Besakih',
      category: 'Pura & Candi',
      location: 'Besakih, Rendang, Karangasem',
      district: 'Kabupaten Karangasem',
      shortDescription:
          'Kompleks pura terbesar dan terpenting di Bali, dijuluki "Mother Temple of Bali", berdiri megah di lereng Gunung Agung yang suci.',
      fullDescription:
          'Pura Besakih adalah kompleks pura Hindu terbesar, tertua, dan terpenting di Bali, sehingga dijuluki sebagai "Pura Induk" atau "Mother Temple of Bali". Kompleks ini berdiri megah di lereng barat daya Gunung Agung, gunung tertinggi di Bali yang dianggap sebagai pusat spiritual dan tempat bersemayamnya para dewa. Kompleks Pura Besakih terdiri dari 86 pura yang tersebar di lereng gunung pada ketinggian sekitar 900-1.100 meter di atas permukaan laut. Pura utama dalam kompleks ini adalah Pura Penataran Agung yang menjadi pusat dari seluruh kegiatan ritual dan upacara. Pura Besakih dipercaya sebagai tempat bersemayamnya Sang Hyang Widhi Wasa (Tuhan Yang Maha Esa dalam keyakinan Hindu Bali) dalam berbagai manifestasinya. Setiap tahun, ratusan upacara keagamaan diselenggarakan di kompleks ini, termasuk upacara Eka Dasa Rudra yang hanya digelar sekali dalam seabad.',
      history:
          'Sejarah Pura Besakih diperkirakan bermula sejak abad ke-8 Masehi, ketika seorang maharesi dari India bernama Rsi Markandya menjadikan kawasan ini sebagai tempat meditasi dan mendirikan bangunan suci pertama. Pura ini kemudian diperluas secara bertahap oleh raja-raja Bali dari berbagai dinasti, terutama pada masa Kerajaan Gelgel yang memerintah Bali sekitar abad ke-15 hingga abad ke-17. Pada masa kekuasaan Kerajaan Klungkung, Pura Besakih semakin diperluas dan diperkuat posisinya sebagai pusat spiritual seluruh Bali. Bencana gempa bumi pada tahun 1917 menghancurkan sebagian besar bangunan pura, namun berhasil dibangun kembali berkat gotong royong seluruh masyarakat Bali. Saat Gunung Agung meletus dahsyat pada tahun 1963, lava dan abu vulkanik meluncur di sekitar pura namun tidak merusak area utama pura, yang diyakini sebagai mukjizat oleh masyarakat Bali.',
      tips:
          'Wajib mengenakan sarung dan selendang saat memasuki kawasan pura (bisa disewa). Gunakan pemandu resmi yang berlisensi untuk menghindari pemandu tidak resmi. Kunjungi pagi hari untuk menghindari kabut tebal. Kenakan pakaian hangat karena suhu di ketinggian bisa cukup dingin.',
      openingHours: '08.00 - 17.00 WITA',
      ticketPrice: 'Dewasa: Rp 60.000 | Anak-anak: Rp 30.000',
      latitude: -8.3743,
      longitude: 115.4517,
      imagePath: 'assets/images/destinations/besakih/besakih.jpg',
      galleryImages: [
        'assets/images/destinations/besakih/besakih_1.jpg',
        'assets/images/destinations/besakih/besakih_2.jpg',
        'assets/images/destinations/besakih/besakih_3.jpg',
      ],
      highlights: [
        '"Mother Temple" terbesar di Bali',
        'Kompleks 86 pura di lereng Gunung Agung',
        'Upacara Eka Dasa Rudra langka',
        'Pemandangan gunung berapi spektakuler',
        'Pusat spiritual Hindu Bali',
      ],
      rating: 4.7,
      reviewCount: 11560,
      isFeatured: true,
    ),
    const DestinationModel(
      id: 'dest_006',
      name: 'Pantai Nusa Penida',
      category: 'Pantai',
      location: 'Nusa Penida, Klungkung',
      district: 'Kabupaten Klungkung',
      shortDescription:
          'Pulau eksotis dengan tebing-tebing kapur dramatis, air biru jernih, dan titik foto ikonik Kelingking Beach yang memukau dunia.',
      fullDescription:
          'Nusa Penida adalah pulau terbesar dari tiga pulau kecil di sebelah tenggara Bali (Nusa Penida, Nusa Lembongan, dan Nusa Ceningan). Pulau ini menjadi semakin populer dalam beberapa tahun terakhir berkat keindahan alamnya yang masih sangat alami dan dramatis. Pantai Kelingking, dengan formasi tebing kapur berbentuk kepala dinosaurus yang menjulang di atas laut biru kehijauan, menjadi spot foto paling viral di seluruh Indonesia dan masuk dalam daftar pantai paling indah di dunia versi berbagai media internasional. Selain Kelingking, Nusa Penida memiliki banyak atraksi lain seperti Angel Billabong (kolam alami di tepi tebing), Broken Beach (pantai dengan jembatan alam dari karang), Crystal Bay (surga diving dan snorkeling), serta Peguyangan Waterfall (air terjun suci yang mengalir ke tepi laut). Pulau ini juga merupakan kawasan konservasi Manta Ray dan penyu, menjadikannya destinasi favorit para pecinta alam bawah laut.',
      history:
          'Dalam sejarah Bali, Nusa Penida dikenal sebagai tempat pengasingan bagi para kriminal dan orang-orang yang dianggap berbahaya oleh kerajaan-kerajaan Bali pada masa lampau, sehingga pulau ini memiliki konotasi yang mistis dan angker. Pulau ini juga dikaitkan dengan tokoh legendaris Bali bernama Jero Gede Mecaling, sosok raksasa penjaga yang dipercaya bersemayam di Nusa Penida dan menjadi asal muasal berbagai wabah penyakit yang melanda Bali dalam cerita rakyat setempat. Tradisi Barong Nusa yang dibawa dari Nusa Penida ke Bali daratan merupakan salah satu ritual penting dalam sistem kepercayaan Hindu Bali untuk mengusir roh jahat dan menjaga keseimbangan alam. Baru pada era modern, terutama setelah viralnya foto-foto Kelingking di media sosial sekitar tahun 2016-2018, Nusa Penida bertransformasi menjadi salah satu destinasi wisata tersibuk di Bali.',
      tips:
          'Sewa motor atau ikut tur privat karena tidak ada transportasi umum. Bawa perlengkapan snorkeling sendiri untuk lebih hemat. Jalanan di Nusa Penida cukup ekstrem, pastikan kondisi fisik prima. Kunjungi Kelingking Beach di pagi hari untuk menghindari antrean foto.',
      openingHours: '24 Jam (akses dari Bali via speedboat)',
      ticketPrice:
          'Speedboat: Rp 200.000-300.000 PP | Masuk per spot Rp 20.000',
      latitude: -8.7275,
      longitude: 115.5444,
      imagePath: 'assets/images/destinations/nusa_penida/nusa_penida.jpg',
      galleryImages: [
        'assets/images/destinations/nusa_penida/nusa_penida_1.jpg',
        'assets/images/destinations/nusa_penida/nusa_penida_2.jpg',
        'assets/images/destinations/nusa_penida/nusa_penida_3.jpg',
      ],
      highlights: [
        'Pantai Kelingking yang viral di dunia',
        'Angel Billabong dan Broken Beach',
        'Snorkeling bersama Manta Ray',
        'Tebing-tebing kapur dramatis',
        'Konservasi penyu aktif',
      ],
      rating: 4.9,
      reviewCount: 18920,
      isFeatured: true,
    ),
    const DestinationModel(
      id: 'dest_007',
      name: 'Desa Penglipuran',
      category: 'Budaya',
      location: 'Penglipuran, Bangli',
      district: 'Kabupaten Bangli',
      shortDescription:
          'Desa adat terbersih di dunia dengan tata ruang tradisional yang masih terjaga sempurna, mencerminkan kehidupan masyarakat Bali kuno yang harmonis.',
      fullDescription:
          'Desa Penglipuran adalah salah satu desa adat paling terkenal di Bali yang telah mendapat pengakuan internasional sebagai salah satu desa terbersih di dunia. Desa ini terletak di ketinggian sekitar 700 meter di atas permukaan laut di Kabupaten Bangli, dikelilingi oleh hutan bambu yang lebat dan udara yang sejuk. Keunikan Desa Penglipuran terletak pada tata ruang desa yang masih mempertahankan konsep tradisional Bali secara konsisten selama berabad-abad. Jalan utama desa yang lurus membentang dari utara ke selatan dengan deretan rumah adat yang seragam di kiri dan kanannya menciptakan pemandangan yang sangat khas. Setiap rumah memiliki angkul-angkul (pintu gerbang tradisional) yang sama bentuknya, mencerminkan kesetaraan sosial dalam masyarakat desa. Warga desa masih menjaga tradisi dan adat istiadat leluhur dengan sangat baik, termasuk larangan penggunaan kendaraan bermotor di jalan utama desa untuk menjaga ketenangan dan kebersihan lingkungan.',
      history:
          'Desa Penglipuran diperkirakan telah berdiri sejak abad ke-13 Masehi, didirikan oleh leluhur masyarakat yang berasal dari Desa Bayung Gede di Kintamani. Nama "Penglipuran" dipercaya berasal dari kata "pengeling pura" yang berarti tempat untuk mengenang leluhur. Desa ini dibangun berdasarkan konsep Tri Mandala, yaitu pembagian ruang menjadi tiga zona: Utama Mandala (area pura utama di bagian paling sakral/utara), Madya Mandala (area hunian di tengah), dan Nista Mandala (area pemakaman dan fasilitas umum di selatan). Konsep tata ruang ini telah dipertahankan secara ketat selama berabad-abad oleh masyarakat setempat. Pada tahun 1995, Desa Penglipuran mendapat penghargaan Kalpataru dari pemerintah Indonesia atas keberhasilannya menjaga kelestarian lingkungan dan budaya.',
      tips:
          'Kunjungi pagi hari (08:00-10:00) untuk suasana lebih tenang dan foto terbaik. Hormati adat setempat dengan berpakaian sopan. Jangan memasuki area rumah warga tanpa izin. Cicipi produk lokal seperti loloh cemcem (minuman tradisional) dan tipat cantok yang dijual oleh warga.',
      openingHours: '08.00 - 17.00 WITA',
      ticketPrice: 'Dewasa: Rp 30.000 | Anak-anak: Rp 15.000',
      latitude: -8.4195,
      longitude: 115.3597,
      imagePath: 'assets/images/destinations/penglipuran/penglipuran.jpg',
      galleryImages: [
        'assets/images/destinations/penglipuran/penglipuran_1.jpg',
        'assets/images/destinations/penglipuran/penglipuran_2.jpg',
        'assets/images/destinations/penglipuran/penglipuran_3.jpg',
      ],
      highlights: [
        'Desa terbersih di dunia versi internasional',
        'Tata ruang adat Tri Mandala yang otentik',
        'Hutan bambu seluas 45 hektar',
        'Larangan kendaraan bermotor di jalan utama',
        'Penghargaan Kalpataru dari pemerintah RI',
      ],
      rating: 4.6,
      reviewCount: 8430,
      isFeatured: false,
    ),
    const DestinationModel(
      id: 'dest_008',
      name: 'Pusat Kesenian Ubud',
      category: 'Budaya',
      location: 'Ubud, Gianyar',
      district: 'Kabupaten Gianyar',
      shortDescription:
          'Jantung seni dan budaya Bali yang menawarkan pertunjukan tari tradisional, galeri lukisan, dan pengalaman budaya Bali yang paling autentik.',
      fullDescription:
          'Ubud telah lama diakui sebagai pusat seni dan budaya Bali, menjadi magnet bagi seniman, pengrajin, dan pecinta budaya dari seluruh dunia. Di kawasan Ubud terdapat ratusan galeri seni, museum, sanggar tari, dan studio kerajinan yang menawarkan pengalaman budaya Bali yang mendalam. Puri Saren Agung (Istana Ubud) yang terletak di jantung kota menjadi panggung utama pertunjukan tari Kecak, Legong, dan Barong setiap malam. Museum Puri Lukisan yang berdiri sejak tahun 1956 menyimpan koleksi lukisan Bali yang sangat berharga dari berbagai aliran, termasuk gaya Ubud klasik dan gaya Batuan. Di sekitar Ubud juga terdapat desa-desa pengrajin seperti Celuk (perhiasan perak), Mas (ukiran kayu), dan Batubulan (ukiran batu) yang masing-masing terkenal dengan keahlian seni spesifik. Pasar Ubud yang ramai di pagi hari menawarkan berbagai produk kerajinan tangan, kain tenun, dan oleh-oleh khas Bali dengan harga yang terjangkau.',
      history:
          'Ubud mulai dikenal sebagai pusat seni Bali sejak tahun 1930-an ketika seniman Barat seperti Walter Spies (Jerman) dan Rudolf Bonnet (Belanda) menetap di sana dan mendirikan Pita Maha, sebuah asosiasi seniman yang bertujuan melestarikan dan mengembangkan seni Bali. Kehadiran seniman asing ini mendorong seniman lokal untuk mengembangkan gaya baru yang memadukan teknik Barat dengan estetika Bali tradisional. Penari legendaris I Mario dari Ubud menciptakan Tari Kebyar pada awal abad ke-20 yang kemudian menjadi salah satu tari Bali paling terkenal. Charlie Chaplin, Jawaharlal Nehru, dan banyak tokoh dunia pernah berkunjung ke Ubud dan terpesona oleh kekayaan budayanya. Pada era modern, Ubud semakin berkembang sebagai destinasi wellness dan spiritual, terkenal lewat buku "Eat Pray Love" karya Elizabeth Gilbert.',
      tips:
          'Datang ke pertunjukan tari di Puri Saren setiap malam mulai pukul 19:30 WITA. Kunjungi galeri dan museum di pagi hari saat masih segar. Nawar harga di pasar adalah hal yang wajar. Sewa sepeda untuk menjelajahi desa-desa pengrajin di sekitar Ubud.',
      openingHours: 'Bervariasi per lokasi (07.00 - 21.00 WITA)',
      ticketPrice: 'Pertunjukan tari: Rp 100.000 | Museum: Rp 80.000',
      latitude: -8.5069,
      longitude: 115.2625,
      imagePath: 'assets/images/destinations/ubud/ubud.jpg',
      galleryImages: [
        'assets/images/destinations/ubud/ubud_1.jpg',
        'assets/images/destinations/ubud/ubud_2.jpg',
        'assets/images/destinations/ubud/ubud_3.jpg',
      ],
      highlights: [
        'Pertunjukan tari Kecak dan Legong setiap malam',
        'Ratusan galeri seni dan museum',
        'Desa pengrajin perak, kayu, dan batu',
        'Pasar tradisional dengan kerajinan autentik',
        'Pusat yoga dan wellness bertaraf internasional',
      ],
      rating: 4.7,
      reviewCount: 14280,
      isFeatured: false,
    ),
    const DestinationModel(
      id: 'dest_009',
      name: 'Arung Jeram Sungai Ayung',
      category: 'Petualangan',
      location: 'Kedewatan, Ubud, Gianyar',
      district: 'Kabupaten Gianyar',
      shortDescription:
          'Petualangan arung jeram mendebarkan di sungai terpanjang Bali, melewati tebing-tebing hijau, sawah bertingkat, dan ukiran batu kuno yang menakjubkan.',
      fullDescription:
          'Arung Jeram Sungai Ayung adalah salah satu aktivitas petualangan paling populer di Bali yang menawarkan pengalaman mendebarkan sekaligus pemandangan alam yang luar biasa indah. Sungai Ayung merupakan sungai terpanjang di Bali dengan panjang sekitar 75 kilometer, mengalir dari dataran tinggi Kintamani hingga ke pesisir selatan Bali. Jalur arung jeram yang populer membentang sepanjang sekitar 9 kilometer dengan durasi perjalanan 2-2,5 jam, melewati sekitar 25 jeram dengan tingkat kesulitan yang bervariasi dari grade 2 hingga grade 3. Sepanjang perjalanan, peserta akan disuguhi pemandangan tebing-tebing tinggi yang ditumbuhi vegetasi tropis lebat, sawah terasering bertingkat, air terjun kecil yang menyegarkan, dan ukiran relief batu kuno yang terpahat di dinding tebing sungai. Aktivitas ini sangat aman untuk pemula karena semua operator menyediakan pemandu profesional bersertifikat, perlengkapan keselamatan lengkap, dan briefing keselamatan yang menyeluruh sebelum memulai perjalanan.',
      history:
          'Sungai Ayung telah menjadi bagian penting dari kehidupan masyarakat Bali selama ribuan tahun, terutama sebagai sumber air untuk sistem irigasi Subak yang mengairi sawah-sawah di sepanjang alirannya. Nama "Ayung" dipercaya berasal dari kata dalam bahasa Bali yang berarti "mengalir dengan deras". Di sepanjang tebing Sungai Ayung, terdapat berbagai ukiran relief batu kuno yang dipahat oleh seniman Bali berabad-abad lalu, menggambarkan tokoh-tokoh mitologi Hindu seperti Dewi Sri (dewi kesuburan) dan berbagai makhluk mitologi Bali. Aktivitas arung jeram secara komersial mulai berkembang di Sungai Ayung pada awal tahun 1990-an dan kini menjadi salah satu industri wisata petualangan terbesar di Bali dengan puluhan operator yang melayani ribuan wisatawan setiap harinya.',
      tips:
          'Kenakan pakaian yang tidak masalah jika basah. Bawa pakaian ganti dan kantong plastik untuk menyimpan barang elektronik. Pilih operator yang sudah berlisensi resmi dan memiliki rekam jejak keselamatan yang baik. Hindari arung jeram saat musim hujan lebat karena debit air meningkat drastis.',
      openingHours: '08.00 - 15.00 WITA (keberangkatan terakhir)',
      ticketPrice: 'Rp 350.000 - Rp 500.000 per orang (termasuk makan siang)',
      latitude: -8.4892,
      longitude: 115.2441,
      imagePath: 'assets/images/destinations/ayung/ayung.jpg',
      galleryImages: [
        'assets/images/destinations/ayung/ayung_1.jpg',
        'assets/images/destinations/ayung/ayung_2.jpg',
        'assets/images/destinations/ayung/ayung_3.jpg',
      ],
      highlights: [
        '9 km jalur jeram grade 2-3 yang mendebarkan',
        'Tebing hijau dan sawah terasering sepanjang jalur',
        'Ukiran relief batu kuno di dinding tebing',
        'Air terjun alami di sepanjang sungai',
        'Pemandu profesional bersertifikat internasional',
      ],
      rating: 4.7,
      reviewCount: 7650,
      isFeatured: false,
    ),
    const DestinationModel(
      id: 'dest_010',
      name: 'Pendakian Gunung Batur',
      category: 'Petualangan',
      location: 'Kintamani, Bangli',
      district: 'Kabupaten Bangli',
      shortDescription:
          'Pendakian gunung berapi aktif paling populer di Bali dengan pemandangan matahari terbit spektakuler dari puncak, danau kaldera, dan panorama pulau yang memukau.',
      fullDescription:
          'Gunung Batur adalah gunung berapi aktif dengan ketinggian 1.717 meter di atas permukaan laut yang terletak di tengah kaldera raksasa di Kintamani, Bali. Pendakian Gunung Batur merupakan salah satu aktivitas petualangan paling populer di Bali, terutama untuk menyaksikan matahari terbit dari puncak yang menjadi pengalaman yang tidak terlupakan. Jalur pendakian standar dimulai dari Desa Toya Bungkah di tepi Danau Batur, dengan waktu pendakian sekitar 2 jam untuk naik dan 1,5 jam untuk turun. Dari puncak, pendaki dapat menyaksikan pemandangan 360 derajat yang menakjubkan: Danau Batur yang biru berkilau di bawah kaldera, Gunung Abang di timur, Gunung Agung yang megah di kejauhan, dan panorama seluruh pulau Bali hingga ke pantai selatan. Di sekitar kawah aktif, terdapat fumarol yang mengeluarkan uap panas dan aroma belerang, mengingatkan pendaki bahwa gunung ini masih sangat aktif secara vulkanik. Uniknya, pendaki bisa memasak telur dan jagung menggunakan panas bumi di sekitar kawah.',
      history:
          'Gunung Batur dan Danau Batur merupakan sisa dari letusan super dahsyat yang terjadi sekitar 29.000 tahun lalu, membentuk kaldera raksasa berdiameter sekitar 13,8 kilometer. Dalam catatan sejarah modern, Gunung Batur telah meletus lebih dari 20 kali sejak tahun 1800-an, dengan letusan besar terakhir terjadi pada tahun 1963 yang bersamaan dengan meletusnya Gunung Agung. Pada tahun 2012, Geopark Batur yang mencakup kawasan Gunung Batur dan Danau Batur mendapat pengakuan dari UNESCO sebagai Global Geopark, mengakui nilai geologi dan warisan alam kawasan ini yang luar biasa. Masyarakat di sekitar Gunung Batur, khususnya di Desa Trunyan, memiliki tradisi unik pemakaman "Mepasah" di mana jenazah hanya diletakkan di bawah pohon Taru Menyan tanpa dikubur.',
      tips:
          'Mulai pendakian sekitar pukul 04:00 dini hari untuk tiba di puncak saat matahari terbit. Wajib menggunakan pemandu lokal yang tergabung dalam HPPGB (asosiasi pemandu resmi). Kenakan jaket tebal karena suhu puncak bisa turun hingga 10 derajat Celsius. Bawa senter dan baterai cadangan karena pendakian dilakukan dalam gelap.',
      openingHours: 'Pendakian: 02.00 - 12.00 WITA (terbaik dini hari)',
      ticketPrice: 'Paket dengan pemandu: Rp 300.000 - Rp 450.000 per orang',
      latitude: -8.2420,
      longitude: 115.3750,
      imagePath: 'assets/images/destinations/batur/batur.jpg',
      galleryImages: [
        'assets/images/destinations/batur/batur_1.jpg',
        'assets/images/destinations/batur/batur_2.jpg',
        'assets/images/destinations/batur/batur_3.jpg',
      ],
      highlights: [
        'Sunrise spektakuler dari puncak 1.717 mdpl',
        'Pemandangan Danau Batur dari kaldera',
        'Memasak telur di kawah panas bumi',
        'UNESCO Global Geopark sejak 2012',
        'Panorama 360 derajat seluruh Pulau Bali',
      ],
      rating: 4.8,
      reviewCount: 11230,
      isFeatured: false,
    ),
  ];

  List<DestinationModel> getAllDestinations() => _destinations;

  List<DestinationModel> getFeaturedDestinations() =>
      _destinations.where((d) => d.isFeatured).toList();

  List<DestinationModel> getDestinationsByCategory(String category) {
    if (category == 'Semua') return _destinations;
    return _destinations.where((d) => d.category == category).toList();
  }

  List<DestinationModel> searchDestinations(String query) {
    final lowerQuery = query.toLowerCase();
    return _destinations.where((d) {
      return d.name.toLowerCase().contains(lowerQuery) ||
          d.location.toLowerCase().contains(lowerQuery) ||
          d.category.toLowerCase().contains(lowerQuery) ||
          d.shortDescription.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  DestinationModel? getDestinationById(String id) {
    try {
      return _destinations.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }
}
