#!/usr/bin/env python3
"""
WinnerEx Desktop — UI Preview Renderer
Generates pixel-perfect desktop mockup screenshots.
"""

from PIL import Image, ImageDraw, ImageFont, ImageFilter
import os

# ─────────────────────────────────────────────
#  CONSTANTS
# ─────────────────────────────────────────────
W, H = 1100, 700
SCALE = 1
SW, SH = W * SCALE, H * SCALE

# Colors
BG         = (0,   0,   0)
SURFACE    = (10,  10,  14)
CARD       = (13,  13,  20)
GRAD_S     = (0,   82,  212)   # #0052D4
GRAD_E     = (0,   102, 255)   # #0066FF
TEXT_PRI   = (255, 255, 255)
TEXT_SEC   = (176, 184, 204)
TEXT_MUTED = (90,  100, 128)
ACCENT     = (0,   255, 209)
ERROR      = (255, 45,  85)

OUT_DIR = "/home/ubuntu/WinnerExDesktop/previews"
os.makedirs(OUT_DIR, exist_ok=True)

# ─────────────────────────────────────────────
#  FONT HELPERS
# ─────────────────────────────────────────────
def load_font(size, bold=False):
    paths = [
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/liberation/LiberationSans-Regular.ttf",
    ]
    for p in paths:
        if os.path.exists(p):
            return ImageFont.truetype(p, size)
    return ImageFont.load_default()

F_TITLE = load_font(28, bold=True)
F_SUB   = load_font(18, bold=True)
F_BODY  = load_font(14)
F_TINY  = load_font(11)
F_MONO  = load_font(13)

# ─────────────────────────────────────────────
#  DRAWING HELPERS
# ─────────────────────────────────────────────
def new_canvas():
    return Image.new("RGBA", (SW, SH), BG + (255,)), ImageDraw.Draw(Image.new("RGBA", (SW, SH)))

def rounded_rect(draw, x1, y1, x2, y2, radius, fill=None, outline=None, width=1):
    draw.rounded_rectangle([x1, y1, x2, y2], radius=radius, fill=fill, outline=outline, width=width)

def title_bar(draw):
    draw.rectangle([0, 0, SW, 40], fill=SURFACE)
    draw.line([(0, 40), (SW, 40)], fill=(40, 40, 50), width=1)
    draw.text((45, 12), "WINNEREX DESKTOP", font=F_TINY, fill=TEXT_SEC)
    # Icon
    draw.ellipse([20, 12, 36, 28], fill=ACCENT)
    # Buttons
    for i, icon in enumerate(["-", "□", "×"]):
        bx = SW - 138 + i * 46
        if i == 2: # Close
            draw.text((bx + 18, 10), icon, font=F_SUB, fill=ERROR)
        else:
            draw.text((bx + 18, 10), icon, font=F_SUB, fill=TEXT_MUTED)

def sidebar(draw):
    draw.rectangle([0, 40, 72, SH], fill=SURFACE)
    draw.line([(72, 40), (72, SH)], fill=(40, 40, 50), width=1)
    icons = ["H", "C", "T", "S"]
    for i, icon in enumerate(icons):
        cy = 80 + i * 60
        if i == 0:
            rounded_rect(draw, 12, cy - 24, 60, cy + 24, 12, fill=(0, 82, 212, 40))
            draw.text((32, cy - 8), icon, font=F_SUB, fill=ACCENT)
        else:
            draw.text((32, cy - 8), icon, font=F_SUB, fill=TEXT_MUTED)

# ─────────────────────────────────────────────
#  RENDER SCREENS
# ─────────────────────────────────────────────
def render_auth():
    img = Image.new("RGBA", (SW, SH), BG + (255,))
    draw = ImageDraw.Draw(img)
    
    # Glow
    glow = Image.new("RGBA", (SW, SH), (0, 0, 0, 0))
    gd = ImageDraw.Draw(glow)
    gd.ellipse([SW-300, -150, SW+150, 300], fill=(0, 82, 212, 30))
    img.alpha_composite(glow)

    title_bar(draw)
    
    # Auth Card
    cx, cy = SW // 2, SH // 2
    cw, ch = 420, 360
    rounded_rect(draw, cx - cw//2, cy - ch//2, cx + cw//2, cy + ch//2, 20, fill=(20, 20, 30, 200), outline=(0, 82, 212, 100), width=2)
    
    draw.text((cx - 80, cy - 120), "AUTHENTICATION", font=F_SUB, fill=TEXT_PRI)
    
    # TextField
    rounded_rect(draw, cx - 170, cy - 20, cx + 170, cy + 30, 10, fill=(0, 0, 0, 150))
    draw.text((cx - 150, cy - 5), "Enter Access Key...", font=F_BODY, fill=TEXT_MUTED)
    
    # Button
    rounded_rect(draw, cx - 170, cy + 60, cx + 170, cy + 110, 10, fill=GRAD_S)
    draw.text((cx - 45, cy + 75), "VERIFY KEY", font=F_BODY, fill=TEXT_PRI)
    
    img.convert("RGB").save(f"{OUT_DIR}/desktop_01_auth.png")
    print("✓ Rendered: desktop_01_auth.png")

def render_dashboard():
    img = Image.new("RGBA", (SW, SH), BG + (255,))
    draw = ImageDraw.Draw(img)
    
    title_bar(draw)
    sidebar(draw)
    
    # Content
    draw.text((112, 80), "WELCOME TO WINNEREX", font=F_TITLE, fill=TEXT_PRI)
    draw.text((112, 120), "Your premium Luau script management dashboard.", font=F_BODY, fill=TEXT_MUTED)
    
    # Stats
    for i in range(3):
        sx = 112 + i * 244
        rounded_rect(draw, sx, 180, sx + 220, 300, 12, fill=CARD, outline=(40, 40, 50), width=1)
        draw.text((sx + 20, 200), ["Active Scripts", "Execution Count", "Engine Status"][i], font=F_TINY, fill=TEXT_MUTED)
        draw.text((sx + 20, 230), ["12", "1,248", "READY"][i], font=F_SUB, fill=TEXT_PRI)

    # List
    draw.text((112, 340), "RECENT SCRIPTS", font=F_SUB, fill=TEXT_PRI)
    for i in range(3):
        ly = 380 + i * 70
        rounded_rect(draw, 112, ly, SW - 40, ly + 60, 10, fill=CARD, outline=(40, 40, 50), width=1)
        draw.text((160, ly + 15), "Speed_Boost_V2.lua", font=F_BODY, fill=TEXT_PRI)
        draw.text((160, ly + 35), "Last modified: 2 hours ago", font=F_TINY, fill=TEXT_MUTED)
        
        # Button
        rounded_rect(draw, SW - 150, ly + 15, SW - 60, ly + 45, 8, fill=GRAD_S)
        draw.text((SW - 130, ly + 22), "EXECUTE", font=F_TINY, fill=TEXT_PRI)

    img.convert("RGB").save(f"{OUT_DIR}/desktop_02_dashboard.png")
    print("✓ Rendered: desktop_02_dashboard.png")

if __name__ == "__main__":
    render_auth()
    render_dashboard()
    
    # Composite
    c1 = Image.open(f"{OUT_DIR}/desktop_01_auth.png")
    c2 = Image.open(f"{OUT_DIR}/desktop_02_dashboard.png")
    comp = Image.new("RGB", (W, H*2 + 40), (20, 20, 30))
    comp.paste(c1, (0, 0))
    comp.paste(c2, (0, H + 40))
    comp.save(f"{OUT_DIR}/winnerex_desktop_preview.png")
    print("✓ Rendered: winnerex_desktop_preview.png")
