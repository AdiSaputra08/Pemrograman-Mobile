// lib/models/dummy_data.dart
import 'wisata_model.dart';

final List<Wisata> dummyWisataList = [
  Wisata(
    nama: "Gunung Bromo",
    lokasi: "Probolinggo, Jawa Timur",
    deskripsi: "Gunung Bromo adalah ikon pariwisata Jawa Timur yang menawarkan lanskap vulkanik surealis. Petualangan biasanya dimulai dini hari dengan Jeep Hardtop menuju Penanjakan 1.",
    kategori: "Pegunungan",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Mount%20Bromo%20sunrise%20jeep%20view%20realistic?width=1080&height=720&nologo=true&seed=101",
      "https://image.pollinations.ai/prompt/Mount%20Bromo%20crater%20stairs%20smoke?width=1080&height=720&nologo=true&seed=1011",
      "https://image.pollinations.ai/prompt/Mount%20Bromo%20Sea%20of%20Sand%20view?width=1080&height=720&nologo=true&seed=1012"
    ],
    rating: 4.8,
    reviews: [
      Review(user: "Dimas Anggara", userImage: "https://i.pravatar.cc/150?u=101", comment: "Pemandangan sunrise-nya juara dunia!", rating: 5, date: "2 hari lalu"),
      Review(user: "Siti Nurhaliza", userImage: "https://i.pravatar.cc/150?u=102", comment: "Kawahnya keren, tapi bau belerangnya menyengat.", rating: 4.8, date: "1 minggu lalu"),
    ],
  ),
  Wisata(
    nama: "Gunung Rinjani",
    lokasi: "Lombok, NTB",
    deskripsi: "Gunung berapi tertinggi kedua di Indonesia ini adalah tujuan pendakian multi-hari yang ikonik. Rinjani terkenal dengan Danau Segara Anak yang berwarna biru toska.",
    kategori: "Pegunungan",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Mount%20Rinjani%20Segara%20Anak%20lake%20camping%20view?width=1080&height=720&nologo=true&seed=102",
      "https://image.pollinations.ai/prompt/Mount%20Rinjani%20peak%20climb%20sunrise?width=1080&height=720&nologo=true&seed=1021",
    ],
    rating: 4.9,
    reviews: [
      Review(user: "Alex Wijaya", userImage: "https://i.pravatar.cc/150?u=106", comment: "Treknya sadis tapi manis! Segara Anak indah banget.", rating: 5, date: "Kemarin"),
    ],
  ),
  Wisata(
    nama: "Candi Borobudur",
    lokasi: "Magelang, Jawa Tengah",
    deskripsi: "Candi Buddha terbesar di dunia yang ditetapkan UNESCO World Heritage Site. Bangunan megah ini memiliki sembilan tingkatan dengan ribuan panel relief.",
    kategori: "Wisata",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Borobudur%20Temple%20aerial%20view%20sunrise?width=1080&height=720&nologo=true&seed=106",
      "https://image.pollinations.ai/prompt/Borobudur%20stupa%20relief%20detail?width=1080&height=720&nologo=true&seed=1061"
    ],
    rating: 4.8,
    reviews: [
      Review(user: "Maria Ozawa", userImage: "https://i.pravatar.cc/150?u=126", comment: "Sekarang pakai sandal khusus 'Upanat' buat naik ke atas.", rating: 5, date: "2 hari lalu"),
    ],
  ),
  Wisata(
    nama: "Pantai Melasti",
    lokasi: "Ungasan, Bali Selatan",
    deskripsi: "Pantai Melasti adalah permata baru di Bali Selatan, terletak di bawah tebing kapur yang megah. Dikenal karena akses jalan yang berkelok-kelok di atas tebing.",
    kategori: "Pantai",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Melasti%20Beach%20Bali%20limestone%20cliff%20view%20drone?width=1080&height=720&nologo=true&seed=180",
      "https://image.pollinations.ai/prompt/Melasti%20Beach%20Bali%20white%20sand%20blue%20water?width=1080&height=720&nologo=true&seed=1801"
    ],
    rating: 4.8,
    reviews: [
      Review(user: "Dewi Kunti", userImage: "https://i.pravatar.cc/150?u=181", comment: "Tebingnya keren banget, serasa ada di film Hollywood.", rating: 5, date: "Kemarin"),
    ],
  ),
  Wisata(
    nama: "Tanah Lot",
    lokasi: "Tabanan, Bali",
    deskripsi: "Tanah Lot adalah pura Hindu ikonik yang dibangun di atas batu karang besar di tengah laut. Terkenal sebagai spot sunset terbaik.",
    kategori: "Wisata",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Tanah%20Lot%20Temple%20Bali%20sunset%20waves?width=1080&height=720&nologo=true&seed=110",
      "https://image.pollinations.ai/prompt/Tanah%20Lot%20Temple%20during%20low%20tide?width=1080&height=720&nologo=true&seed=1101"
    ],
    rating: 4.7,
    reviews: [
      Review(user: "Ketut Suardana", userImage: "https://i.pravatar.cc/150?u=146", comment: "Sunset point terbaik di Bali!", rating: 5, date: "2 hari lalu"),
    ],
  ),
    Wisata(
    nama: "Gunung Semeru",
    lokasi: "Lumajang, Jawa Timur",
    deskripsi: "Atap Pulau Jawa (Mahameru) dengan ketinggian 3.676 mdpl. Daya tarik utamanya adalah Ranu Kumbolo, danau di ketinggian 2.400 mdpl.",
    kategori: "Pegunungan",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Mount%20Semeru%20Ranu%20Kumbolo%20lake%20camping?width=1080&height=720&nologo=true&seed=103",
      "https://image.pollinations.ai/prompt/Mount%20Semeru%20Mahameru%20peak%20climb?width=1080&height=720&nologo=true&seed=1031"
    ],
    rating: 4.9,
    reviews: [
      Review(user: "Rian Ekky", userImage: "https://i.pravatar.cc/150?u=111", comment: "Ranu Kumbolo saat pagi hari bener-bener kayak lukisan.", rating: 5, date: "3 hari lalu"),
    ],
  ),
  Wisata(
    nama: "Kawah Ijen",
    lokasi: "Banyuwangi, Jawa Timur",
    deskripsi: "Kawah Ijen terkenal di seluruh dunia dengan fenomena 'Blue Fire' abadi. Kawah asam berwarna hijau toska yang luas dikelilingi dinding belerang.",
    kategori: "Pegunungan",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Kawah%20Ijen%20blue%20fire%20crater%20lake%20miners?width=1080&height=720&nologo=true&seed=104",
      "https://image.pollinations.ai/prompt/Kawah%20Ijen%20crater%20lake%20green%20tosca?width=1080&height=720&nologo=true&seed=1041"
    ],
    rating: 4.8,
    reviews: [
      Review(user: "Michael Tan", userImage: "https://i.pravatar.cc/150?u=116", comment: "Blue fire-nya menakjubkan! Harus mulai nanjak jam 1 pagi.", rating: 5, date: "2 hari lalu"),
    ],
  ),
  Wisata(
    nama: "Pantai Derawan",
    lokasi: "Kalimantan Timur",
    deskripsi: "Surga bahari Indonesia. Pantai ini dikelilingi resort yang dibangun di atas air. Terkenal sebagai habitat penyu hijau raksasa.",
    kategori: "Pantai",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Derawan%20Island%20stilt%20resort%20turtle%20turquoise%20water?width=1080&height=720&nologo=true&seed=186",
      "https://image.pollinations.ai/prompt/Derawan%20Island%20underwater%20coral%20manta%20ray?width=1080&height=720&nologo=true&seed=1861"
    ],
    rating: 4.9,
    reviews: [
      Review(user: "Diving Enthusiast", userImage: "https://i.pravatar.cc/150?u=187", comment: "Bertemu manta ray dan penyu hijau di sini adalah pengalaman seumur hidup.", rating: 5, date: "2 hari lalu"),
    ],
  ),
   Wisata(
    nama: "Garuda Wisnu Kencana",
    lokasi: "Badung, Bali",
    deskripsi: "Taman budaya megah yang didominasi oleh Patung Garuda Wisnu Kencana (GWK) setinggi 121 meter. Menampilkan tebing kapur Lotus Pond.",
    kategori: "Wisata",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Garuda%20Wisnu%20Kencana%20statue%20Bali%20park?width=1080&height=720&nologo=true&seed=108",
      "https://image.pollinations.ai/prompt/Garuda%20Wisnu%20Kencana%20Lotus%20Pond%20view?width=1080&height=720&nologo=true&seed=1081"
    ],
    rating: 4.7,
    reviews: [
      Review(user: "Made Bagus", userImage: "https://i.pravatar.cc/150?u=136", comment: "Patungnya megah luar biasa!", rating: 5, date: "2 hari lalu"),
    ],
  ),
  Wisata(
    nama: "Pantai Pasir Putih",
    lokasi: "Situbondo, Jawa Timur",
    deskripsi: "Pantai legendaris di jalur Pantura. Pasirnya putih bersih, air laut tenang dan dangkal, cocok untuk keluarga.",
    kategori: "Pantai",
    imageUrls: [
      "https://image.pollinations.ai/prompt/Pasir%20Putih%20Beach%20Situbondo%20calm%20water%20traditional%20boat?width=1080&height=720&nologo=true&seed=198",
      "https://image.pollinations.ai/prompt/Pasir%20Putih%20Situbondo%20sunset%20boat%20view?width=1080&height=720&nologo=true&seed=1981"
    ],
    rating: 4.3,
    reviews: [
      Review(user: "Warga Situbondo", userImage: "https://i.pravatar.cc/150?u=199", comment: "Pantai yang ramah keluarga. Banyak wahana murah meriah.", rating: 4.5, date: "Kemarin"),
    ],
  ),
];