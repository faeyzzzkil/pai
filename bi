```html
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Kuis Interaktif PSAS Bahasa Indonesia (30 Soal Cerita / TKA)</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
  <style>
    body {
      font-family: 'Inter', sans-serif;
    }
    .custom-scrollbar::-webkit-scrollbar {
      width: 6px;
      height: 6px;
    }
    .custom-scrollbar::-webkit-scrollbar-thumb {
      background: #cbd5e1;
      border-radius: 9999px;
    }
    .custom-scrollbar::-webkit-scrollbar-track {
      background: transparent;
    }
  </style>
</head>
<body class="bg-slate-50 text-slate-800 min-h-screen antialiased selection:bg-sky-200 selection:text-sky-950">
  <!-- Modal Konfirmasi Reset -->
  <div id="resetModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-900/50 backdrop-blur-xs p-4">
    <div class="bg-white rounded-2xl max-w-md w-full p-6 shadow-xl border border-slate-200">
      <h3 class="text-lg font-bold text-slate-900">Ulangi Kuis dari Awal?</h3>
      <p class="mt-2 text-sm text-slate-600 leading-relaxed">
        Semua jawaban, progres pengerjaan, dan perolehan skor Anda saat ini akan dihapus dan dikembalikan ke kondisi awal.
      </p>
      <div class="mt-6 flex items-center justify-end gap-3">
        <button id="cancelResetBtn" type="button" class="px-4 py-2.5 rounded-xl text-sm font-semibold text-slate-700 bg-slate-100 hover:bg-slate-200 transition cursor-pointer">
          Batal
        </button>
        <button id="confirmResetBtn" type="button" class="px-4 py-2.5 rounded-xl text-sm font-semibold text-white bg-rose-600 hover:bg-rose-700 transition cursor-pointer">
          Ya, Reset Kuis
        </button>
      </div>
    </div>
  </div>

  <!-- Header Utama -->
  <header class="bg-gradient-to-r from-sky-900 via-blue-800 to-indigo-900 text-white shadow-md">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-4">
        <div>
          <div class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-white/15 text-sky-50 text-xs font-semibold tracking-wide mb-2">
            <span>PSAS BAHASA INDONESIA • SOAL CERITA / MODEL TKA • 30 SOAL</span>
          </div>
          <h1 class="text-2xl sm:text-3xl font-extrabold tracking-tight">
            Latihan Soal PSAS Bahasa Indonesia — 30 Soal Cerita
          </h1>
          <p class="mt-1 text-sm sm:text-base text-sky-100 max-w-3xl">
            Teks LHO, Teks Anekdot, Teks Hikayat, Kalimat Simpleks &amp; Kompleks, Konjungsi, serta Verba &amp; Nomina: 20 Pilihan Ganda, 5 PG Kompleks, dan 5 Benar/Salah.
          </p>
        </div>

        <!-- Ringkasan Skor & Tombol Reset -->
        <div class="flex flex-wrap items-center gap-3 sm:gap-4 bg-white/10 backdrop-blur-xs border border-white/15 rounded-2xl p-3.5 sm:p-4">
          <div class="text-center px-2">
            <div class="text-xs uppercase tracking-wider text-sky-100 font-medium">Skor</div>
            <div id="scoreDisplay" class="text-2xl font-extrabold text-white">0 <span class="text-sm font-semibold text-sky-200">/ 30</span></div>
          </div>
          <div class="h-9 w-px bg-white/20 hidden sm:block"></div>
          <div class="text-center px-2">
            <div class="text-xs uppercase tracking-wider text-sky-100 font-medium">Terjawab</div>
            <div id="answeredDisplay" class="text-2xl font-extrabold text-white">0 <span class="text-sm font-semibold text-sky-200">/ 30</span></div>
          </div>
          <button id="openResetBtn" type="button" class="ml-auto sm:ml-2 px-4 py-2.5 rounded-xl bg-white text-sky-950 hover:bg-sky-50 font-semibold text-sm shadow-xs transition flex items-center gap-2 cursor-pointer">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
            </svg>
            <span>Reset / Ulangi</span>
          </button>
        </div>
      </div>

      <!-- Progress Bar -->
      <div class="mt-5">
        <div class="flex items-center justify-between text-xs text-sky-100 mb-1.5">
          <span id="progressLabel">Progres Pengerjaan: 0%</span>
          <span id="accuracyLabel">Akurasi Jawaban: 0%</span>
        </div>
        <div class="w-full h-2.5 bg-sky-950/40 rounded-full overflow-hidden">
          <div id="progressBar" class="h-full bg-amber-300 rounded-full transition-all duration-300" style="width: 0%"></div>
        </div>
      </div>
    </div>
  </header>

  <!-- Konten Utama -->
  <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8">
    <!-- Filter Bentuk Soal & Materi -->
    <section class="bg-white rounded-2xl border border-slate-200/90 shadow-xs p-4 sm:p-5 mb-6">
      <div class="flex flex-col gap-4">
        <div>
          <div class="text-xs font-bold uppercase tracking-wider text-slate-500 mb-2">Filter Bentuk Soal</div>
          <div id="typeFilterGroup" class="flex flex-wrap gap-2">
            <button type="button" data-type="ALL" class="type-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-sky-800 text-white shadow-xs transition cursor-pointer">
              Semua Soal (1–30)
            </button>
            <button type="button" data-type="PG" class="type-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition cursor-pointer">
              Pilihan Ganda (1–20)
            </button>
            <button type="button" data-type="PGK" class="type-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition cursor-pointer">
              PG Kompleks (21–25)
            </button>
            <button type="button" data-type="BS" class="type-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition cursor-pointer">
              Benar / Salah (26–30)
            </button>
          </div>
        </div>

        <div class="border-t border-slate-100 pt-3.5">
          <div class="text-xs font-bold uppercase tracking-wider text-slate-500 mb-2">Filter Kisi-Kisi Materi</div>
          <div id="topicFilterGroup" class="flex flex-wrap gap-2">
            <button type="button" data-topic="ALL" class="topic-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-indigo-800 text-white shadow-xs transition cursor-pointer">
              Semua Materi
            </button>
            <button type="button" data-topic="LHO" class="topic-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition cursor-pointer">
              Teks LHO
            </button>
            <button type="button" data-topic="ANEKDOT" class="topic-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition cursor-pointer">
              Teks Anekdot
            </button>
            <button type="button" data-topic="HIKAYAT" class="topic-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition cursor-pointer">
              Teks Hikayat
            </button>
            <button type="button" data-topic="KALIMAT_KATA" class="topic-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition cursor-pointer">
              Kalimat, Konjungsi, Verba &amp; Nomina
            </button>
          </div>
        </div>
      </div>
    </section>

    <!-- Grid Layout: Navigasi Nomor Soal + Area Soal Aktif -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
      <!-- Panel Navigasi Nomor Soal -->
      <aside class="lg:col-span-4 bg-white rounded-2xl border border-slate-200/90 shadow-xs p-4 sm:p-5 lg:sticky lg:top-5">
        <div class="flex items-center justify-between mb-3">
          <h2 class="text-sm font-bold uppercase tracking-wider text-slate-700">Navigasi Nomor Soal</h2>
          <span id="visibleCountLabel" class="text-xs font-semibold text-sky-800 bg-sky-50 px-2.5 py-1 rounded-full">
            30 Soal Tampil
          </span>
        </div>

        <div id="questionNavGrid" class="grid grid-cols-6 sm:grid-cols-10 lg:grid-cols-5 gap-2 max-h-72 lg:max-h-[420px] overflow-y-auto custom-scrollbar p-0.5">
        </div>

        <!-- Legenda Status -->
        <div class="mt-4 pt-3.5 border-t border-slate-100 grid grid-cols-2 gap-2 text-xs text-slate-600">
          <div class="flex items-center gap-2">
            <span class="w-3.5 h-3.5 rounded-md bg-emerald-600 inline-block shrink-0"></span>
            <span>Jawaban Benar</span>
          </div>
          <div class="flex items-center gap-2">
            <span class="w-3.5 h-3.5 rounded-md bg-rose-500 inline-block shrink-0"></span>
            <span>Jawaban Kurang Tepat</span>
          </div>
          <div class="flex items-center gap-2">
            <span class="w-3.5 h-3.5 rounded-md bg-slate-100 border border-slate-300 inline-block shrink-0"></span>
            <span>Belum Dijawab</span>
          </div>
          <div class="flex items-center gap-2">
            <span class="w-3.5 h-3.5 rounded-md ring-2 ring-amber-400 bg-amber-50 inline-block shrink-0"></span>
            <span>Sedang Dibuka</span>
          </div>
        </div>
      </aside>

      <!-- Area Soal Aktif -->
      <section class="lg:col-span-8 space-y-5">
        <div id="questionContainer" class="bg-white rounded-2xl border border-slate-200/90 shadow-xs p-5 sm:p-7">
        </div>

        <!-- Tombol Sebelumnya / Selanjutnya -->
        <div class="flex items-center justify-between gap-3">
          <button id="prevQuestionBtn" type="button" class="px-4 sm:px-5 py-3 rounded-xl bg-white border border-slate-300 hover:bg-slate-50 text-slate-700 font-semibold text-sm shadow-2xs transition flex items-center gap-2 cursor-pointer disabled:opacity-40 disabled:cursor-not-allowed">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M15 19l-7-7 7-7" />
            </svg>
            <span>Soal Sebelumnya</span>
          </button>

          <button id="nextQuestionBtn" type="button" class="px-4 sm:px-5 py-3 rounded-xl bg-sky-800 hover:bg-sky-900 text-white font-semibold text-sm shadow-xs transition flex items-center gap-2 cursor-pointer disabled:opacity-40 disabled:cursor-not-allowed">
            <span>Soal Berikutnya</span>
            <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7" />
            </svg>
          </button>
        </div>

        <!-- Kartu Rekap Akhir -->
        <div id="finalSummaryCard" class="hidden bg-gradient-to-br from-sky-50 via-white to-indigo-50 border border-sky-200 rounded-2xl p-6 shadow-xs">
          <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
            <div>
              <span class="inline-block text-xs font-bold uppercase tracking-wider text-sky-800 bg-sky-100 px-3 py-1 rounded-full">
                Rekap Hasil Latihan PSAS Bahasa Indonesia
              </span>
              <h3 class="text-xl font-extrabold text-slate-900 mt-2">
                Seluruh 30 Soal Cerita Telah Selesai Dikerjakan!
              </h3>
              <p id="finalDesc" class="text-sm text-slate-600 mt-1"></p>
            </div>
            <button id="reviewFirstBtn" type="button" class="px-4 py-2.5 rounded-xl bg-sky-800 hover:bg-sky-900 text-white text-sm font-semibold transition shrink-0 cursor-pointer">
              Tinjau Ulang dari No. 1
            </button>
          </div>
        </div>
      </section>
    </div>
  </main>

  <script>
    // 30 Soal Cerita Panjang (Model TKA) sesuai 16 kisi-kisi PSAS:
    // 20 Pilihan Ganda (1-20), 5 PG Kompleks (21-25), 5 Benar/Salah (26-30)
    const QUESTIONS = [
      // PILIHAN GANDA BIASA (No. 1-20)
      {
        id: 1,
        topic: "LHO",
        topicLabel: "Kisi-Kisi • Teks LHO (Pengertian, Ciri, Struktur)",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "1. Teks laporan hasil observasi (pengertian, ciri-ciri, dan struktur)",
        question: "Selama akhir pekan, Rina mengamati taman kota yang baru direvitalisasi lalu menulis laporan. Pada paragraf pertama ia menulis: 'Taman kota merupakan ruang terbuka hijau di kawasan perkotaan yang berfungsi sebagai tempat rekreasi, interaksi sosial, dan penyerap polusi udara. Ruang terbuka hijau ini terbagi atas area pepohonan rindang, jalur pejalan kaki, dan kolam resapan.' Berdasarkan struktur dan ciri Teks LHO, bagian tersebut tepat disebut...",
        options: [
          { key: "A", text: "Pernyataan umum, karena menyajikan definisi serta klasifikasi awal objek secara objektif" },
          { key: "B", text: "Deskripsi bagian, karena memerinci ukuran batu bata dan jenis cat pagar taman" },
          { key: "C", text: "Deskripsi manfaat, karena menilai bahwa taman kota adalah tempat paling romantis di dunia" },
          { key: "D", text: "Orientasi cerita, karena mengisahkan pertengkaran Rina dengan pengunjung taman" },
          { key: "E", text: "Koda, karena berisi keluhan pribadi Rina tentang cuaca panas saat berkunjung" }
        ],
        correct: ["A"],
        explanation: "Paragraf pembuka tersebut memberikan definisi umum ('merupakan ruang terbuka hijau...') dan klasifikasi bagian taman secara objektif, yang merupakan ciri Pernyataan Umum pada Teks LHO."
      },
      {
        id: 2,
        topic: "LHO",
        topicLabel: "Kisi-Kisi • Langkah-Langkah Observasi",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "2. Langkah-langkah observasi",
        question: "Kelompok belajar Dimas ingin membuat laporan hasil observasi mengenai pemilahan sampah di lingkungan sekolah. Sebelum turun ke lapangan, mereka menentukan fokus pengamatan pada jenis sampah organik, anorganik, dan residu, menyiapkan lembar catatan, lalu mengamati tempat sampah di setiap lorong kelas serta mencatat jumlahnya pada sore hari. Urutan kegiatan tersebut menunjukkan penerapan langkah observasi berupa...",
        options: [
          { key: "A", text: "Menetapkan objek dan aspek yang diamati, menyiapkan instrumen/catatan, lalu melaksanakan pengamatan langsung dan pencatatan fakta" },
          { key: "B", text: "Menyimpulkan hasil akhir terlebih dahulu sebelum menentukan objek maupun melakukan pengamatan" },
          { key: "C", text: "Menulis opini pribadi tentang kebiasaan siswa tanpa pernah melihat kondisi tempat sampah" },
          { key: "D", text: "Mengubah cerita fiksi menjadi laporan ilmiah tanpa proses pengumpulan data" },
          { key: "E", text: "Menyusun daftar pustaka sebelum menentukan judul dan sasaran pengamatan" }
        ],
        correct: ["A"],
        explanation: "Langkah observasi yang sistematis dimulai dari penentuan objek/aspek amatan, persiapan pencatatan, hingga pengamatan langsung dan pencatatan fakta secara runtut."
      },
      {
        id: 3,
        topic: "LHO",
        topicLabel: "Kisi-Kisi • Isi Teks Laporan Hasil Observasi",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "3. Isi teks laporan hasil observasi",
        question: "Dalam laporan hasil observasi tentang perpustakaan sekolah, tertulis paragraf berikut: 'Perpustakaan sekolah memiliki dua ruang baca berpendingin udara, rak koleksi buku fiksi dan nonfiksi, serta area diskusi kelompok. Selain itu, tersedia layanan peminjaman digital yang memudahkan siswa mengakses katalog dan membaca referensi pelajaran kapan saja.' Isi pokok dari paragraf tersebut adalah...",
        options: [
          { key: "A", text: "Fasilitas fisik dan layanan digital yang tersedia di perpustakaan sekolah untuk menunjang kebutuhan membaca serta diskusi siswa" },
          { key: "B", text: "Sejarah berdirinya perpustakaan pertama di dunia sejak zaman kuno" },
          { key: "C", text: "Pendapat pribadi penulis bahwa membaca buku cetak jauh lebih melelahkan daripada bermain gawai" },
          { key: "D", text: "Peraturan denda keterlambatan pengembalian buku bagi seluruh warga kota" },
          { key: "E", text: "Kisah petualangan tokoh utama yang menemukan buku ajaib di ruang baca" }
        ],
        correct: ["A"],
        explanation: "Isi pokok paragraf tersebut merangkum fasilitas ruang, koleksi/area diskusi, dan layanan digital perpustakaan yang diamati."
      },
      {
        id: 4,
        topic: "LHO",
        topicLabel: "Kisi-Kisi • Unsur Kebahasaan Teks LHO",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "4. Unsur kebahasaan teks laporan hasil observasi",
        question: "Pada laporan hasil observasi mengenai tanaman hidroponik, Fajar menulis kalimat: 'Hidroponik ialah metode budidaya tanaman dengan memanfaatkan air yang kaya nutrisi tanpa menggunakan media tanah, sehingga pertumbuhannya dapat dikontrol secara terukur.' Unsur kebahasaan yang menonjol pada kalimat tersebut adalah...",
        options: [
          { key: "A", text: "Penggunaan verba relasional 'ialah' untuk mendefinisikan objek serta istilah teknis seperti 'hidroponik' dan 'nutrisi'" },
          { key: "B", text: "Penggunaan kata arkais Melayu klasik seperti 'syahdan' dan 'hatta' untuk memberi kesan kuno" },
          { key: "C", text: "Penggunaan majas ironi yang memuji kegagalan panen tanaman hidroponik" },
          { key: "D", text: "Penggunaan kalimat retoris yang menyindir kelambatan pelayanan publik" },
          { key: "E", text: "Penggunaan gaya bahasa puitis yang melukiskan perasaan sedih petani" }
        ],
        correct: ["A"],
        explanation: "Teks LHO bercirikan verba relasional pendefinisi ('ialah') dan istilah teknis/ilmiah sesuai bidang yang diamati ('hidroponik', 'nutrisi')."
      },
      {
        id: 5,
        topic: "ANEKDOT",
        topicLabel: "Kisi-Kisi • Teks Anekdot (Pengertian, Ciri, Struktur)",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "5. Teks anekdot (pengertian, ciri-ciri, dan struktur)",
        question: "Di sebuah loket pelayanan perizinan, seorang warga bertanya mengapa antrean berjalan sangat lambat padahal tiga petugas duduk di depan komputer. Petugas menjawab sambil tersenyum, 'Kami sedang menguji kesabaran warga agar lulus ujian mental sebelum mengurus izin.' Cerita singkat tersebut tergolong teks anekdot karena...",
        options: [
          { key: "A", text: "Menyajikan kisah singkat bernuansa lucu yang mengandung sindiran terhadap pelayanan yang lamban" },
          { key: "B", text: "Menyajikan data statistik jumlah penduduk secara objektif tanpa unsur humor atau sindiran" },
          { key: "C", text: "Menceritakan pertarungan tokoh sakti di kerajaan klasik dengan bahasa arkais" },
          { key: "D", text: "Berupa laporan hasil percobaan kimia di laboratorium sekolah" },
          { key: "E", text: "Hanya bertujuan menyampaikan langkah-langkah teknis mengoperasikan komputer" }
        ],
        correct: ["A"],
        explanation: "Teks anekdot adalah cerita singkat yang lucu dan mengesankan sekaligus menyindir atau mengkritik suatu fenomena atau layanan."
      },
      {
        id: 6,
        topic: "ANEKDOT",
        topicLabel: "Kisi-Kisi • Menganalisis Struktur Teks Anekdot",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "6. Menganalisis struktur teks anekdot",
        question: "Bacalah penggalan cerita berikut: 'Pada hari Senin pagi, antrean di kantin sekolah memanjang hingga ke depan ruang kelas. Seorang siswa bertanya kepada penjaga kantin, \"Bu, apakah antrean ini antrean membeli sarapan atau antrean warisan?\" Penjaga kantin tertawa lalu segera membuka loket kedua agar antrean terurai.' Bagian tanggapan penjaga kantin yang membuka loket kedua merupakan bagian...",
        options: [
          { key: "A", text: "Reaksi, karena memperlihatkan respons atau tindakan tokoh setelah menghadapi situasi pada bagian krisis" },
          { key: "B", text: "Abstraksi, karena berada di akhir cerita sebagai ringkasan moral" },
          { key: "C", text: "Deskripsi bagian, karena memerinci harga setiap makanan di kantin" },
          { key: "D", text: "Pernyataan umum, karena mengklasifikasikan jenis-jenis jajanan sekolah" },
          { key: "E", text: "Komplikasi dongeng, karena melibatkan kekuatan supranatural" }
        ],
        correct: ["A"],
        explanation: "Setelah muncul pertanyaan menyindir/janggal (krisis), tindakan penjaga kantin menanggapi dan membuka loket kedua merupakan bagian reaksi."
      },
      {
        id: 7,
        topic: "ANEKDOT",
        topicLabel: "Kisi-Kisi • Menganalisis Kelucuan Teks Anekdot",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "7. Menganalisis kelucuan teks anekdot",
        question: "Ketika seorang siswa terlambat masuk kelas dan ditanya guru, 'Mengapa kamu baru datang jam delapan?', siswa itu menjawab polos, 'Karena jam dinding di rumah saya sedang melatih jalan santai, Pak, supaya tidak tergesa-gesa.' Unsur kelucuan pada anekdot tersebut terletak pada...",
        options: [
          { key: "A", text: "Alasan tidak masuk akal dan jenaka yang mengumpamakan jam dinding seolah-olah sedang berolahraga santai" },
          { key: "B", text: "Penjelasan ilmiah mengenai cara kerja baterai jam dinding analog" },
          { key: "C", text: "Teguran keras guru yang menjatuhkan hukuman fisik kepada siswa" },
          { key: "D", text: "Laporan jadwal pelajaran harian dari hari Senin sampai Jumat" },
          { key: "E", text: "Kutipan kisah raja dan permaisuri dari zaman kerajaan lama" }
        ],
        correct: ["A"],
        explanation: "Kelucuannya muncul dari jawaban nyeleneh siswa yang mengumpamakan jam melambat sebagai 'latihan jalan santai' untuk menutupi keterlambatan."
      },
      {
        id: 8,
        topic: "ANEKDOT",
        topicLabel: "Kisi-Kisi • Menganalisis Sindiran Teks Anekdot",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "8. Menganalisis sindiran teks anekdot",
        question: "Dalam rapat OSIS, sebuah program kerja yang sudah dirancang sejak awal bulan ternyata belum dijalankan sama sekali menjelang hari pelaksanaan. Melihat hal itu, Bayu berkata, 'Hebat sekali perencanaan kita, saking matangnya sampai tidak berani disentuh sedikit pun.' Sindiran yang terkandung dalam ucapan Bayu adalah...",
        options: [
          { key: "A", text: "Menyindir secara ironis anggota yang menunda pelaksanaan program dengan menyebut penundaan itu sebagai 'perencanaan yang sangat matang'" },
          { key: "B", text: "Memuji secara tulus bahwa program kerja tersebut sudah selesai seratus persen" },
          { key: "C", text: "Memberikan informasi jadwal rapat berikutnya kepada seluruh peserta" },
          { key: "D", text: "Menjelaskan cara menghitung anggaran dana kegiatan sekolah" },
          { key: "E", text: "Mengisahkan legenda asal-usul organisasi siswa di sekolah" }
        ],
        correct: ["A"],
        explanation: "Bayu menyindir dengan nada ironi: memuji 'kematangan' rencana padahal kenyataannya program justru mandek karena tidak dikerjakan."
      },
      {
        id: 9,
        topic: "ANEKDOT",
        topicLabel: "Kisi-Kisi • Menganalisis Kritik Teks Anekdot",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "9. Menganalisis kritik teks anekdot",
        question: "Sebuah anekdot mengisahkan spanduk besar bertuliskan 'Dilarang Membuang Sampah Sembarangan' yang dipasang tepat di atas tumpukan sampah plastik di pinggir jalan, lalu seorang warga berkomentar, 'Spanduknya sudah gagah, tinggal sampahnya saja yang diberi panggung kehormatan.' Kritik utama dalam teks anekdot tersebut ditujukan kepada...",
        options: [
          { key: "A", text: "Kebiasaan memasang imbauan atau aturan tanpa diikuti kesadaran dan tindakan nyata menjaga kebersihan lingkungan" },
          { key: "B", text: "Mahalnya biaya cetak spanduk kain untuk kegiatan sosial warga" },
          { key: "C", text: "Larangan bagi warga untuk berjalan kaki di tepi jalan raya" },
          { key: "D", text: "Kurangnya jenis huruf dekoratif pada papan pengumuman umum" },
          { key: "E", text: "Kewajiban petugas kebersihan untuk membaca spanduk setiap pagi" }
        ],
        correct: ["A"],
        explanation: "Kritik pada anekdot tersebut menyoroti kontradiksi antara papan larangan/imbauan dan perilaku nyata membuang sampah sembarangan."
      },
      {
        id: 10,
        topic: "HIKAYAT",
        topicLabel: "Kisi-Kisi • Teks Hikayat (Pengertian, Ciri, Struktur)",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "10. Teks hikayat (pengertian, ciri-ciri, dan struktur)",
        question: "Bacalah kutipan berikut: 'Alkisah, di sebuah negeri yang makmur, bertahtalah seorang sultan yang bijaksana. Pada suatu ketika, datanglah seekor burung garuda raksasa yang membawa kabar tentang mata air ajaib di puncak gunung untuk menyembuhkan permaisuri yang sedang sakit.' Berdasarkan ciri dan isinya, kutipan tersebut merupakan bagian dari...",
        options: [
          { key: "A", text: "Teks hikayat, karena berlatar kerajaan klasik, menggunakan kata arkais ('alkisah'), dan memuat unsur keajaiban/kemustahilan" },
          { key: "B", text: "Teks laporan hasil observasi, karena menyajikan klasifikasi ilmiah burung di pegunungan" },
          { key: "C", text: "Teks anekdot, karena berisi sindiran lucu terhadap layanan kesehatan modern" },
          { key: "D", text: "Berita aktual harian, karena melaporkan peristiwa faktual yang baru terjadi kemarin" },
          { key: "E", text: "Petunjuk penggunaan obat, karena memuat dosis dan aturan pakai bagi pasien" }
        ],
        correct: ["A"],
        explanation: "Latar kerajaan, kata arkais 'alkisah', serta keajaiban 'mata air ajaib' dan burung raksasa merupakan ciri khas teks hikayat."
      },
      {
        id: 11,
        topic: "HIKAYAT",
        topicLabel: "Kisi-Kisi • Menentukan Makna Teks Hikayat",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "11. Menentukan makna teks hikayat",
        question: "Dalam sebuah hikayat, seorang pangeran memilih melepaskan kemewahan istana dan menolong warga miskin yang tertimpa bencana meskipun ia sendiri sedang kekurangan perbekalan. Ketika ditanya alasannya, ia menjawab bahwa harta yang dibagikan untuk kebaikan akan selalu membawa keberkahan. Makna atau amanat yang terkandung dalam cerita tersebut adalah...",
        options: [
          { key: "A", text: "Kepedulian, keikhlasan berbagi, dan mengutamakan pertolongan kepada sesama jauh lebih bernilai daripada sekadar mengejar kemewahan" },
          { key: "B", text: "Kekuasaan dan kemewahan istana harus dipertahankan dengan mengabaikan penderitaan rakyat" },
          { key: "C", text: "Seseorang sebaiknya tidak membantu orang lain sebelum memiliki kekayaan yang berlimpah" },
          { key: "D", text: "Menghindari masalah lebih baik daripada berusaha menolong sesama yang kesulitan" },
          { key: "E", text: "Kemiskinan merupakan hal yang harus dibanggakan agar tidak perlu bekerja keras" }
        ],
        correct: ["A"],
        explanation: "Tindakan tokoh menolong warga yang kesulitan dengan ikhlas menegaskan makna moral dan sosial tentang empati serta berbagi kepada sesama."
      },
      {
        id: 12,
        topic: "HIKAYAT",
        topicLabel: "Kisi-Kisi • Menentukan Penokohan",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "12. Menentukan penokohan",
        question: "Dalam kutipan hikayat, tokoh Patih Gajah Mada digambarkan tidak pernah mengambil keuntungan pribadi dari hasil rampasan perang, selalu mendengarkan pertimbangan para prajurit sebelum mengatur strategi, dan tegas menegakkan aturan tanpa pandang bulu. Penokohan tokoh tersebut menggambarkan karakter yang...",
        options: [
          { key: "A", text: "Jujur, bijaksana, adil, dan bertanggung jawab" },
          { key: "B", text: "Serakah, sewenang-wenang, dan mudah putus asa" },
          { key: "C", text: "Pengecut, sombong, dan mengabaikan aturan" },
          { key: "D", text: "Pendendam, pemalas, dan tidak mau bekerja sama" },
          { key: "E", text: "Ceroboh, tidak jujur, dan mementingkan diri sendiri" }
        ],
        correct: ["A"],
        explanation: "Tidak mengambil hak/keuntungan pribadi menunjukkan kejujuran, mendengarkan pertimbangan menunjukkan kebijaksanaan, dan tegas tanpa pandang bulu menunjukkan keadilan."
      },
      {
        id: 13,
        topic: "HIKAYAT",
        topicLabel: "Kisi-Kisi • Menentukan Informasi Penting",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "13. Menentukan informasi penting",
        question: "Bacalah kutipan berikut: 'Setelah melalui perjalanan panjang melintasi hutan lebat dan badai di lautan, Syahperi akhirnya menemukan pulau tempat tinggal ayahnya yang telah lama terpisah. Keduanya berpelukan haru lalu bersama-sama kembali ke negeri asal untuk membangun kehidupan yang rukun.' Informasi penting yang terdapat dalam kutipan tersebut adalah...",
        options: [
          { key: "A", text: "Syahperi berhasil menemukan ayahnya setelah menempuh perjalanan berat, lalu keduanya pulang untuk hidup rukun" },
          { key: "B", text: "Syahperi gagal berlayar karena kapalnya hancur dan ia memutuskan tinggal selamanya di pulau kosong" },
          { key: "C", text: "Ayah Syahperi menolak pulang ke negeri asal karena berselisih paham dengan penduduk setempat" },
          { key: "D", text: "Perjalanan Syahperi berlangsung sangat singkat tanpa rintangan hutan maupun badai laut" },
          { key: "E", text: "Syahperi menjadi raja setelah mengalahkan naga penjaga gunung berapi" }
        ],
        correct: ["A"],
        explanation: "Informasi penting merangkum inti peristiwa: Syahperi menemukan ayahnya setelah perjalanan sulit dan keduanya kembali untuk hidup rukun."
      },
      {
        id: 14,
        topic: "KALIMAT_KATA",
        topicLabel: "Kisi-Kisi • Kalimat Simpleks Kompleks",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "14. Kalimat simpleks kompleks",
        question: "Perhatikan tiga kalimat berikut: (1) Peneliti mencatat suhu air sungai setiap pagi. (2) Nelayan melaut pada malam hari, sedangkan pedagang menyiapkan lapak di pasar pada subuh hari. (3) Warga menanam pohon di bantaran sungai agar tanah tidak mudah longsor. Pernyataan yang tepat mengenai jenis kalimat tersebut adalah...",
        options: [
          { key: "A", text: "Kalimat (1) adalah kalimat simpleks (satu klausa), kalimat (2) kompleks setara, dan kalimat (3) kompleks bertingkat" },
          { key: "B", text: "Kalimat (1) adalah kalimat kompleks bertingkat, sedangkan kalimat (2) dan (3) adalah kalimat simpleks" },
          { key: "C", text: "Ketiga kalimat tersebut seluruhnya merupakan kalimat simpleks karena tidak memiliki predikat" },
          { key: "D", text: "Kalimat (2) adalah kalimat simpleks, sedangkan kalimat (1) adalah kalimat kompleks setara" },
          { key: "E", text: "Ketiga kalimat tersebut seluruhnya adalah kalimat kompleks setara pertentangan" }
        ],
        correct: ["A"],
        explanation: "Kalimat (1) memiliki satu klausa (simpleks), kalimat (2) memiliki dua klausa setara dengan 'sedangkan', dan kalimat (3) memiliki induk serta anak kalimat tujuan dengan 'agar'."
      },
      {
        id: 15,
        topic: "KALIMAT_KATA",
        topicLabel: "Kisi-Kisi • Konjungsi (Kata Hubung)",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "15. Konjungsi (kata hubung)",
        question: "Dalam teks cerita, tertulis kalimat: 'Rani tetap berlatih gitar setiap sore meskipun jari tangannya terasa pegal setelah berlatih selama dua jam.' Kata hubung (konjungsi) 'meskipun' pada kalimat tersebut berfungsi menghubungkan klausa dengan makna...",
        options: [
          { key: "A", text: "Konsesif/perlawanan, yaitu menyatakan keadaan yang tidak menghalangi terjadinya peristiwa utama" },
          { key: "B", text: "Pilihan, yaitu menawarkan dua alternatif yang salah satunya harus dipilih" },
          { key: "C", text: "Perbandingan kesamaan, yaitu menyamakan dua benda yang memiliki bentuk identik" },
          { key: "D", text: "Penegasan urutan abjad dalam daftar pustaka laporan" },
          { key: "E", text: "Sapaan langsung kepada lawan bicara dalam dialog" }
        ],
        correct: ["A"],
        explanation: "Konjungsi 'meskipun' menandai hubungan konsesif: meskipun jari pegal, Rani tetap berlatih gitar."
      },
      {
        id: 16,
        topic: "KALIMAT_KATA",
        topicLabel: "Kisi-Kisi • Verba dan Nomina",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "16. Verba dan nomina",
        question: "Bacalah kalimat berikut: 'Pengamatan terhadap pertumbuhan bibit cabai dilakukan oleh siswa di rumah kaca setiap hari.' Pasangan kata yang berturut-turut merupakan nomina (kata benda) dan verba (kata kerja) pada kalimat tersebut adalah...",
        options: [
          { key: "A", text: "'Pengamatan' (nomina) dan 'dilakukan' (verba)" },
          { key: "B", text: "'Dilakukan' (nomina) dan 'siswa' (verba)" },
          { key: "C", text: "'Pertumbuhan' (verba) dan 'rumah kaca' (verba)" },
          { key: "D", text: "'Setiap' (nomina) dan 'hari' (verba)" },
          { key: "E", text: "'Terhadap' (nomina) dan 'di' (verba)" }
        ],
        correct: ["A"],
        explanation: "'Pengamatan' adalah nomina (hasil/proses yang dibendakan), sedangkan 'dilakukan' adalah verba pasif yang menyatakan tindakan/proses kerja."
      },
      {
        id: 17,
        topic: "LHO",
        topicLabel: "Kisi-Kisi • Teks LHO (Pengertian, Ciri, Struktur)",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "1. Teks laporan hasil observasi (pengertian, ciri-ciri, dan struktur)",
        question: "Di akhir laporan hasil observasi tentang bank sampah sekolah, Dika menulis: 'Keberadaan bank sampah membantu mengurangi volume limbah plastik di lingkungan sekolah sekaligus melatih siswa mengelola sampah bernilai ekonomis.' Dalam struktur Teks LHO, bagian tersebut termasuk...",
        options: [
          { key: "A", text: "Deskripsi manfaat, karena menjelaskan kegunaan dan dampak positif objek yang diamati" },
          { key: "B", text: "Pernyataan umum, karena memperkenalkan nama bank sampah di awal paragraf pertama" },
          { key: "C", text: "Krisis anekdot, karena menyindir siswa yang membuang sampah sembarangan" },
          { key: "D", text: "Orientasi hikayat, karena mengisahkan kehidupan keluarga kerajaan" },
          { key: "E", text: "Dialog drama, karena berisi percakapan antartokoh di atas panggung" }
        ],
        correct: ["A"],
        explanation: "Bagian yang menguraikan fungsi, kegunaan, atau manfaat objek bagi kehidupan/lingkungan merupakan Deskripsi Manfaat pada Teks LHO."
      },
      {
        id: 18,
        topic: "HIKAYAT",
        topicLabel: "Kisi-Kisi • Menentukan Penokohan",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "12. Menentukan penokohan",
        question: "Dalam sebuah hikayat, tokoh Saudagar Muda bersikap angkuh ketika dagangannya laris manis, menghina pedagang kecil yang barangnya belum terjual, dan enggan membantu tetangganya saat kebanjiran. Watak tokoh Saudagar Muda tersebut adalah...",
        options: [
          { key: "A", text: "Sombong, merendahkan orang lain, dan tidak peduli terhadap sesama" },
          { key: "B", text: "Rendah hati, dermawan, dan suka menolong" },
          { key: "C", text: "Bijaksana, sabar, dan pemaaf" },
          { key: "D", text: "Berani, jujur, dan adil" },
          { key: "E", text: "Tekun, teliti, dan amanah" }
        ],
        correct: ["A"],
        explanation: "Sikap angkuh, menghina pedagang kecil, dan tidak mau membantu tetangga menunjukkan penokohan yang sombong serta kurang peduli."
      },
      {
        id: 19,
        topic: "KALIMAT_KATA",
        topicLabel: "Kisi-Kisi • Konjungsi (Kata Hubung)",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "15. Konjungsi (kata hubung)",
        question: "Perhatikan kalimat berikut: 'Pertama, siapkan wadah bersih; kemudian, masukkan air dan pupuk cair sesuai takaran; akhirnya, letakkan tanaman di tempat yang terkena cahaya matahari pagi.' Kata 'kemudian' dan 'akhirnya' pada kalimat tersebut merupakan konjungsi yang menyatakan...",
        options: [
          { key: "A", text: "Urutan waktu / tahapan peristiwa secara beruntun" },
          { key: "B", text: "Pertentangan dua hal yang saling bertolak belakang" },
          { key: "C", text: "Pengandaian syarat yang belum tentu terjadi" },
          { key: "D", text: "Perbandingan kemiripan sifat dua benda" },
          { key: "E", text: "Pengecualian dari aturan yang berlaku" }
        ],
        correct: ["A"],
        explanation: "Kata 'kemudian' dan 'akhirnya' berfungsi menghubungkan urutan waktu atau langkah/tahapan kejadian secara kronologis."
      },
      {
        id: 20,
        topic: "KALIMAT_KATA",
        topicLabel: "Kisi-Kisi • Verba dan Nomina",
        type: "PG",
        typeLabel: "Pilihan Ganda",
        indicator: "16. Verba dan nomina",
        question: "Dalam kalimat 'Pustakawan menata buku referensi di rak sebelum siswa membaca materi pelajaran', kata yang termasuk verba (kata kerja) tindakan adalah...",
        options: [
          { key: "A", text: "'Menata' dan 'membaca'" },
          { key: "B", text: "'Pustakawan' dan 'rak'" },
          { key: "C", text: "'Buku' dan 'siswa'" },
          { key: "D", text: "'Materi' dan 'pelajaran'" },
          { key: "E", text: "'Sebelum' dan 'di'" }
        ],
        correct: ["A"],
        explanation: "'Menata' dan 'membaca' menyatakan perbuatan/tindakan yang dilakukan subjek, sehingga merupakan verba; sedangkan 'pustakawan', 'rak', 'buku', 'siswa', 'materi', dan 'pelajaran' adalah nomina."
      },

      // PILIHAN GANDA KOMPLEKS (No. 21-25, >1 jawaban benar)
      {
        id: 21,
        topic: "LHO",
        topicLabel: "Kisi-Kisi • Teks LHO (Ciri, Langkah & Kebahasaan)",
        type: "PGK",
        typeLabel: "PG Kompleks (>1 Jawaban)",
        indicator: "1, 2, 3 & 4. Teks LHO & Unsur Kebahasaannya",
        question: "Salsa melakukan observasi tentang ekosistem terumbu karang buatan di pesisir desa lalu menyusun laporan. Pilihlah SEMUA pernyataan yang tepat mengenai Teks LHO berdasarkan kegiatan salsa tersebut! (Dapat memilih lebih dari 1 opsi)",
        options: [
          { key: "A", text: "Laporan disusun berdasarkan fakta pengamatan secara objektif tanpa mencampur opini pribadi" },
          { key: "B", text: "Strukturnya mencakup pernyataan umum/klasifikasi, deskripsi bagian, dan deskripsi manfaat" },
          { key: "C", text: "Memanfaatkan verba relasional (seperti 'merupakan' atau 'adalah') dan istilah teknis sesuai topik" },
          { key: "D", text: "Wajib berisi lelucon menyindir pejabat serta kisah kesaktian tokoh kerajaan" }
        ],
        correct: ["A", "B", "C"],
        explanation: "Teks LHO bersifat objektif dan faktual (A), berstruktur pernyataan umum, deskripsi bagian, dan manfaat (B), serta menggunakan verba relasional dan istilah teknis (C)."
      },
      {
        id: 22,
        topic: "ANEKDOT",
        topicLabel: "Kisi-Kisi • Teks Anekdot (Struktur, Kelucuan, Sindiran & Kritik)",
        type: "PGK",
        typeLabel: "PG Kompleks (>1 Jawaban)",
        indicator: "5, 6, 7, 8 & 9. Menganalisis Teks Anekdot",
        question: "Sebuah teks anekdot menceritakan antrean loket tiket yang tidak kunjung bergerak karena petugas sibuk mengobrol, lalu seorang penumpang berkomentar dengan sindiran lucu dan menyadarkan petugas tersebut. Pilihlah SEMUA pernyataan yang tepat tentang teks anekdot tersebut! (Dapat memilih lebih dari 1 opsi)",
        options: [
          { key: "A", text: "Memiliki bagian krisis yang memuat kejanggalan atau masalah utama pemicu kelucuan dan sindiran" },
          { key: "B", text: "Mengandung kelucuan sekaligus sindiran/kritik terhadap pelayanan yang mengabaikan pengguna jasa" },
          { key: "C", text: "Memiliki bagian reaksi yang menunjukkan respons tokoh setelah menghadapi situasi pada krisis" },
          { key: "D", text: "Bertujuan menguraikan taksonomi ilmiah makhluk hidup secara sistematis tanpa humor" }
        ],
        correct: ["A", "B", "C"],
        explanation: "Teks anekdot memiliki krisis (A), memadukan humor dengan sindiran/kritik (B), dan memiliki reaksi atas krisis tersebut (C)."
      },
      {
        id: 23,
        topic: "HIKAYAT",
        topicLabel: "Kisi-Kisi • Teks Hikayat (Ciri, Makna, Penokohan & Informasi)",
        type: "PGK",
        typeLabel: "PG Kompleks (>1 Jawaban)",
        indicator: "10, 11, 12 & 13. Menganalisis Teks Hikayat",
        question: "Dalam sebuah hikayat klasik, seorang putri raja yang bijaksana menolong rakyatnya saat paceklik menggunakan lumbung padi rahasia dan berpesan agar pemimpin selalu mengutamakan kesejahteraan rakyat. Pilihlah SEMUA pernyataan yang tepat mengenai analisis teks hikayat tersebut! (Dapat memilih lebih dari 1 opsi)",
        options: [
          { key: "A", text: "Penokohan putri raja menggambarkan karakter yang bijaksana dan peduli pada kesejahteraan rakyat" },
          { key: "B", text: "Makna/amanat cerita menekankan pentingnya kepemimpinan yang adil dan kepedulian sosial" },
          { key: "C", text: "Informasi penting dapat dirumuskan dengan mengidentifikasi tokoh, masalah (paceklik), upaya menolong, dan hasil/pesan cerita" },
          { key: "D", text: "Cerita tersebut merupakan laporan hasil sensus penduduk modern yang bebas unsur sastra" }
        ],
        correct: ["A", "B", "C"],
        explanation: "Pernyataan A, B, dan C tepat menggambarkan analisis penokohan, makna/amanat, dan informasi penting dalam teks hikayat."
      },
      {
        id: 24,
        topic: "KALIMAT_KATA",
        topicLabel: "Kisi-Kisi • Kalimat Simpleks Kompleks & Konjungsi",
        type: "PGK",
        typeLabel: "PG Kompleks (>1 Jawaban)",
        indicator: "14 & 15. Kalimat Simpleks Kompleks dan Konjungsi",
        question: "Perhatikan kalimat-kalimat berikut: (1) Ibu menyiram tanaman di halaman. (2) Adik membaca buku cerita, sedangkan kakak mengerjakan tugas proyek. (3) Dina belajar dengan tekun agar ia lulus ujian dengan hasil memuaskan. Pilihlah SEMUA pernyataan yang tepat! (Dapat memilih lebih dari 1 opsi)",
        options: [
          { key: "A", text: "Kalimat (1) merupakan kalimat simpleks karena hanya memiliki satu klausa" },
          { key: "B", text: "Kalimat (2) merupakan kalimat kompleks setara yang dihubungkan konjungsi 'sedangkan'" },
          { key: "C", text: "Kalimat (3) merupakan kalimat kompleks bertingkat hubungan tujuan dengan konjungsi 'agar'" },
          { key: "D", text: "Konjungsi 'sedangkan' dan 'agar' memiliki fungsi tata bahasa yang sama persis" }
        ],
        correct: ["A", "B", "C"],
        explanation: "Kalimat (1) simpleks, kalimat (2) kompleks setara ('sedangkan'), dan kalimat (3) kompleks bertingkat tujuan ('agar'). 'Sedangkan' bersifat koordinatif, sedangkan 'agar' bersifat subordinatif."
      },
      {
        id: 25,
        topic: "KALIMAT_KATA",
        topicLabel: "Kisi-Kisi • Verba dan Nomina",
        type: "PGK",
        typeLabel: "PG Kompleks (>1 Jawaban)",
        indicator: "16. Verba dan nomina",
        question: "Dalam kalimat 'Petani menanam padi di sawah, lalu menggiling gabah menjadi beras untuk dijual ke pasar', pilihlah SEMUA kata yang termasuk verba (kata kerja)! (Dapat memilih lebih dari 1 opsi)",
        options: [
          { key: "A", text: "menanam" },
          { key: "B", text: "menggiling" },
          { key: "C", text: "dijual" },
          { key: "D", text: "beras" }
        ],
        correct: ["A", "B", "C"],
        explanation: "'Menanam', 'menggiling', dan 'dijual' adalah verba (kata kerja tindakan/proses), sedangkan 'beras' adalah nomina (kata benda)."
      },

      // BENAR / SALAH (No. 26-30)
      {
        id: 26,
        topic: "LHO",
        topicLabel: "Kisi-Kisi • Teks LHO & Langkah Observasi",
        type: "BS",
        typeLabel: "Benar / Salah",
        indicator: "1, 2, 3 & 4. Teks LHO",
        question: "Cerita & Pernyataan: Rama mengamati tanaman kaktus di rumah kaca, mencatat bentuk batangnya yang menyimpan air serta durinya yang berfungsi mengurangi penguapan, lalu menuliskannya secara objektif tanpa memasukkan perasaan pribadi. Pernyataan: Catatan Rama tersebut sesuai dengan sifat objektif dan faktual Teks Laporan Hasil Observasi. Apakah pernyataan ini Benar atau Salah?",
        options: [
          { key: "Benar", text: "Benar — Sesuai sifat objektif dan faktual Teks LHO" },
          { key: "Salah", text: "Salah — Tidak sesuai dengan Teks LHO" }
        ],
        correct: ["Benar"],
        explanation: "Benar. Teks LHO menyajikan fakta hasil pengamatan secara objektif dan menghindari opini atau perasaan pribadi yang tidak relevan."
      },
      {
        id: 27,
        topic: "ANEKDOT",
        topicLabel: "Kisi-Kisi • Teks Anekdot",
        type: "BS",
        typeLabel: "Benar / Salah",
        indicator: "5, 6, 7, 8 & 9. Teks Anekdot",
        question: "Cerita & Pernyataan: Dalam sebuah teks anekdot tentang antrean pelayanan yang berbelit, bagian kelucuan dan sindiran utama berada pada bagian krisis, sedangkan bagian koda bersifat opsional (boleh ada atau tidak). Pernyataan: Bagian krisis memuat kejanggalan/sindiran utama dan koda bersifat opsional dalam teks anekdot. Apakah pernyataan ini Benar atau Salah?",
        options: [
          { key: "Benar", text: "Benar — Sesuai struktur teks anekdot" },
          { key: "Salah", text: "Salah — Tidak sesuai struktur teks anekdot" }
        ],
        correct: ["Benar"],
        explanation: "Benar. Krisis adalah inti kejanggalan/sindiran dalam teks anekdot, dan koda berada di akhir cerita secara opsional."
      },
      {
        id: 28,
        topic: "HIKAYAT",
        topicLabel: "Kisi-Kisi • Teks Hikayat",
        type: "BS",
        typeLabel: "Benar / Salah",
        indicator: "10, 11, 12 & 13. Teks Hikayat",
        question: "Cerita & Pernyataan: Dalam hikayat klasik, sering ditemukan tokoh raja atau bangsawan, peristiwa yang penuh keajaiban/kemustahilan, serta penggunaan kata arkais seperti 'syahdan', 'hatta', atau 'titah'. Pernyataan: Latar kerajaan, unsur kemustahilan, dan kata arkais merupakan ciri yang sering muncul dalam teks hikayat. Apakah pernyataan ini Benar atau Salah?",
        options: [
          { key: "Benar", text: "Benar — Merupakan ciri khas teks hikayat" },
          { key: "Salah", text: "Salah — Bukan ciri teks hikayat" }
        ],
        correct: ["Benar"],
        explanation: "Benar. Hikayat lekat dengan latar istana/kerajaan, unsur kemustahilan/kesaktian, serta kosakata arkais Melayu klasik."
      },
      {
        id: 29,
        topic: "KALIMAT_KATA",
        topicLabel: "Kisi-Kisi • Kalimat Simpleks Kompleks & Konjungsi",
        type: "BS",
        typeLabel: "Benar / Salah",
        indicator: "14 & 15. Kalimat Simpleks Kompleks dan Konjungsi",
        question: "Cerita & Pernyataan: 'Budi berangkat ke sekolah lebih awal karena jadwal piket kelas jatuh pada hari ini.' Pernyataan: Kalimat tersebut termasuk kalimat kompleks bertingkat karena memiliki klausa utama dan anak kalimat penyebab yang dihubungkan konjungsi 'karena'. Apakah pernyataan ini Benar atau Salah?",
        options: [
          { key: "Benar", text: "Benar — Kalimat kompleks bertingkat dengan konjungsi 'karena'" },
          { key: "Salah", text: "Salah — Kalimat tersebut bukan kalimat kompleks bertingkat" }
        ],
        correct: ["Benar"],
        explanation: "Benar. Konjungsi 'karena' menghubungkan induk kalimat ('Budi berangkat ke sekolah lebih awal') dengan anak kalimat penjelas sebab ('karena jadwal piket kelas jatuh pada hari ini')."
      },
      {
        id: 30,
        topic: "KALIMAT_KATA",
        topicLabel: "Kisi-Kisi • Verba dan Nomina",
        type: "BS",
        typeLabel: "Benar / Salah",
        indicator: "16. Verba dan nomina",
        question: "Cerita & Pernyataan: Dalam kalimat 'Guru menjelaskan materi pelajaran di papan tulis', kata 'menjelaskan' termasuk nomina (kata benda), sedangkan kata 'pelajaran' termasuk verba (kata kerja). Pernyataan: 'Menjelaskan' adalah nomina dan 'pelajaran' adalah verba. Apakah pernyataan ini Benar atau Salah?",
        options: [
          { key: "Benar", text: "Benar — Pembagian kelas katanya tepat" },
          { key: "Salah", text: "Salah — 'Menjelaskan' adalah verba, sedangkan 'pelajaran' adalah nomina" }
        ],
        correct: ["Salah"],
        explanation: "Salah. 'Menjelaskan' adalah verba (kata kerja aktif), sedangkan 'pelajaran' adalah nomina (kata benda)."
      }
    ];

    const state = {
      currentIndex: 0,
      selectedType: "ALL",
      selectedTopic: "ALL",
      answers: {},
      pendingMulti: {}
    };

    const questionNavGrid = document.getElementById("questionNavGrid");
    const questionContainer = document.getElementById("questionContainer");
    const scoreDisplay = document.getElementById("scoreDisplay");
    const answeredDisplay = document.getElementById("answeredDisplay");
    const progressLabel = document.getElementById("progressLabel");
    const accuracyLabel = document.getElementById("accuracyLabel");
    const progressBar = document.getElementById("progressBar");
    const visibleCountLabel = document.getElementById("visibleCountLabel");
    const prevQuestionBtn = document.getElementById("prevQuestionBtn");
    const nextQuestionBtn = document.getElementById("nextQuestionBtn");
    const finalSummaryCard = document.getElementById("finalSummaryCard");
    const finalDesc = document.getElementById("finalDesc");
    const reviewFirstBtn = document.getElementById("reviewFirstBtn");
    const resetModal = document.getElementById("resetModal");
    const openResetBtn = document.getElementById("openResetBtn");
    const cancelResetBtn = document.getElementById("cancelResetBtn");
    const confirmResetBtn = document.getElementById("confirmResetBtn");

    function getFilteredQuestions() {
      return QUESTIONS.filter((q) => {
        const matchType = state.selectedType === "ALL" || q.type === state.selectedType;
        const matchTopic = state.selectedTopic === "ALL" || q.topic === state.selectedTopic;
        return matchType && matchTopic;
      });
    }

    function arraysEqualSet(a, b) {
      if (!Array.isArray(a) || !Array.isArray(b)) return false;
      if (a.length !== b.length) return false;
      const setA = new Set(a);
      return b.every((item) => setA.has(item));
    }

    function updateStats() {
      const totalQuestions = QUESTIONS.length;
      const answeredIds = Object.keys(state.answers);
      const answeredCount = answeredIds.length;
      const correctCount = answeredIds.filter((id) => state.answers[id].isCorrect).length;

      scoreDisplay.innerHTML = `${correctCount} <span class="text-sm font-semibold text-sky-200">/ ${totalQuestions}</span>`;
      answeredDisplay.innerHTML = `${answeredCount} <span class="text-sm font-semibold text-sky-200">/ ${totalQuestions}</span>`;

      const progressPct = Math.round((answeredCount / totalQuestions) * 100);
      const accuracyPct = answeredCount > 0 ? Math.round((correctCount / answeredCount) * 100) : 0;

      progressLabel.textContent = `Progres Pengerjaan: ${progressPct}%`;
      accuracyLabel.textContent = `Akurasi Jawaban: ${accuracyPct}%`;
      progressBar.style.width = `${progressPct}%`;

      if (answeredCount === totalQuestions) {
        finalSummaryCard.classList.remove("hidden");
        finalDesc.textContent = `Anda memperoleh skor ${correctCount} dari ${totalQuestions} soal (${accuracyPct}% akurasi). Anda dapat meninjau kembali pembahasan tiap soal atau mereset untuk latihan ulang.`;
      } else {
        finalSummaryCard.classList.add("hidden");
      }
    }

    function renderNavigation(filtered) {
      questionNavGrid.innerHTML = "";
      visibleCountLabel.textContent = `${filtered.length} Soal Tampil`;

      if (filtered.length === 0) {
        questionNavGrid.innerHTML = `<div class="col-span-full text-xs text-slate-500 py-3 text-center">Tidak ada soal pada kombinasi filter ini.</div>`;
        return;
      }

      const activeQuestion = filtered[Math.min(state.currentIndex, filtered.length - 1)];

      filtered.forEach((q, idx) => {
        const ans = state.answers[q.id];
        const isCurrent = activeQuestion && activeQuestion.id === q.id;

        let btnClasses = "h-10 rounded-xl text-xs font-bold border transition flex items-center justify-center cursor-pointer ";
        if (ans) {
          btnClasses += ans.isCorrect
            ? "bg-emerald-600 text-white border-emerald-700 hover:bg-emerald-700 "
            : "bg-rose-500 text-white border-rose-600 hover:bg-rose-600 ";
        } else {
          btnClasses += "bg-slate-100 text-slate-700 border-slate-200 hover:bg-slate-200 ";
        }

        if (isCurrent) {
          btnClasses += "ring-2 ring-amber-400 ring-offset-1";
        }

        const btn = document.createElement("button");
        btn.type = "button";
        btn.className = btnClasses;
        btn.textContent = q.id;
        btn.title = `Soal No. ${q.id} (${q.typeLabel})`;
        btn.addEventListener("click", () => {
          state.currentIndex = idx;
          renderAll();
          questionContainer.scrollIntoView({ behavior: "smooth", block: "nearest" });
        });
        questionNavGrid.appendChild(btn);
      });
    }

    function renderQuestion(filtered) {
      if (filtered.length === 0) {
        questionContainer.innerHTML = `
          <div class="text-center py-10">
            <p class="text-slate-600 font-medium">Tidak ada soal yang cocok dengan filter Bentuk Soal dan Materi yang dipilih.</p>
            <button id="resetFilterInlineBtn" type="button" class="mt-4 px-4 py-2 rounded-xl bg-sky-800 text-white text-sm font-semibold hover:bg-sky-900 transition cursor-pointer">
              Tampilkan Semua Soal
            </button>
          </div>
        `;
        const inlineBtn = document.getElementById("resetFilterInlineBtn");
        if (inlineBtn) {
          inlineBtn.addEventListener("click", () => {
            state.selectedType = "ALL";
            state.selectedTopic = "ALL";
            state.currentIndex = 0;
            syncFilterButtons();
            renderAll();
          });
        }
        prevQuestionBtn.disabled = true;
        nextQuestionBtn.disabled = true;
        return;
      }

      if (state.currentIndex >= filtered.length) {
        state.currentIndex = 0;
      }
      if (state.currentIndex < 0) {
        state.currentIndex = 0;
      }

      const q = filtered[state.currentIndex];
      const existingAnswer = state.answers[q.id];
      const isSubmitted = Boolean(existingAnswer);

      let badgeColor = "bg-sky-100 text-sky-900";
      if (q.type === "PGK") badgeColor = "bg-indigo-100 text-indigo-800";
      if (q.type === "BS") badgeColor = "bg-amber-100 text-amber-900";

      if (q.type === "PGK" && !state.pendingMulti[q.id]) {
        state.pendingMulti[q.id] = existingAnswer ? [...existingAnswer.selected] : [];
      }

      let optionsHtml = "";

      if (q.type === "PG" || q.type === "BS") {
        optionsHtml = `<div class="space-y-2.5 mt-5">`;
        q.options.forEach((opt) => {
          const isSelected = existingAnswer && existingAnswer.selected.includes(opt.key);
          const isCorrectKey = q.correct.includes(opt.key);

          let cardStyle = "border-slate-200 bg-white hover:border-sky-400 hover:bg-sky-50/40 text-slate-800";
          let keyBadgeStyle = "bg-slate-100 text-slate-700 border-slate-300";

          if (isSubmitted) {
            if (isCorrectKey) {
              cardStyle = "border-emerald-500 bg-emerald-50 text-emerald-950 ring-1 ring-emerald-500";
              keyBadgeStyle = "bg-emerald-600 text-white border-emerald-600";
            } else if (isSelected && !isCorrectKey) {
              cardStyle = "border-rose-500 bg-rose-50 text-rose-950 ring-1 ring-rose-500";
              keyBadgeStyle = "bg-rose-600 text-white border-rose-600";
            } else {
              cardStyle = "border-slate-200 bg-slate-50/70 text-slate-500 opacity-80";
            }
          }

          optionsHtml += `
            <button type="button" data-opt="${opt.key}" class="single-opt-btn w-full text-left p-3.5 sm:p-4 rounded-xl border ${cardStyle} transition flex items-start gap-3.5 cursor-pointer">
              <span class="px-2.5 min-w-7 h-7 rounded-lg border ${keyBadgeStyle} text-xs font-extrabold flex items-center justify-center shrink-0 mt-0.5">
                ${opt.key}
              </span>
              <span class="text-sm sm:text-[15px] leading-relaxed font-medium">${opt.text}</span>
            </button>
          `;
        });
        optionsHtml += `</div>`;
      } else if (q.type === "PGK") {
        const currentSelected = isSubmitted ? existingAnswer.selected : state.pendingMulti[q.id];
        optionsHtml = `<div class="space-y-2.5 mt-5">`;
        q.options.forEach((opt) => {
          const checked = currentSelected.includes(opt.key);
          const isCorrectKey = q.correct.includes(opt.key);

          let cardStyle = checked
            ? "border-indigo-500 bg-indigo-50/70 text-indigo-950 ring-1 ring-indigo-500"
            : "border-slate-200 bg-white hover:border-indigo-300 hover:bg-slate-50 text-slate-800";
          let boxStyle = checked
            ? "bg-indigo-600 border-indigo-600 text-white"
            : "bg-white border-slate-300 text-transparent";

          if (isSubmitted) {
            if (isCorrectKey) {
              cardStyle = "border-emerald-500 bg-emerald-50 text-emerald-950 ring-1 ring-emerald-500";
              boxStyle = "bg-emerald-600 border-emerald-600 text-white";
            } else if (checked && !isCorrectKey) {
              cardStyle = "border-rose-500 bg-rose-50 text-rose-950 ring-1 ring-rose-500";
              boxStyle = "bg-rose-600 border-rose-600 text-white";
            } else {
              cardStyle = "border-slate-200 bg-slate-50/70 text-slate-500 opacity-80";
            }
          }

          optionsHtml += `
            <button type="button" data-opt="${opt.key}" class="multi-opt-btn w-full text-left p-3.5 sm:p-4 rounded-xl border ${cardStyle} transition flex items-start gap-3.5 cursor-pointer">
              <span class="w-6 h-6 rounded-md border ${boxStyle} flex items-center justify-center shrink-0 mt-0.5 text-xs font-bold">
                ✓
              </span>
              <span class="w-6 h-6 rounded-md bg-slate-100 text-slate-700 text-xs font-bold flex items-center justify-center shrink-0 mt-0.5">
                ${opt.key}
              </span>
              <span class="text-sm sm:text-[15px] leading-relaxed font-medium">${opt.text}</span>
            </button>
          `;
        });
        optionsHtml += `</div>`;

        optionsHtml += `
          <div class="mt-4 flex flex-wrap items-center justify-between gap-3">
            <span class="text-xs text-slate-500">
              Terpilih: <strong>${currentSelected.length > 0 ? currentSelected.join(", ") : "Belum ada"}</strong>
            </span>
            <button id="checkMultiBtn" type="button" class="px-5 py-2.5 rounded-xl bg-indigo-600 hover:bg-indigo-700 text-white text-sm font-semibold shadow-xs transition cursor-pointer disabled:opacity-40 disabled:cursor-not-allowed" ${currentSelected.length === 0 ? "disabled" : ""}>
              ${isSubmitted ? "Perbarui & Cek Jawaban" : "Cek Jawaban"}
            </button>
          </div>
        `;
      }

      let explanationHtml = "";
      if (isSubmitted) {
        const correctLabels = q.correct.join(", ");
        const statusBanner = existingAnswer.isCorrect
          ? `<div class="flex items-center gap-2 text-emerald-800 font-bold text-sm">
               <span class="w-6 h-6 rounded-full bg-emerald-600 text-white flex items-center justify-center text-xs">✓</span>
               <span>Jawaban Tepat! (+1 Poin)</span>
             </div>`
          : `<div class="flex items-center gap-2 text-rose-800 font-bold text-sm">
               <span class="w-6 h-6 rounded-full bg-rose-600 text-white flex items-center justify-center text-xs">!</span>
               <span>Jawaban Belum Tepat • Kunci: ${correctLabels}</span>
             </div>`;

        explanationHtml = `
          <div class="mt-6 rounded-2xl border ${existingAnswer.isCorrect ? "border-emerald-200 bg-emerald-50/60" : "border-amber-200 bg-amber-50/70"} p-4 sm:p-5">
            ${statusBanner}
            <p class="mt-2.5 text-sm text-slate-700 leading-relaxed">
              <strong class="text-slate-900">Pembahasan:</strong> ${q.explanation}
            </p>
          </div>
        `;
      }

      questionContainer.innerHTML = `
        <div class="flex flex-wrap items-center justify-between gap-2 pb-4 border-b border-slate-100">
          <div class="flex flex-wrap items-center gap-2">
            <span class="px-3 py-1 rounded-full bg-slate-900 text-white text-xs font-bold">
              Soal No. ${q.id}
            </span>
            <span class="px-3 py-1 rounded-full ${badgeColor} text-xs font-bold">
              ${q.typeLabel}
            </span>
          </div>
          <span class="text-xs font-semibold text-indigo-900 bg-indigo-50 px-3 py-1 rounded-full">
            ${q.topicLabel}
          </span>
        </div>

        <div class="mt-2 text-xs text-slate-500 font-medium">${q.indicator}</div>

        <h3 class="mt-4 text-base sm:text-lg font-bold text-slate-900 leading-relaxed">
          ${q.question}
        </h3>

        ${optionsHtml}

        ${explanationHtml}
      `;

      if (q.type === "PG" || q.type === "BS") {
        document.querySelectorAll(".single-opt-btn").forEach((btn) => {
          btn.addEventListener("click", () => {
            const chosen = btn.getAttribute("data-opt");
            const isCorrect = arraysEqualSet([chosen], q.correct);
            state.answers[q.id] = {
              selected: [chosen],
              isCorrect
            };
            renderAll();
          });
        });
      } else if (q.type === "PGK") {
        document.querySelectorAll(".multi-opt-btn").forEach((btn) => {
          btn.addEventListener("click", () => {
            const chosen = btn.getAttribute("data-opt");
            const current = state.pendingMulti[q.id] || [];
            if (current.includes(chosen)) {
              state.pendingMulti[q.id] = current.filter((item) => item !== chosen);
            } else {
              state.pendingMulti[q.id] = [...current, chosen];
            }
            renderQuestion(filtered);
          });
        });

        const checkBtn = document.getElementById("checkMultiBtn");
        if (checkBtn) {
          checkBtn.addEventListener("click", () => {
            const chosenArr = state.pendingMulti[q.id] || [];
            if (chosenArr.length === 0) return;
            const isCorrect = arraysEqualSet(chosenArr, q.correct);
            state.answers[q.id] = {
              selected: [...chosenArr],
              isCorrect
            };
            renderAll();
          });
        }
      }

      prevQuestionBtn.disabled = state.currentIndex <= 0;
      nextQuestionBtn.disabled = state.currentIndex >= filtered.length - 1;
    }

    function syncFilterButtons() {
      document.querySelectorAll(".type-filter-btn").forEach((btn) => {
        const active = btn.getAttribute("data-type") === state.selectedType;
        btn.className = active
          ? "type-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-sky-800 text-white shadow-xs transition cursor-pointer"
          : "type-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition cursor-pointer";
      });

      document.querySelectorAll(".topic-filter-btn").forEach((btn) => {
        const active = btn.getAttribute("data-topic") === state.selectedTopic;
        btn.className = active
          ? "topic-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-indigo-800 text-white shadow-xs transition cursor-pointer"
          : "topic-filter-btn px-3.5 py-2 rounded-xl text-xs sm:text-sm font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition cursor-pointer";
      });
    }

    function renderAll() {
      const filtered = getFilteredQuestions();
      updateStats();
      renderNavigation(filtered);
      renderQuestion(filtered);
    }

    document.querySelectorAll(".type-filter-btn").forEach((btn) => {
      btn.addEventListener("click", () => {
        state.selectedType = btn.getAttribute("data-type");
        state.currentIndex = 0;
        syncFilterButtons();
        renderAll();
      });
    });

    document.querySelectorAll(".topic-filter-btn").forEach((btn) => {
      btn.addEventListener("click", () => {
        state.selectedTopic = btn.getAttribute("data-topic");
        state.currentIndex = 0;
        syncFilterButtons();
        renderAll();
      });
    });

    prevQuestionBtn.addEventListener("click", () => {
      if (state.currentIndex > 0) {
        state.currentIndex -= 1;
        renderAll();
      }
    });

    nextQuestionBtn.addEventListener("click", () => {
      const filtered = getFilteredQuestions();
      if (state.currentIndex < filtered.length - 1) {
        state.currentIndex += 1;
        renderAll();
      }
    });

    reviewFirstBtn.addEventListener("click", () => {
      state.selectedType = "ALL";
      state.selectedTopic = "ALL";
      state.currentIndex = 0;
      syncFilterButtons();
      renderAll();
      window.scrollTo({ top: 0, behavior: "smooth" });
    });

    openResetBtn.addEventListener("click", () => {
      resetModal.classList.remove("hidden");
      resetModal.classList.add("flex");
    });

    cancelResetBtn.addEventListener("click", () => {
      resetModal.classList.add("hidden");
      resetModal.classList.remove("flex");
    });

    confirmResetBtn.addEventListener("click", () => {
      state.answers = {};
      state.pendingMulti = {};
      state.currentIndex = 0;
      state.selectedType = "ALL";
      state.selectedTopic = "ALL";
      syncFilterButtons();
      resetModal.classList.add("hidden");
      resetModal.classList.remove("flex");
      renderAll();
      window.scrollTo({ top: 0, behavior: "smooth" });
    });

    renderAll();
  </script>
</body>
</html>
```
