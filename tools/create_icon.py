from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

OUT = Path('build/Matrix.ico')
OUT.parent.mkdir(parents=True, exist_ok=True)
SIZE = 256

image = Image.new('RGBA', (SIZE, SIZE), (3, 15, 10, 255))
draw = ImageDraw.Draw(image)

# Subtle inset border and terminal-style grid.
draw.rounded_rectangle((9, 9, 247, 247), radius=30, outline=(20, 150, 75, 255), width=5)
for x in range(28, 240, 27):
    draw.line((x, 25, x, 231), fill=(8, 48, 29, 255), width=1)
for y in range(28, 240, 27):
    draw.line((25, y, 231, y), fill=(8, 48, 29, 255), width=1)

font_candidates = [
    'C:/Windows/Fonts/consola.ttf',
    'C:/Windows/Fonts/cour.ttf',
]
font = None
for candidate in font_candidates:
    try:
        font = ImageFont.truetype(candidate, 150)
        break
    except OSError:
        pass
if font is None:
    font = ImageFont.load_default()

# Matrix rain columns behind the main letter.
small = ImageFont.truetype(font_candidates[0], 22) if Path(font_candidates[0]).exists() else ImageFont.load_default()
for x, chars in [(37, '1A0'), (65, 'B73'), (185, '9F2'), (213, 'C10')]:
    for row, char in enumerate(chars):
        draw.text((x, 35 + row * 31), char, font=small, fill=(30, 180, 85, 190))

bbox = draw.textbbox((0, 0), 'M', font=font)
w, h = bbox[2] - bbox[0], bbox[3] - bbox[1]
position = ((SIZE - w) // 2 - bbox[0], (SIZE - h) // 2 - bbox[1] - 1)
draw.text((position[0] + 3, position[1] + 4), 'M', font=font, fill=(0, 65, 30, 255), stroke_width=3, stroke_fill=(0, 65, 30, 255))
draw.text(position, 'M', font=font, fill=(115, 255, 155, 255), stroke_width=1, stroke_fill=(210, 255, 220, 255))

image.save(OUT, format='ICO', sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)])
print(f'Created {OUT}')
