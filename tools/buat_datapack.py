import argparse
import os
import shutil
from pathlib import Path

import numpy as np

import mapart_core as mc

AKAR = Path(__file__).resolve().parent.parent
FUNGSI = AKAR / "datapack" / "mapart_algeo" / "data" / "mapart" / "function" / "data"

BATCH_DEFAULT = {"datar": 40, "tangga": 14}
KODE_DITHER = {None: 0, "penuh": 1, "luminans": 2}


def int_array(a):
    return "[I;" + ",".join(str(int(v)) for v in a) + "]"


def tulis_tabel():
    baris = [f"scoreboard players set #N mapart {mc.N_LUT}"]
    for nama, nilai in (("Xn", mc.XN_I), ("Yn", mc.YN_I), ("Zn", mc.ZN_I)):
        baris.append(f"scoreboard players set #{nama} mapart {nilai}")
        baris.append(f"scoreboard players set #{nama[0]}h mapart {nilai // 2}")
    for i in range(3):
        for j in range(3):
            baris.append(f"scoreboard players set #m{i + 1}{j + 1} mapart {mc.M_INT[i, j]}")
    baris.append("data modify storage mapart:data lin set value " + int_array(mc.tabel_lin()))
    baris.append("data modify storage mapart:data f set value " + int_array(mc.tabel_f()))
    entri = [
        f'{{rgb:{int_array(p["rgb"])},blok:"{p["blok"]}",s:{p["s"]},nama:"{p["nama"]}"}}'
        for p in mc.buat_palet("tangga")
    ]
    baris.append("data modify storage mapart:data palet_mentah set value [" + ",".join(entri) + "]")
    (FUNGSI / "tabel.mcfunction").write_text("\n".join(baris) + "\n", encoding="utf-8")


def tulis_gambar(px, mode, batch, jenis_dither, batas):
    h, w, _ = px.shape
    baris = [
        f"data modify storage mapart:gambar w set value {w}",
        f"data modify storage mapart:gambar h set value {h}",
        f"data modify storage mapart:gambar mode set value {0 if mode == 'datar' else 1}",
        f"data modify storage mapart:gambar batch set value {batch}",
        f"data modify storage mapart:gambar dither set value {KODE_DITHER[jenis_dither]}",
        f"data modify storage mapart:gambar batas set value {batas}",
        "data modify storage mapart:gambar nol set value [" + ",".join(["{L:0,A:0,B:0}"] * (h + 2)) + "]",
        "data modify storage mapart:gambar px set value []",
    ]
    # urutan kolom demi kolom (x luar, z dalam) agar staircasing bisa dihitung dari utara ke selatan
    for x in range(w):
        for z in range(h):
            baris.append("data modify storage mapart:gambar px append value " + int_array(px[z, x]))
    (FUNGSI / "gambar.mcfunction").write_text("\n".join(baris) + "\n", encoding="utf-8")


def main():
    ap = argparse.ArgumentParser(description="Ubah gambar menjadi data untuk datapack map art")
    ap.add_argument("gambar")
    ap.add_argument("--mode", choices=["datar", "tangga"], default="datar")
    ap.add_argument("--ukuran", type=int, default=128)
    ap.add_argument("--tanpa-potong", action="store_true", help="regangkan gambar, jangan dipotong jadi persegi")
    ap.add_argument("--dither", nargs="?", const="penuh", choices=["penuh", "luminans"],
                    help="dithering Floyd-Steinberg; luminans = hanya galat L yang disebar")
    ap.add_argument("--batas-galat", type=float, default=0,
                    help="panjang maksimum vektor galat dalam satuan dE (0 = tanpa batas)")
    ap.add_argument("--batch", type=int, help="jumlah piksel yang diproses per tick")
    ap.add_argument("--dunia", help="folder world Minecraft, datapack langsung disalin ke <dunia>/datapacks")
    arg = ap.parse_args()

    if not 1 <= arg.ukuran <= 128:
        ap.error("ukuran harus 1..128 (satu map)")

    FUNGSI.mkdir(parents=True, exist_ok=True)
    px = mc.muat_gambar(arg.gambar, arg.ukuran, potong=not arg.tanpa_potong)
    batch = arg.batch or BATCH_DEFAULT[arg.mode]
    tulis_tabel()
    batas = int(round(arg.batas_galat * 100))
    if batas and not arg.dither:
        ap.error("--batas-galat hanya berlaku bersama --dither")
    tulis_gambar(px, arg.mode, batch, arg.dither, batas)

    palet = mc.buat_palet(arg.mode)
    idx = mc.kuantisasi_fixed(px, palet, arg.dither, batas)
    jumlah = np.bincount(idx.ravel(), minlength=len(palet))
    perlu = {}
    for i, n in enumerate(jumlah):
        if n:
            perlu[palet[i]["blok"]] = perlu.get(palet[i]["blok"], 0) + int(n)

    print(f"Gambar {arg.ukuran}x{arg.ukuran}, mode {arg.mode}, dither {arg.dither or 'tidak'}{f' (batas galat {arg.batas_galat:g})' if batas else ''}, batch {batch} piksel/tick")
    print(f"Perkiraan waktu: {px.shape[0] * px.shape[1] / batch / 20:.0f} detik (pada 20 TPS)")
    print(f"Blok berbeda yang dipakai: {len(perlu)}")
    print(f"Ditulis ke: {FUNGSI}")

    if arg.dunia:
        tujuan = Path(os.path.expandvars(os.path.expanduser(arg.dunia))) / "datapacks" / "mapart_algeo"
        if not tujuan.parent.parent.is_dir():
            ap.error(f"folder world tidak ditemukan: {tujuan.parent.parent}")
        shutil.copytree(AKAR / "datapack" / "mapart_algeo", tujuan, dirs_exist_ok=True)
        print(f"Disalin ke: {tujuan} (jalankan /reload di game)")


if __name__ == "__main__":
    main()
