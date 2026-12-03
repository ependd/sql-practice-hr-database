# SQL Practice: HR Database (MySQL)

Latihan SQL dengan studi kasus database kepegawaian sederhana: data pekerja, jabatan, bonus, lokasi kerja, dan departemen. Latihan ini mencakup pembuatan skema, pengisian data, dan 10 query analisis yang memakai `JOIN`, `GROUP BY`, subquery, fungsi tanggal, dan `INSERT` ke banyak tabel.

## Tools

- MySQL (Laragon)
- DBeaver

## Struktur Repo

```
.
├── 01_schema.sql     # DROP/CREATE database dan semua tabel
├── 02_data.sql       # Data awal (8 pekerja)
├── 03_queries.sql    # 10 latihan query
├── erd.png           # Diagram relasi antartabel
└── README.md
```

## Cara Menjalankan

Jalankan **berurutan**, satu file penuh sekaligus (di DBeaver: `Alt + X`):

1. `01_schema.sql`
2. `02_data.sql`
3. `03_queries.sql`

Catatan:

- `01_schema.sql` menghapus dan membuat ulang database `technical_query`. Pastikan tidak ada database lain dengan nama yang sama.
- Latihan 9 mengubah data (menambah 1 pekerja), sehingga hasil latihan 8 dan 10 yang dijalankan setelahnya ikut berubah. Untuk mengulang dari awal, jalankan lagi `01_schema.sql` dan `02_data.sql`.
- Latihan 9 memakai variabel `@new_id`, jadi blok tersebut harus dijalankan dalam satu sesi (script), bukan baris per baris.

## Struktur Tabel

| Tabel | Isi | Kunci |
|---|---|---|
| `worker` | Data pekerja: nama, gaji, tanggal masuk | PK `worker_id` |
| `title` | Riwayat jabatan pekerja | FK `worker_ref_id` → `worker` |
| `bonus` | Bonus yang diterima pekerja | PK `worker_bonus_id`, FK `worker_ref_id` → `worker` |
| `location` | Lokasi kerja (HO, cabang) beserta alamat | PK `worker_location_id` |
| `department` | Daftar departemen | PK `department_id` |
| `mapping` | Penempatan pekerja di departemen dan lokasi | PK `worker_mapping_id`, FK ke `department`, `location`, `worker` |

![ERD](erd.png)

## Daftar Latihan

| No | Tujuan | Konsep |
|---|---|---|
| 1 | Menampilkan data pekerja dengan nama depan tertentu | `WHERE`, `IN` |
| 2 | Menentukan gaji tertinggi | `MAX()` |
| 3 | Mencari pekerja yang gajinya sama dengan pekerja lain | Subquery, `GROUP BY`, `HAVING` |
| 4 | Menampilkan pekerja yang berjabatan Manager | `JOIN`, `CONCAT` |
| 5 | Menampilkan pekerja dengan gaji dalam rentang tertentu | `BETWEEN`, `ORDER BY` |
| 6 | Mencari pekerja yang tidak menerima bonus | `LEFT JOIN`, `IS NULL` (anti-join) |
| 7 | Pekerja di HO yang masuk bulan Juni beserta total gaji yang diterima | Join 3 tabel, `MONTH()`, `TIMESTAMPDIFF()` |
| 8 | Jumlah pekerja per lokasi | `LEFT JOIN`, `COUNT()`, `GROUP BY` |
| 9 | Menambahkan pekerja baru lengkap dengan jabatan dan penempatan | `INSERT` multi-tabel, `LAST_INSERT_ID()`, variabel |
| 10 | Jumlah karyawan dan total gaji per departemen | Join, `SUM()`, `COUNT()`, `GROUP BY` |

## Contoh Hasil

Latihan 10 (setelah latihan 9 dijalankan):

| Departemen | Total karyawan | Total gaji |
|---|---|---|
| HRD | 2 | 175000 |
| GA | 2 | 280000 |
| ADMIN | 2 | 400000 |
| FINANCE | 1 | 500000 |
| ACCOUNTING | 2 | 590000 |

Latihan 8 (sebelum latihan 9 dijalankan):

| Lokasi | Total pekerja |
|---|---|
| HO | 4 |
| HO 2 | 0 |
| CABANG 1 | 1 |
| CABANG 2 | 3 |

## Insight

Dari data HR (9 pekerja, total gaji 1.945.000), temuan yang bisa diambil dari hasil query:

1. **Departemen ACCOUNTING memikul beban gaji terbesar**: 590.000 (sekitar 30% dari total gaji) dengan 2 karyawan. FINANCE ada di urutan kedua dengan 500.000, padahal hanya 1 karyawan.
2. **Gaji terpusat pada sedikit orang.** Dua pekerja dengan gaji tertinggi (masing-masing 500.000) menyumbang sekitar 51% dari total gaji. Rentang gaji 75.000 sampai 500.000.
3. **Bonus belum merata.** Tiga pekerja tidak menerima bonus, salah satunya seorang Manager dengan gaji 500.000.
4. **Penempatan terpusat di HO**: 4 dari 9 pekerja, diikuti CABANG 2 (3 orang). HO 2 dan CABANG 1 masing-masing 1 orang.

> Catatan: ini data sampel untuk latihan, jadi insight bersifat ilustratif. Perhitungan gaji mengasumsikan kolom `salary` adalah gaji per bulan.

### Query pendukung (latihan 10)

```sql
select d.name, sum(w.salary) as total_gaji, count(m.worker_id) as total_karyawan
from worker w join mapping m on w.worker_id = m.worker_id
join department d on d.department_id = m.depart_id
group by d.name;
```

| Departemen | Total karyawan | Total gaji |
|---|---|---|
| HRD | 2 | 175000 |
| GA | 2 | 280000 |
| ADMIN | 2 | 400000 |
| FINANCE | 1 | 500000 |
| ACCOUNTING | 2 | 590000 |

## Asumsi

- **Latihan 7:** kolom `salary` diasumsikan gaji **per bulan**. Total gaji yang diterima dihitung sebagai `salary × jumlah bulan penuh sejak tanggal masuk sampai hari ini` (`CURDATE()`), sehingga angkanya berubah mengikuti tanggal eksekusi.
- **Latihan 9:** nama "Sarju Widarto Sahid" dipisah menjadi `first_name = 'Sarju Widarto'` dan `last_name = 'Sahid'`. "Lead Admin" dibaca sebagai jabatan `Lead` di departemen `ADMIN`. Tanggal berlaku jabatan (`affected_from`) disamakan dengan tanggal masuk.
- **Tabel `title`** dibuat tanpa primary key. Untuk desain yang lebih ketat bisa ditambahkan composite key `(worker_ref_id, affected_from)`.

## Yang Dipelajari

- Merancang tabel dengan primary key dan foreign key, serta urutan pembuatan dan pengisian tabel yang saling terhubung
- Memilih jenis join (`INNER`, `LEFT`) sesuai kebutuhan, termasuk kasus data yang tidak punya pasangan
- Agregasi dengan `GROUP BY`, `HAVING`, `SUM`, `COUNT`, `MAX`
- Fungsi tanggal dan penanganan variabel di MySQL
- Menulis asumsi secara eksplisit ketika soal ambigu
