"""Draws the app logo into every file that needs it.

Run from the project folder: python3 tool/make_logo.py (needs Pillow).
The canvas is 108 units wide. Android may crop anything further than 33 units
from the centre.
"""
import math
from pathlib import Path

from PIL import Image, ImageDraw

GREEN, SUN, LEAF, LEAF_SHADE = "#1B6B3A", "#FFC93C", "#FFFFFF", "#CDE9C8"
RES = Path("android/app/src/main/res")

LEFT = [(54, 73), (36, 73), (27, 63), (27, 48), (44, 48), (54, 57), (54, 73)]
RIGHT = [(108 - x, y) for x, y in LEFT]
STEM = ((54, 73), (54, 83), 5)
CENTRE, RADIUS = (54, 41), 10.5
RAYS = [
    tuple(
        (CENTRE[0] + r * math.cos(math.radians(a)),
         CENTRE[1] + r * math.sin(math.radians(a)))
        for r in (15, 18.5)
    ) + (3.2,)
    for a in (-180, -135, -90, -45, 0)
]


def curve(p):
    """Points along two joined cubic curves."""
    for a, b, c, d in (p[0:4], p[3:7]):
        for i in range(101):
            t = i / 100
            yield tuple(
                (1 - t) ** 3 * a[k] + 3 * (1 - t) ** 2 * t * b[k]
                + 3 * (1 - t) * t * t * c[k] + t ** 3 * d[k]
                for k in (0, 1)
            )


def picture(size, start, width, corner):
    """The part of the canvas from [start], [width] units wide."""
    big = size * 4  # Drawn larger and reduced, for smooth edges.
    scale = big / width
    image = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    draw = ImageDraw.Draw(image)
    at = lambda p: ((p[0] - start) * scale, (p[1] - start) * scale)

    def dot(p, r, colour):
        x, y = at(p)
        draw.ellipse((x - r * scale, y - r * scale, x + r * scale,
                      y + r * scale), fill=colour)

    def line(a, b, w, colour):
        # Pillow rounds line widths, so the ends would not match. This is exact.
        long = math.dist(a, b)
        x, y = (a[1] - b[1]) / long * w / 2, (b[0] - a[0]) / long * w / 2
        draw.polygon([at((p[0] + s * x, p[1] + s * y))
                      for p, s in ((a, 1), (b, 1), (b, -1), (a, -1))],
                     fill=colour)
        dot(a, w / 2, colour), dot(b, w / 2, colour)

    draw.rounded_rectangle((0, 0, big - 1, big - 1), corner * big, fill=GREEN)
    for ray in RAYS:
        line(*ray, SUN)
    dot(CENTRE, RADIUS, SUN)
    line(*STEM, LEAF)
    draw.polygon([at(p) for p in curve(LEFT)], fill=LEAF)
    draw.polygon([at(p) for p in curve(RIGHT)], fill=LEAF_SHADE)
    return image.resize((size, size), Image.LANCZOS)


def vector(name, size, start, width, one_colour=False):
    """The same drawing without background, as an Android vector."""
    n = lambda v: f"{v - start:.2f}".rstrip("0").rstrip(".")
    xy = lambda p: f"{n(p[0])},{n(p[1])}"
    pick = lambda c: "#FFFFFF" if one_colour else c

    def leaf(p, colour):
        return (f'    <path android:fillColor="{pick(colour)}" android:pathData="'
                f'M{xy(p[0])} C{xy(p[1])} {xy(p[2])} {xy(p[3])} '
                f'C{xy(p[4])} {xy(p[5])} {xy(p[6])} Z" />')

    def line(a, b, w, colour):
        return (f'    <path android:strokeColor="{pick(colour)}" '
                f'android:strokeWidth="{w}" android:strokeLineCap="round" '
                f'android:pathData="M{xy(a)} L{xy(b)}" />')

    x, y, r = CENTRE[0], CENTRE[1], RADIUS
    sun = (f'    <path android:fillColor="{pick(SUN)}" android:pathData="'
           f'M{n(x - r)},{n(y)} a{r},{r} 0 1,0 {2 * r},0 '
           f'a{r},{r} 0 1,0 {-2 * r},0 Z" />')
    parts = [line(*ray, SUN) for ray in RAYS]
    parts += [sun, line(*STEM, LEAF), leaf(LEFT, LEAF), leaf(RIGHT, LEAF_SHADE)]
    write(f"drawable/{name}.xml", "\n".join([
        '<vector xmlns:android="http://schemas.android.com/apk/res/android"',
        f'    android:width="{size}dp" android:height="{size}dp"',
        f'    android:viewportWidth="{width}" android:viewportHeight="{width}">',
        *parts, "</vector>"]))


def write(path, text):
    file = RES / path
    file.parent.mkdir(parents=True, exist_ok=True)
    file.write_text('<?xml version="1.0" encoding="utf-8"?>\n'
                    "<!-- Made by tool/make_logo.py -->\n" + text + "\n")


for density, size in dict(m=48, h=72, xh=96, xxh=144, xxxh=192).items():
    picture(size, 18, 72, 0.22).save(RES / f"mipmap-{density}dpi/ic_launcher.png")
picture(384, 18, 72, 0.5).save("assets/logo.png")
picture(512, 18, 72, 0).convert("RGB").save("docs/branding/play_store_icon.png")

vector("ic_launcher_foreground", 108, 0, 108)
vector("ic_launcher_monochrome", 108, 0, 108, one_colour=True)
vector("ic_notification", 24, 21, 66, one_colour=True)
write("values/ic_launcher_background.xml",
      f'<resources>\n    <color name="ic_launcher_background">{GREEN}</color>\n'
      "</resources>")
write("mipmap-anydpi-v26/ic_launcher.xml", """\
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
    <monochrome android:drawable="@drawable/ic_launcher_monochrome" />
</adaptive-icon>""")
