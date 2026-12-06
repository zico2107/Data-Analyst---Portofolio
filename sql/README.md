# Analisis Volume Penjualan per Kategori (2020-2024)

**Final Project SQL MySkill | Tokopaedi | Kelompok B1**

## Tentang Proyek

Proyek ini merupakan bagian dari final project kelompok pada bootcamp Data Analyst MySkill. Bagian analisis ini membahas jumlah unit terjual per kategori produk selama 2020-2024, sebagai bahan pertimbangan perencanaan restock.

Pertanyaan yang ingin dijawab: **bagaimana volume penjualan setiap kategori berubah dari tahun ke tahun?**

## Kontribusi Saya

Saya, **Muhammad Al Farel**, bertanggung jawab menulis query untuk **soal nomor 2**, yaitu analisis volume penjualan per kategori. Saya juga menjelaskan insight dari hasil analisis tersebut saat presentasi kelompok.

## Data dan Proses Analisis

Analisis menggunakan dua tabel:

- `order_detail`: tanggal pesanan, produk, jumlah unit, dan status transaksi.
- `product_detail`: informasi produk dan kategorinya.

Query menggabungkan kedua tabel melalui `sku_id`, lalu menghitung total `quantity` per kategori dan tahun. Saya menggunakan filter `is_net = 1` agar analisis hanya mencakup transaksi yang selesai, sesuai definisi pada materi tugas.

Hasil perhitungan kemudian disandingkan menjadi kolom 2020 sampai 2024 menggunakan CTE dan self-join, sehingga perubahan volume tiap kategori lebih mudah dibandingkan.

## Temuan Utama

Berdasarkan 11 kategori yang muncul pada tabel hasil soal nomor 2:

| Kategori | Temuan |
| --- | --- |
| Fashion & Footwear | Memiliki volume penjualan tertinggi pada 2024, sebanyak 5.070 unit. |
| Toys & Games | Volume penjualannya turun setiap tahun, dari 3.107 unit pada 2020 menjadi 1.937 unit pada 2024. |
| Home Decor | Volume penjualan meningkat dari 709 unit pada 2020 menjadi 2.059 unit pada 2024, meskipun sempat turun pada 2022. |

Temuan ini dapat menjadi bahan untuk meninjau kebutuhan stok tiap kategori. Analisis ini membahas jumlah unit terjual; keputusan restock masih perlu mempertimbangkan stok yang tersedia dan kebutuhan bisnis lainnya.

## Catatan Analisis

Query menggunakan `INNER JOIN` untuk menyandingkan hasil setiap tahun. Karena itu, kategori yang tidak memiliki data pada salah satu tahun tidak akan muncul pada hasil akhir. Temuan di atas berlaku untuk kategori yang tercakup dalam hasil tersebut.

## Tools

- **SQL** untuk mengolah dan merangkum data.
- **DBeaver** sebagai aplikasi yang digunakan oleh tim untuk menjalankan query.

## Sumber

Materi final project SQL MySkill dan laporan kelompok **Analisis Performa Tokopaedi 2024**, bagian soal nomor 2 (slide 7-9).

## Laporan Presentasi

Proyek ini dikerjakan secara berkelompok sebagai bagian dari Final Project SQL MySkill.

Dalam proyek ini, saya berkontribusi pada soal nomor 2, yaitu analisis volume penjualan per kategori tahun 2020–2024. Saya juga menjelaskan hasil analisis dan insight yang ditemukan saat presentasi kelompok.

📄 [Lihat Laporan Final Project SQL](./PDF%20document%20%282%29.pdf)
