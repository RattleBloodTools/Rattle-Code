"""Turn RattleCodeLogo.png into the small RGBA files the welcome window loads."""
import struct
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "assets" / "branding" / "rattle-code-logo.png"
OUT = ROOT / "assets"


def decode_png(path):
    data = path.read_bytes()
    assert data[:8] == b"\x89PNG\r\n\x1a\n"
    i = 8
    width = height = 0
    raw = b""
    while i < len(data):
        length, kind = struct.unpack(">I4s", data[i : i + 8])
        chunk = data[i + 8 : i + 8 + length]
        if kind == b"IHDR":
            width, height, bit, color, comp, filt, inter = struct.unpack(">IIBBBBB", chunk)
            if bit != 8 or color != 6 or inter != 0:
                raise SystemExit(f"unsupported png {bit} {color} {inter}")
        elif kind == b"IDAT":
            raw += chunk
        i += 12 + length
        if kind == b"IEND":
            break
    inflated = zlib.decompress(raw)
    stride = width * 4
    rows = []
    at = 0
    for y in range(height):
        filt = inflated[at]
        row = bytearray(inflated[at + 1 : at + 1 + stride])
        at += 1 + stride
        prior = rows[-1] if rows else bytearray(stride)
        if filt == 1:
            for x in range(stride):
                left = row[x - 4] if x >= 4 else 0
                row[x] = (row[x] + left) & 255
        elif filt == 2:
            for x in range(stride):
                row[x] = (row[x] + prior[x]) & 255
        elif filt == 3:
            for x in range(stride):
                left = row[x - 4] if x >= 4 else 0
                row[x] = (row[x] + ((left + prior[x]) // 2)) & 255
        elif filt == 4:
            for x in range(stride):
                left = row[x - 4] if x >= 4 else 0
                up = prior[x]
                ul = prior[x - 4] if x >= 4 else 0
                row[x] = (row[x] + paeth(left, up, ul)) & 255
        elif filt != 0:
            raise SystemExit(f"bad filter {filt}")
        rows.append(row)
    return width, height, b"".join(rows)


def paeth(left, up, upper_left):
    estimate = left + up - upper_left
    score_left = abs(estimate - left)
    score_up = abs(estimate - up)
    score_upper = abs(estimate - upper_left)
    if score_left <= score_up and score_left <= score_upper:
        return left
    if score_up <= score_upper:
        return up
    return upper_left


def crop_mark(pixels, width, height):
    min_x, min_y, max_x, max_y = width, height, 0, 0
    found = False
    for y in range(height):
        row = y * width * 4
        for x in range(width):
            i = row + x * 4
            red, green, blue, alpha = pixels[i : i + 4]
            if alpha > 16 and (red > 24 or green > 14 or blue > 14):
                found = True
                min_x = min(min_x, x)
                min_y = min(min_y, y)
                max_x = max(max_x, x)
                max_y = max(max_y, y)
    if not found:
        raise SystemExit("logo has no mark")
    crop_w = max_x - min_x + 1
    crop_h = max_y - min_y + 1
    cropped = bytearray(crop_w * crop_h * 4)
    for y in range(crop_h):
        for x in range(crop_w):
            src = ((min_y + y) * width + min_x + x) * 4
            dst = (y * crop_w + x) * 4
            red, green, blue, alpha = pixels[src : src + 4]
            if red < 24 and green < 14 and blue < 14:
                alpha = 0
            cropped[dst : dst + 4] = bytes((red, green, blue, alpha))
    side = max(crop_w, crop_h)
    # Eight percent of clear margin, so the mark fills the taskbar icon.
    canvas = int(side / 0.84 + 0.5)
    placed = bytearray(canvas * canvas * 4)
    ox = (canvas - crop_w) // 2
    oy = (canvas - crop_h) // 2
    for y in range(crop_h):
        src = y * crop_w * 4
        dst = ((oy + y) * canvas + ox) * 4
        placed[dst : dst + crop_w * 4] = cropped[src : src + crop_w * 4]
    return canvas, canvas, bytes(placed)


def box(pixels, width, height, side):
    out = bytearray(side * side * 4)
    for y in range(side):
        y0 = y * height // side
        y1 = max(y0 + 1, (y + 1) * height // side)
        for x in range(side):
            x0 = x * width // side
            x1 = max(x0 + 1, (x + 1) * width // side)
            color = [0, 0, 0]
            alpha_sum = 0
            count = 0
            for py in range(y0, y1):
                row = py * width * 4
                for px in range(x0, x1):
                    i = row + px * 4
                    alpha = pixels[i + 3]
                    alpha_sum += alpha
                    for channel in range(3):
                        color[channel] += pixels[i + channel] * alpha
                    count += 1
            at = (y * side + x) * 4
            if alpha_sum == 0:
                continue
            for channel in range(3):
                out[at + channel] = color[channel] // alpha_sum
            out[at + 3] = alpha_sum // count
    return bytes(out)


def store(path, width, height, pixels):
    path.write_bytes(struct.pack("<II", width, height) + pixels)
    print(path.name, width, height, path.stat().st_size)


def store_icons(path, master, side):
    sizes = (16, 24, 32, 48, 64, 128, 256)
    body = struct.pack("<II", 0x5249434F, len(sizes))
    for size in sizes:
        pixels = box(master, side, side, size)
        body += struct.pack("<II", size, size) + pixels
    path.write_bytes(body)
    print(path.name, path.stat().st_size)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    width, height, pixels = decode_png(SRC)
    side, _, master = crop_mark(pixels, width, height)
    store(OUT / "mark.rgba", 256, 256, box(master, side, side, 256))
    store_icons(OUT / "icon.rgba", master, side)


if __name__ == "__main__":
    main()

