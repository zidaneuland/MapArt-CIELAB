import argparse
import csv
from pathlib import Path

import numpy as np
from PIL import Image, ImageFilter

import mapart_core as mc


def simpan(rgb, path, perbesar):
    img = Image.fromarray(rgb.astype(np.uint8))
    img.resize((img.width * perbesar, img.height * perbesar), Image.NEAREST).save(path)


def lab_kabur(rgb, sigma):
    img = Image.fromarray(rgb.astype(np.uint8)).filter(ImageFilter.GaussianBlur(sigma))
    return mc.lab_float(np.asarray(img, dtype=np.int64).reshape(-1, 3))


def derau(rgb, sigma):
    lab = mc.lab_float(rgb.reshape(-1, 3))
    selisih = lab - lab_kabur(rgb, sigma)
    return float(np.hypot(selisih[:, 1], selisih[:, 2]).mean()), float(np.abs(selisih[:, 0]).mean())


def statistik(de, awalan):
    return {
        f"{awalan}_rata2": round(float(de.mean()), 3),
        f"{awalan}_median": round(float(np.median(de)), 3),
        f"{awalan}_p95": round(float(np.percentile(de, 95)), 3),
        f"{awalan}_maks": round(float(de.max()), 3),
    }


def main():
    ap = argparse.ArgumentParser(description="Eksperimen kuantisasi warna map art")
    ap.add_argument("gambar")
    ap.add_argument("--ukuran", type=int, default=128)
    ap.add_argument("--keluar", default="hasil")
    ap.add_argument("--perbesar", type=int, default=4)
    ap.add_argument("--sigma", type=float, default=1.0, help="sigma Gaussian blur untuk metrik dE kabur")
    ap.add_argument("--batas-galat", type=float, default=10, help="batas panjang vektor galat (dE) untuk metode dither_batas")
    arg = ap.parse_args()

    keluar = Path(arg.keluar) / Path(arg.gambar).stem
    keluar.mkdir(parents=True, exist_ok=True)

    px = mc.muat_gambar(arg.gambar, arg.ukuran)
    h, w, _ = px.shape
    flat = px.reshape(-1, 3)
    lab_asli = mc.lab_float(flat)
    lab_asli_kabur = lab_kabur(px, arg.sigma)
    batas = int(round(arg.batas_galat * 100))
    simpan(px, keluar / "asli.png", arg.perbesar)

    baris = []
    for mode in ("datar", "tangga"):
        palet = mc.buat_palet(mode)
        pal_rgb = np.array([p["rgb"] for p in palet])
        pal_lab = mc.lab_float(pal_rgb)

        hasil = {
            "rgb": mc.terdekat(flat.astype(np.float64), pal_rgb.astype(np.float64)),
            "lab": mc.terdekat(lab_asli, pal_lab),
            "lab_fixed": mc.kuantisasi_fixed(px, palet).ravel(),
            "dither": mc.kuantisasi_fixed(px, palet, "penuh").ravel(),
            "dither_luminans": mc.kuantisasi_fixed(px, palet, "luminans").ravel(),
            "dither_batas": mc.kuantisasi_fixed(px, palet, "penuh", batas).ravel(),
            "dither_lum_batas": mc.kuantisasi_fixed(px, palet, "luminans", batas).ravel(),
        }
        acuan = {"lab_fixed": "lab"}
        for metode, idx in hasil.items():
            rgb_hasil = pal_rgb[idx].reshape(h, w, 3)
            simpan(rgb_hasil, keluar / f"{mode}_{metode}.png", arg.perbesar)
            de = np.linalg.norm(lab_asli - pal_lab[idx], axis=1)
            de_kabur = np.linalg.norm(lab_asli_kabur - lab_kabur(rgb_hasil, arg.sigma), axis=1)
            beda = (idx != hasil[acuan[metode]]).mean() * 100 if metode in acuan else 0.0
            baris.append({
                "mode": mode,
                "metode": metode,
                "warna_palet": len(palet),
                **statistik(de, "dE"),
                **statistik(de_kabur, "dE_kabur"),
                "derau_kroma": round(derau(rgb_hasil, arg.sigma)[0], 3),
                "derau_lum": round(derau(rgb_hasil, arg.sigma)[1], 3),
                "beda_dari_float_%": round(float(beda), 3),
                "blok_unik": len({palet[i]["blok"] for i in np.unique(idx)}),
            })

        for metode in hasil:
            if metode in ("rgb", "lab"):
                continue
            jumlah = {}
            for i in hasil[metode]:
                jumlah[palet[i]["blok"]] = jumlah.get(palet[i]["blok"], 0) + 1
            nama = f"bahan_{mode}_{metode}.csv"
            with open(keluar / nama, "w", newline="", encoding="utf-8") as f:
                tulis = csv.writer(f)
                tulis.writerow(["blok", "jumlah"])
                for blok, n in sorted(jumlah.items(), key=lambda t: -t[1]):
                    tulis.writerow([blok, n])

    galat = np.linalg.norm(mc.lab_fixed(flat) / 100 - lab_asli, axis=1)

    with open(keluar / "ringkasan.csv", "w", newline="", encoding="utf-8") as f:
        tulis = csv.DictWriter(f, fieldnames=list(baris[0].keys()))
        tulis.writeheader()
        tulis.writerows(baris)

    print(f"{'mode':7} {'metode':17} {'dE':>7} {'dE kabur':>9} {'derau kroma':>12} {'derau lum':>10} {'beda%':>7} {'blok':>5}")
    for b in baris:
        print(f"{b['mode']:7} {b['metode']:17} {b['dE_rata2']:7.3f} {b['dE_kabur_rata2']:9.3f} "
              f"{b['derau_kroma']:12.3f} {b['derau_lum']:10.3f} {b['beda_dari_float_%']:7.3f} {b['blok_unik']:5d}")
    print(f"\nGalat konversi fixed-point vs float (dE): rata2 {galat.mean():.4f}, maks {galat.max():.4f}")
    print(f"dE kabur: dE setelah kedua gambar di-blur Gaussian sigma={arg.sigma} (mendekati persepsi mata dari jauh)")
    print("derau kroma/lum: rata-rata selisih a,b / L antara hasil dan versi blur-nya sendiri (makin besar makin berbintik)")
    print(f"batas galat untuk dither_batas: {arg.batas_galat:g} dE")
    print(f"Hasil disimpan di {keluar}")


if __name__ == "__main__":
    main()
