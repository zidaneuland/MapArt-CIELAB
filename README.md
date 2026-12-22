# Map Art Minecraft dengan Kuantisasi Warna CIELAB

Konversi gambar menjadi map art di Minecraft: Java Edition 26.3. Konversi warna sRGB → CIELAB dan pencarian warna palet terdekat dihitung **di dalam game** oleh datapack, hanya dengan bilangan bulat 32-bit scoreboard.

Proyek ini adalah bagian dari makalah IF2123 Aljabar Linier dan Geometri, Institut Teknologi Bandung:

> **In-Game Image-to-Map Art Conversion in Minecraft: Vector Distance-Based Color Quantization in CIELAB Space Using Command Blocks**
> Zidane Uland Fakhry (13525132)

- Makalah: [`makalah/`](makalah/) (PDF, Word, dan LaTeX)
- Video: [youtu.be/0pwUc0mqqr4](https://youtu.be/0pwUc0mqqr4)

## Isi repositori

```
datapack/mapart_algeo/        datapack Minecraft (salin ke folder datapacks di world)
  data/mapart/function/
    mulai.mcfunction          titik masuk, dipanggil dari command block atau chat
    berhenti.mcfunction       menghentikan proses
    uji.mcfunction            uji satu warna: /function mapart:uji {r:200,g:100,b:50}
    inti/ke_lab               RGB -> linear (LUT) -> XYZ (matriks 3x3) -> CIELAB (LUT)
    inti/cari                 argmin jarak Euclidean kuadrat ke semua warna palet
    inti/piksel               proses satu piksel + staircasing
    inti/dither_*             dithering Floyd-Steinberg dengan galat berupa vektor Lab
    inti/batasi_galat         batasi panjang vektor galat, akar kuadrat dengan iterasi Newton
    data/tabel                LUT gamma, LUT f(t), matriks, palet (dibuat oleh Python)
    data/gambar               data piksel gambar (dibuat oleh Python)
tools/
  mapart_core.py              palet warna map, konversi sRGB -> CIELAB (float dan fixed-point)
  buat_datapack.py            gambar -> data datapack
  eksperimen.py               perbandingan metode, pratinjau, daftar bahan blok
  hasil/                      hasil eksperimen untuk gambar contoh
contoh/                       gambar uji
makalah/
  13525132_Zidane Uland Fakhry_Makalah.pdf    makalah (PDF)
  13525132_Zidane Uland Fakhry_Makalah.docx   makalah (Word)
  latex/                                      sumber LaTeX (IEEEtran) beserta gambarnya
```

## Persiapan

```
pip install -r requirements.txt
```

Buat world **Superflat**, mode Creative, dengan cheats aktif.

## Pemakaian

1. Ubah gambar menjadi data datapack, sekaligus salin datapack ke world (jalankan dari folder `tools`):
   ```powershell
   python buat_datapack.py ..\contoh\Zidane.jpg --mode tangga --dunia "$env:APPDATA\.minecraft\saves\NamaWorld"
   ```
   Opsi:
   - `--mode datar` (60 warna) atau `--mode tangga` (180 warna, blok tersusun naik-turun)
   - `--dither penuh` atau `--dither luminans` untuk dithering Floyd-Steinberg
   - `--batas-galat 10` untuk membatasi panjang vektor galat dithering (satuan ΔE)
2. Di game ketik `/reload`. Harus muncul pesan `[MapArt] datapack dimuat`.
3. Berdiri di area tujuan, lalu jalankan `/function mapart:mulai` (bisa juga lewat command block). Titik awal otomatis disejajarkan ke grid map.
4. Tunggu bossbar penuh, lalu buat map skala 1:1 di area itu.

Untuk mode tangga, terbanglah ke sekitar y = 150 sebelum mulai dan pilih lokasi yang berjarak minimal 128 blok dari map art lain.

## Eksperimen

```
python eksperimen.py ..\contoh\Zidane.jpg
```

Hasilnya ada di `tools/hasil/<nama>/`:

- pratinjau `<mode>_<metode>.png` untuk metode `rgb`, `lab`, `lab_fixed`, `dither`, `dither_luminans`, `dither_batas`, `dither_lum_batas`
- `ringkasan.csv`: ΔE per piksel, ΔE setelah blur, derau warna, dan jumlah blok unik
- `bahan_<mode>_<metode>.csv`: daftar blok beserta jumlahnya

Metode `lab_fixed` dan semua metode `dither*` meniru persis operasi bilangan bulat di datapack, sehingga hasilnya identik dengan yang dipasang di game.

## Ringkasan hasil

| Gambar | Datar RGB | Datar Lab | Tangga RGB | Tangga Lab |
| --- | --- | --- | --- | --- |
| Gradien | 21,07 | 17,42 | 19,03 | 14,60 |
| Potret | 12,45 | 10,94 | 11,38 | 9,80 |
| Foto putih | 4,74 | 4,59 | 3,14 | 2,89 |

Nilai di atas adalah rata-rata ΔE per piksel. Konversi fixed-point di game menyimpang rata-rata paling besar 0,16 ΔE dari perhitungan desimal penuh. Pembahasan lengkapnya ada di makalah.

## Parameter fixed-point

| Besaran | Skala |
| --- | --- |
| RGB linear, XYZ, f(t) | ×10000 |
| L*, a*, b* | ×100 |
| Matriks sRGB → XYZ (D65) | ×10000 |
| LUT f(t) | 4001 entri (t = i/4000) |

## Catatan

- Warna air tidak dipakai karena kecerahannya bergantung pada kedalaman.
- Satu baris blok patokan (stone) dipasang di sebelah utara gambar sebagai acuan shading baris pertama.
- Map yang dipegang ikut diwarnai pencahayaan dunia. Ambil screenshot pada siang hari (`/time set noon`).
- Nilai RGB palet warna map mengikuti Minecraft Wiki, halaman *Map item format*.
