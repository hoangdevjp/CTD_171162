# -*- coding: utf-8 -*-
"""Generate KPL_RV32IM_Hoang.pptx from HUST template using real KPL_Direct V1-V4 data.

Run:  python KPL_Direct/tools/build_slides.py
"""
import csv
import re
from pathlib import Path

from lxml import etree
from pptx import Presentation
from pptx.chart.data import CategoryChartData
from pptx.dml.color import RGBColor
from pptx.enum.chart import XL_CHART_TYPE, XL_LABEL_POSITION, XL_TICK_MARK
from pptx.enum.shapes import MSO_CONNECTOR, MSO_SHAPE
from pptx.enum.text import MSO_ANCHOR, PP_ALIGN
from pptx.oxml.ns import qn
from pptx.util import Emu, Inches, Pt

TOOLS = Path(__file__).resolve().parent
DIRECT = TOOLS.parent
LAB = DIRECT.parent
TEMPLATE = LAB / 'Slide_thuyet_trinh' / 'HUST PPT Template 2020 ( Blue 16x9) (1).pptx'
OUT = LAB / 'Slide_thuyet_trinh' / 'KPL_RV32IM_Hoang.pptx'

# Read real benchmark data
SIZE_ROWS = list(csv.DictReader(open(DIRECT / 'results' / 'size.csv', encoding='utf8')))
SLIDE_ROWS = list(csv.DictReader(open(DIRECT / 'results' / 'slides.csv', encoding='utf8')))
TOTAL_ROW = SIZE_ROWS[-1]
TOTAL = [int(TOTAL_ROW[f'V{v}_bytes']) for v in range(1, 5)]  # [19040, 15504, 7424, 4824]
TOTAL_PCT = float(TOTAL_ROW['reduction_pct'])                  # 74.66


def slide_metric(prog, inp, key):
    out = []
    for v in range(1, 5):
        row = next(r for r in SLIDE_ROWS
                   if r['program'] == prog and int(r['version']) == v and inp in r['RARS_input'])
        out.append(int(row[key]))
    return out


TICH_EXE = slide_metric('tich', '5', 'executed')       # [381, 287, 145, 56]
TICH_BYT = slide_metric('tich', '5', 'bytes')          # [504, 376, 220, 96]
TICH_STA = slide_metric('tich', '5', 'basic')          # [126, 94, 55, 24]
TANG_EXE = slide_metric('demo_tang', '7', 'executed')  # [33, 28, 18, 11]
TANG_BYT = slide_metric('demo_tang', '7', 'bytes')     # [136, 116, 76, 48]
SWAP_BYT = slide_metric('demo_swap', '9', 'bytes')     # [332, 316, 220, 148]

# Palette (HUST Navy + Crimson + Modern Teal accent)
NAVY   = '003366'
RED    = 'C12437'
TEAL   = '0F766E'
TEAL_L = 'E6F4F1'
INK    = '1B2A3A'
MUTED  = '56677A'
WHITE  = 'FFFFFF'
BG     = 'F4F6F9'
LINE   = 'CBD5E1'
ICE    = 'E7F0FA'
PINK   = 'FDECEF'
AMBER  = 'B45309'
AMBER_L= 'FEF3C7'
GREEN  = '15803D'
GREEN_L= 'DCFCE7'
PURPLE = '6D28D9'
PURP_L = 'EDE9FE'
VC = ['8A96A3', '5A8BC2', '1E5A99', RED]
VT = ['EFF2F5', 'E6EFF9', 'DCE8F7', PINK]
FONT, MONO = 'Arial', 'Consolas'
In = Inches


def rgb(h):
    return RGBColor.from_string(h)


def vn(n):
    return f'{n:,}'.replace(',', '.')


def pct_str(x):
    return f'{x:.1f}%'.replace('.', ',')


# Rich inline markup: [[text|b r c hl]]
TOKEN = re.compile(r'\[\[(.+?)\|([^\]]*)\]\]')
COLORS = {'r': RED, 'n': NAVY, 't': TEAL, 'm': MUTED, 'w': WHITE, 'g': GREEN,
          'k': INK, 'a': AMBER, 'p': PURPLE,
          'v1': VC[0], 'v2': VC[1], 'v3': VC[2], 'v4': VC[3]}
HLS = {'hr': PINK, 'ht': TEAL_L, 'ha': AMBER_L, 'hg': GREEN_L, 'hb': ICE, 'hp': PURP_L}


def parse(text):
    out, pos = [], 0
    for m in TOKEN.finditer(text):
        if m.start() > pos:
            out.append((text[pos:m.start()], set()))
        out.append((m.group(1), set(m.group(2).split())))
        pos = m.end()
    if pos < len(text):
        out.append((text[pos:], set()))
    return out


def set_run(run, text, size, color, bold, font, styles=()):
    run.text = text
    f = run.font
    f.size = Pt(size)
    f.bold = bold or ('b' in styles)
    f.italic = 'i' in styles
    c = color
    for k in styles:
        if k in COLORS:
            c = COLORS[k]
    f.color.rgb = rgb(c)
    fn = MONO if 'c' in styles else font
    f.name = fn
    rPr = run._r.get_or_add_rPr()
    for k in styles:
        if k in HLS:
            latin = rPr.find(qn('a:latin'))
            hl = etree.SubElement(rPr, qn('a:highlight'))
            clr = etree.SubElement(hl, qn('a:srgbClr'))
            clr.set('val', HLS[k])
            if latin is not None:
                latin.addprevious(hl)
    for tag in ('a:ea', 'a:cs'):
        if rPr.find(qn(tag)) is None:
            e = etree.SubElement(rPr, qn(tag))
            e.set('typeface', fn)


def fill_tf(tf, text, size=16, color=INK, bold=False, align='l', font=FONT,
            spacing=1.05, after=0, line_marks=True):
    tf.word_wrap = True
    lines = text.split('\n') if isinstance(text, str) else text
    for i, line in enumerate(lines):
        p = tf.paragraphs[0] if i == 0 else tf.add_paragraph()
        p.alignment = {'l': PP_ALIGN.LEFT, 'c': PP_ALIGN.CENTER, 'r': PP_ALIGN.RIGHT}[align]
        p.line_spacing = spacing
        p.space_after = Pt(after)
        c, b = color, bold
        if line_marks and line and line[0] in '!~^@':
            mark, line = line[0], line[1:]
            c, b = {'!': (RED, True), '~': ('8B99A8', False), '^': (NAVY, True), '@': (TEAL, True)}[mark]
        if line == '':
            r = p.add_run()
            set_run(r, ' ', size, c, b, font)
            continue
        for seg, st in parse(line):
            r = p.add_run()
            set_run(r, seg, size, c, b, font, st)


def tb(s, x, y, w, h, text, size=16, color=INK, bold=False, align='l', anchor='m',
       font=FONT, fill=None, line=None, lw=1.0, shape=None, inset=0.07, spacing=1.05,
       after=0, radius=None, name=None):
    if fill is None and line is None and shape is None:
        sp = s.shapes.add_textbox(In(x), In(y), In(w), In(h))
    else:
        sp = s.shapes.add_shape(shape or (MSO_SHAPE.ROUNDED_RECTANGLE if radius else MSO_SHAPE.RECTANGLE),
                                In(x), In(y), In(w), In(h))
        if radius is not None and sp.adjustments and len(sp.adjustments):
            sp.adjustments[0] = radius
        if fill:
            sp.fill.solid()
            sp.fill.fore_color.rgb = rgb(fill)
        else:
            sp.fill.background()
        if line:
            sp.line.color.rgb = rgb(line)
            sp.line.width = Pt(lw)
        else:
            sp.line.fill.background()
        sp.shadow.inherit = False
    if name:
        sp.name = name
    tf = sp.text_frame
    tf.auto_size = None
    tf.margin_left = tf.margin_right = In(inset)
    tf.margin_top = tf.margin_bottom = In(0.03)
    tf.vertical_anchor = {'t': MSO_ANCHOR.TOP, 'm': MSO_ANCHOR.MIDDLE, 'b': MSO_ANCHOR.BOTTOM}[anchor]
    fill_tf(tf, text, size, color, bold, align, font, spacing, after)
    return sp


def rect(s, x, y, w, h, fill, line=None, shape=MSO_SHAPE.RECTANGLE, lw=1.0, radius=None):
    sp = s.shapes.add_shape(shape, In(x), In(y), In(w), In(h))
    if radius is not None and sp.adjustments and len(sp.adjustments):
        sp.adjustments[0] = radius
    if fill:
        sp.fill.solid()
        sp.fill.fore_color.rgb = rgb(fill)
    else:
        sp.fill.background()
    if line:
        sp.line.color.rgb = rgb(line)
        sp.line.width = Pt(lw)
    else:
        sp.line.fill.background()
    sp.shadow.inherit = False
    return sp


def card(s, x, y, w, h, fill=BG, line=LINE, accent=None, radius=0.05):
    sp = rect(s, x, y, w, h, fill, line, MSO_SHAPE.ROUNDED_RECTANGLE, 1.0, radius)
    if accent:
        rect(s, x, y, w, 0.08, accent)
    return sp


def pill(s, x, y, w, h, text, fill=NAVY, color=WHITE, size=14, bold=True, font=FONT):
    return tb(s, x, y, w, h, text, size, color, bold, 'c', 'm', font, fill, radius=0.45, inset=0.04)


def code(s, x, y, w, h, text, size=13, fill=BG, color=INK, anchor='t', line=LINE, spacing=1.02, inset=0.14):
    sp = tb(s, x, y, w, h, text, size, color, False, 'l', anchor, MONO, fill, line, 0.9,
            radius=0.04, inset=inset, spacing=spacing)
    sp.text_frame.margin_top = sp.text_frame.margin_bottom = In(0.08)
    return sp


def arrow(s, x1, y1, x2, y2, color=NAVY, w=1.8, dash=False, head=True):
    c = s.shapes.add_connector(MSO_CONNECTOR.STRAIGHT, In(x1), In(y1), In(x2), In(y2))
    c.line.color.rgb = rgb(color)
    c.line.width = Pt(w)
    ln = c.line._get_or_add_ln()
    if dash:
        d = etree.SubElement(ln, qn('a:prstDash'))
        d.set('val', 'dash')
    if head:
        t = etree.SubElement(ln, qn('a:tailEnd'))
        t.set('type', 'triangle')
        t.set('w', 'med')
        t.set('len', 'med')
    return c


def line_seg(s, x1, y1, x2, y2, color=LINE, w=1.2, dash=False):
    return arrow(s, x1, y1, x2, y2, color, w, dash, head=False)


def table(s, x, y, w, rows, colw, rowh=0.44, size=14, header_fill=NAVY, fills=None,
          aligns=None, fonts=None, bold_cols=(), header_size=None, colors=None):
    nr, nc = len(rows), len(rows[0])
    gf = s.shapes.add_table(nr, nc, In(x), In(y), In(w), In(rowh * nr))
    t = gf.table
    tblPr = t._tbl.tblPr
    tblPr.set('bandRow', '0')
    tblPr.set('firstRow', '1')
    sid = tblPr.find(qn('a:tableStyleId'))
    if sid is None:
        sid = etree.SubElement(tblPr, qn('a:tableStyleId'))
    sid.text = '{5940675A-B579-460E-94D1-54222C63F5DA}'
    tot = sum(colw)
    for j, cw in enumerate(colw):
        t.columns[j].width = Emu(int(In(w) * cw / tot))
    for i in range(nr):
        t.rows[i].height = In(rowh)
        for j in range(nc):
            cell = t.cell(i, j)
            cell.margin_left = cell.margin_right = In(0.08)
            cell.margin_top = cell.margin_bottom = In(0.02)
            cell.vertical_anchor = MSO_ANCHOR.MIDDLE
            if i == 0:
                fc, col, b, sz = header_fill, WHITE, True, header_size or size
            else:
                fc = (fills[i][j] if isinstance(fills[i], (list, tuple)) else fills[i]) if fills else (WHITE if i % 2 else BG)
                col = colors[i][j] if colors else INK
                b, sz = j in bold_cols, size
            cell.fill.solid()
            cell.fill.fore_color.rgb = rgb(fc)
            al = aligns[j] if aligns else 'l'
            fn = fonts[j] if (fonts and i > 0) else FONT
            cell.text_frame.word_wrap = True
            fill_tf(cell.text_frame, rows[i][j], sz, col, b, al, fn, line_marks=False)
            tcPr = cell._tc.get_or_add_tcPr()
            for side in ('a:lnL', 'a:lnR', 'a:lnT', 'a:lnB'):
                ln = etree.SubElement(tcPr, qn(side))
                ln.set('w', '9525')
                sf = etree.SubElement(ln, qn('a:solidFill'))
                c = etree.SubElement(sf, qn('a:srgbClr'))
                c.set('val', 'D8E0EA')
            fillel = tcPr.find(qn('a:solidFill'))
            if fillel is not None:
                tcPr.remove(fillel)
                tcPr.append(fillel)
    return t


def bar_chart(s, x, y, w, h, cats, vals, colors, labels, label_size=15, cat_size=14,
              horizontal=False, gap=55, maxv=None):
    cd = CategoryChartData()
    cd.categories = cats
    cd.add_series('S', vals)
    kind = XL_CHART_TYPE.BAR_CLUSTERED if horizontal else XL_CHART_TYPE.COLUMN_CLUSTERED
    ch = s.shapes.add_chart(kind, In(x), In(y), In(w), In(h), cd).chart
    ch.has_legend = False
    ch.has_title = False
    ch.font.name = FONT
    ch.font.size = Pt(cat_size)
    plot = ch.plots[0]
    plot.gap_width = gap
    plot.vary_by_categories = False
    ser = plot.series[0]
    for i, pt in enumerate(ser.points):
        pt.format.fill.solid()
        pt.format.fill.fore_color.rgb = rgb(colors[i])
        pt.format.line.fill.background()
        dl = pt.data_label
        dl.has_text_frame = True
        dl.text_frame.text = labels[i]
        dl.position = XL_LABEL_POSITION.OUTSIDE_END
        r = dl.text_frame.paragraphs[0].runs[0]
        r.font.size = Pt(label_size)
        r.font.bold = True
        r.font.name = FONT
        r.font.color.rgb = rgb(colors[i] if colors[i] in (RED, TEAL) else INK)
    va = ch.value_axis
    va.has_major_gridlines = False
    va.visible = False
    va.minimum_scale = 0
    if maxv:
        va.maximum_scale = maxv
    ca = ch.category_axis
    ca.major_tick_mark = XL_TICK_MARK.NONE
    ca.tick_labels.font.size = Pt(cat_size)
    ca.tick_labels.font.bold = True
    ca.tick_labels.font.color.rgb = rgb(INK)
    ca.format.line.color.rgb = rgb('A9B6C4')
    if horizontal:
        ca.reverse_order = True
    return ch


# ---------------------------------------------------------------- Deck setup
prs = Presentation(TEMPLATE)
sld = prs.slides._sldIdLst
orig = list(prs.slides)
cover, title_slide = orig[0], orig[1]
for _ in range(7):
    el = list(sld)[2]
    prs.part.drop_rel(el.get(qn('r:id')))
    sld.remove(el)
CONTENT_LAYOUT = prs.slide_masters[2].slide_layouts[0]
THANKS_LAYOUT = prs.slide_masters[7].slide_layouts[0]
pno = [2]


def notes(s, text):
    s.notes_slide.notes_text_frame.text = text


def page(title, badge='', note=''):
    s = prs.slides.add_slide(CONTENT_LAYOUT)
    pno[0] += 1
    tb(s, 0.36, 0.08, 10.6, 0.52, title, 22, WHITE, True, 'l', 'm', name='Tiêu đề')
    if badge:
        pill(s, 11.05, 0.14, 1.9, 0.38, badge, fill=RED, color=WHITE, size=12)
    tb(s, 12.2, 6.72, 0.8, 0.30, str(pno[0]), 12, NAVY, True, 'r', 'm', name='Số trang')
    if note:
        notes(s, note)
    return s


def footer_bar(s, text, y=6.08, fill=ICE, border=NAVY):
    rect(s, 0.45, y, 0.1, 0.52, border)
    tb(s, 0.55, y, 12.35, 0.52, text, 16, INK, False, 'l', 'm', fill=fill, inset=0.18)


# ================================================================ Slide 1: Cover
notes(cover, 'Em chào thầy và các bạn. Em là Đỗ Khắc Hoàng, MSSV 20235721. Hôm nay em xin trình bày bài tập lớn: Dịch ngôn ngữ KPL sang hợp ngữ RISC-V (RV32IM).')

# ================================================================ Slide 2: Title
sh = {x.name: x for x in title_slide.shapes}
t1 = sh['CustomShape 1']
t1.left, t1.top, t1.width, t1.height = In(0.75), In(1.52), In(8.6), In(0.95)
t1.text_frame.vertical_anchor = MSO_ANCHOR.MIDDLE
fill_tf(t1.text_frame, 'Dịch KPL sang RISC-V (RV32IM)', 34, RED, True)
t2 = sh['CustomShape 2']
t2.left, t2.top, t2.width, t2.height = In(0.75), In(2.58), In(7.5), In(3.6)
t2.text_frame.vertical_anchor = MSO_ANCHOR.TOP
fill_tf(t2.text_frame,
        '^Tiến hóa 4 phiên bản sinh mã: từ máy ngăn xếp đến AST, mã 3 địa chỉ và tô màu thanh ghi\n'
        'Bài tập lớn môn Chương trình dịch (IT3323)\n'
        '\n'
        '^Sinh viên:   Đỗ Khắc Hoàng\n'
        'MSSV:         20235721\n'
        'Mã lớp:       171162\n'
        'Giảng viên: TS. Trần Vĩnh Đức', 17, '3D4B5A', False, spacing=1.18, after=2)
t2.text_frame.paragraphs[0].runs[0].font.size = Pt(19)
sh['CustomShape 3'].text_frame.text = ''
notes(title_slide, 'Bài trình bày so sánh 4 phiên bản sinh mã RISC-V, tập trung phân tích kiến trúc V4 gồm cây cú pháp AST, mã ba địa chỉ TAC, phân tích thời gian sống và tô màu thanh ghi.')

# ================================================================ Slide 3: Lộ trình
s = page('Lộ trình trình bày', 'TỔNG QUAN',
         'Bài gồm 4 phần chính: Đặt bài toán và so sánh 4 phiên bản; giải phẫu kiến trúc 5 tầng của V4; đối chiếu cận cảnh từng đoạn mã RISC-V; và kết quả đo đạc kiểm chứng trên 31 chương trình cùng demo chạy trực tiếp.')
road = [
    ('01', 'Bài toán & 4 phiên bản', 'Giữ nguyên bộ phân tích KPL.\nTiến hóa V1 → V4 trên ví dụ x := x + 10.', NAVY),
    ('02', 'Kiến trúc 5 tầng của V4', 'Cây AST → Mã 3 địa chỉ (TAC) →\nLiveness → Đồ thị xung đột → RV32IM.', TEAL),
    ('03', 'So sánh cận cảnh mã máy', 'Theo dõi chương trình Tich (nhập 5 → 120)\nvà ngoại lệ tham biến Swap (9, 2).', NAVY),
    ('04', 'Đo đạc, kiểm chứng & Demo', '31 chương trình KPL, 120 biểu thức sinh\nngẫu nhiên và chạy thật trên RARS 1.6.', RED),
]
for k, (num, head, desc, col) in enumerate(road):
    x = 0.45 + k * 3.16
    card(s, x, 1.15, 2.98, 3.25, WHITE, LINE, accent=col, radius=0.06)
    pill(s, x + 0.2, 1.42, 0.72, 0.44, num, fill=col, size=17)
    tb(s, x + 0.2, 2.0, 2.58, 0.65, head, 18, col, True, 'l', 't')
    tb(s, x + 0.2, 2.75, 2.58, 1.4, desc, 14.5, INK, False, 'l', 't', spacing=1.18)

# KPI strip
kpis = [
    (f'−{pct_str(TOTAL_PCT)}', f'Tổng dung lượng mã ({vn(TOTAL[0])} → {vn(TOTAL[3])} B)', RED, PINK),
    ('13 → 1', 'Số lệnh RISC-V cho câu gán x := x + 10', TEAL, TEAL_L),
    (f'{TICH_EXE[0]} → {TICH_EXE[3]}', 'Số lệnh RARS thực thi cho Tich (n = 5)', NAVY, ICE),
    ('152 / 152', 'Ca kiểm thử xác định khớp máy ảo gốc', GREEN, GREEN_L),
]
for k, (val, lab, col, bg) in enumerate(kpis):
    x = 0.45 + k * 3.16
    rect(s, x, 4.72, 2.98, 1.75, bg, None, MSO_SHAPE.ROUNDED_RECTANGLE, radius=0.08)
    tb(s, x + 0.1, 4.86, 2.78, 0.72, val, 30, col, True, 'c')
    tb(s, x + 0.14, 5.6, 2.7, 0.78, lab, 13.5, INK, False, 'c', 't', spacing=1.12)

# ================================================================ Slide 4: Bài toán
s = page('Bài toán: chuyển đích sinh mã KPL sang RV32IM', 'PHẦN 1',
         'Trình biên dịch KPL gốc sinh mã máy ngăn xếp và chạy bằng máy ảo. Mục tiêu là giữ nguyên phần tách từ tố và kiểm tra ngữ nghĩa của KPL, thay phần sinh mã để xuất tệp hợp ngữ RISC-V (.s) chạy trên RARS 1.6. Máy ảo gốc được giữ làm đáp án đối chiếu.')
tb(s, 0.45, 0.96, 12.4, 0.46, 'Giữ nguyên bộ đọc và kiểm tra lỗi KPL — thay tầng sinh mã sang hợp ngữ RISC-V (.s)', 18, NAVY, True, 'c')

rows_flow = [
    ('Trình dịch gốc', ['Mã nguồn KPL', 'kplc gốc', 'Mã ngăn xếp (.bin)', 'Máy ảo kplrun'], [ICE, ICE, BG, BG], [NAVY, NAVY, MUTED, MUTED]),
    ('Mục tiêu (V1–V4)', ['Mã nguồn KPL', 'kplc mới (V1–V4)', 'Hợp ngữ RV32IM (.s)', 'RARS 1.6'], [ICE, TEAL_L, NAVY, PINK], [NAVY, TEAL, WHITE, RED]),
]
ws = [2.1, 2.55, 2.85, 2.15]
for r, (lbl, nds, fcs, tcs) in enumerate(rows_flow):
    y = 1.68 + r * 1.28
    tb(s, 0.45, y, 2.1, 0.82, lbl, 17, RED if r else NAVY, True, 'l')
    x = 2.65
    for k, (nd, w, fc, tc) in enumerate(zip(nds, ws, fcs, tcs)):
        tb(s, x, y, w, 0.82, nd, 15.5, tc, True, 'c', 'm', fill=fc, line=LINE if fc in (BG, WHITE) else None, radius=0.14)
        if k:
            arrow(s, x - 0.34, y + 0.41, x - 0.04, y + 0.41, NAVY if r else MUTED)
        x += w + 0.38

# 3 principle cards
prin = [
    ('Không sửa luật KPL', 'Giữ nguyên byte-to-byte: reader.c, scanner.c, token.c, charcode.c, semantics.c → thông báo lỗi giống bản gốc 100%.', NAVY),
    ('Hợp ngữ chuẩn RV32IM', 'Sinh tệp .s thuần (32-bit Integer + Mul/Div), dùng dịch vụ ecall chuẩn của RARS 1.6, không nhúng máy ảo.', TEAL),
    ('Đúng trước, tối ưu sau', 'Mọi phiên bản V1–V4 phải in kết quả trùng từng ký tự với máy ảo gốc trên cùng dữ liệu đầu vào.', RED),
]
for k, (h, d, col) in enumerate(prin):
    x = 0.45 + k * 4.22
    card(s, x, 4.18, 4.02, 2.32, WHITE, LINE, accent=col, radius=0.06)
    tb(s, x + 0.2, 4.4, 3.62, 0.48, h, 17, col, True)
    tb(s, x + 0.2, 4.92, 3.62, 1.45, d, 14.5, INK, False, 'l', 't', spacing=1.18)

# ================================================================ Slide 5: 4 phiên bản
s = page('Bốn phiên bản tiến hóa: mỗi bước giải quyết một nút thắt', 'PHẦN 1',
         'Bảng tổng hợp 4 phiên bản. V1 dịch qua mã máy ngăn xếp, tốn 13 lệnh cho x := x + 10. V2 sinh trực tiếp nhưng vẫn dùng ô nhớ tạm, còn 10 lệnh. V3 giữ tạm trong t0–t3 và dùng lệnh tức thời addi, còn 3 lệnh. V4 áp dụng đầy đủ cây AST, mã 3 địa chỉ và phân tích thời gian sống để đưa biến vào s1–s11 và bỏ khung hàm lá, chỉ còn 1 lệnh.')
rows = [
    ['Phiên bản', 'Chiến lược sinh mã', 'Nút thắt còn lại', 'x nằm ở', 'x := x + 10'],
    ['V1', 'Dịch từng lệnh của máy ngăn xếp (mốc so sánh)', 'Lưu cả địa chỉ x lẫn mọi toán hạng tạm xuống khung', '16(s0)', '13 lệnh'],
    ['V2', 'Sinh trực tiếp khi phân tích, dùng ô nhớ tạm', 'Biết sẵn địa chỉ x, nhưng vẫn cần 8 lệnh lw / sw nháp', '16(s0)', '10 lệnh'],
    ['V3', 'Sinh trực tiếp + thanh ghi tạm t0–t3 + gộp hằng, addi', 'Biến cục bộ vẫn ở bộ nhớ → mỗi lần dùng phải lw / sw', '16(s0)', '3 lệnh'],
    ['V4 (Đề xuất)', 'Cây AST → Mã 3 địa chỉ (TAC) → Liveness & Tô màu\nthanh ghi (s1–s11) + Bỏ khung hàm lá + Bỏ hàm chết', 'Mảng, biến truyền VAR và biến lồng phạm vi vẫn ở bộ nhớ', 's1', '1 lệnh'],
]
fills = [None, [VT[0], WHITE, WHITE, WHITE, VT[0]], [VT[1], BG, BG, BG, VT[1]],
         [VT[2], WHITE, WHITE, WHITE, VT[2]], [PINK, PINK, PINK, PINK, PINK]]
cols = [None, [VC[0], INK, INK, MUTED, VC[0]], [VC[1], INK, INK, MUTED, VC[1]],
        [VC[2], INK, INK, MUTED, VC[2]], [RED, RED, INK, RED, RED]]
table(s, 0.45, 1.05, 12.45, rows, [1.5, 4.7, 3.6, 1.2, 1.45], rowh=0.92, size=14.5,
      fills=fills, colors=cols, bold_cols=(0, 3, 4), aligns=['c', 'l', 'l', 'c', 'c'], header_size=15)
footer_bar(s, 'Điểm đột phá của V4: chuyển từ [[sinh mã cục bộ từng dòng|b]] sang [[phân tích toàn hàm qua AST + TAC + Liveness|b r]] để tái sử dụng thanh ghi.', y=5.95, fill=PINK, border=RED)

# ================================================================ Slide 6: Ẩn dụ Đầu bếp
s = page('Hình dung trực quan: Đầu bếp, Mặt thớt và Tủ lạnh', 'PHẦN 1',
         'Thay vì thuật ngữ khô khan, ta hình dung CPU như người đầu bếp: Thanh ghi là mặt thớt trước mặt (nhỏ nhưng chế biến ngay được), còn Bộ nhớ là tủ lạnh ở góc bếp (chứa nhiều nhưng mỗi lần lấy lw hay cất sw đều phải đi lại). Với món nêm thêm 10g gia vị vào tô đang có 7g: V1 đi tủ lạnh 10 lần, V4 để luôn tô trên mặt thớt nên chỉ cần 1 thao tác.')
tb(s, 0.45, 0.94, 12.45, 0.5, 'CPU = Đầu bếp   ·   [[Thanh ghi = Mặt thớt trước mặt|b t]]   ·   [[Bộ nhớ = Tủ lạnh ở góc bếp|b n]]   (lw = lấy ra, sw = cất vào)',
   17, INK, False, 'c')
cards = [
    ('V1 · 13 lệnh', '10 lần mở tủ lạnh', 'Ghi cả nhãn ngăn tủ, mở tủ cất 7g, cất 10g, lấy lại cả hai ra trộn, cất vào ngăn tạm, rồi lại chuyển sang ngăn chính.', VC[0], VT[0]),
    ('V2 · 10 lệnh', '8 lần mở tủ lạnh', 'Nhớ sẵn tô ở ngăn nào (bỏ ghi nhãn), nhưng vẫn mở tủ cất từng nguyên liệu nháp rồi mới đem trộn.', VC[1], VT[1]),
    ('V3 · 3 lệnh', '2 lần mở tủ lạnh', 'Mở tủ lấy tô 7g lên thớt (lw), nêm thẳng 10g (addi), rồi bê tô 17g đi cất lại vào tủ (sw).', VC[2], VT[2]),
    ('V4 · 1 lệnh', '0 lần mở tủ lạnh!', 'Biết tô này còn dùng ngay tiếp theo nên giữ luôn trên mặt thớt (s1) — chỉ nêm thẳng 10g là xong!', RED, PINK),
]
for k, (tag, sub, desc, col, bg) in enumerate(cards):
    x = 0.45 + k * 3.16
    card(s, x, 1.62, 2.98, 4.18, bg if k == 3 else WHITE, col if k == 3 else LINE, accent=col, radius=0.06)
    pill(s, x + 0.35, 1.92, 2.28, 0.48, tag, fill=col, size=17)
    tb(s, x + 0.15, 2.58, 2.68, 0.46, sub, 16, col, True, 'c')
    line_seg(s, x + 0.4, 3.1, x + 2.58, 3.1, LINE, 1.0)
    tb(s, x + 0.18, 3.25, 2.62, 2.35, desc, 14.5, INK, False, 'c', 't', spacing=1.2)
footer_bar(s, 'Ví dụ thực tế [[x := x + 10|c b]] với đầu vào [[7|b r]] → kết quả [[17|b r]]: giảm từ [[10 lệnh lw/sw|b]] xuống còn [[0 lệnh lw/sw|b r]].', y=6.02, fill=TEAL_L, border=TEAL)

# ================================================================ Slide 7: Mã RISC-V cho x := x + 10
s = page('So sánh mã RISC-V của 4 phiên bản cho x := x + 10', 'PHẦN 1',
         'Đây là mã hợp ngữ thật do 4 trình dịch sinh ra cho đúng một dòng x := x + 10 trong demo_tang.kpl. Màu đỏ là các lệnh đọc ghi bộ nhớ lw và sw. Từ 13 lệnh ở V1 giảm xuống 10 lệnh ở V2, 3 lệnh ở V3 và đúng 1 lệnh addi s1, s1, 10 ở V4.')
c_v1 = ('addi t5, s0, 16\n[[sw|b r]]   t5, 20(s0)\n[[lw|b r]]   t5, 16(s0)\n[[sw|b r]]   t5, 24(s0)\nli   t5, 10\n'
        '[[sw|b r]]   t5, 28(s0)\n[[lw|b r]]   t5, 24(s0)\n[[lw|b r]]   t6, 28(s0)\nadd  t5, t5, t6\n[[sw|b r]]   t5, 24(s0)\n'
        '[[lw|b r]]   t5, 20(s0)\n[[lw|b r]]   t6, 24(s0)\n[[sw|b r]]   t6, 0(t5)')
c_v2 = ('[[lw|b r]]   t5, 16(s0)\n[[sw|b r]]   t5, 20(s0)\nli   t5, 10\n[[sw|b r]]   t5, 24(s0)\n'
        '[[lw|b r]]   t5, 20(s0)\n[[lw|b r]]   t6, 24(s0)\nadd  t5, t5, t6\n[[sw|b r]]   t5, 20(s0)\n'
        '[[lw|b r]]   t5, 20(s0)\n[[sw|b r]]   t5, 16(s0)')
c_v3 = '[[lw|b r]]   t0, 16(s0)\n[[addi|b t]] t0, t0, 10\n[[sw|b r]]   t0, 16(s0)'
c_v4 = '# x giữ trong s1\n[[addi s1, s1, 10|b r]]'

cols4 = [
    ('V1 · 13 lệnh (10 lw/sw)', c_v1, VC[0], BG, 12.2),
    ('V2 · 10 lệnh (8 lw/sw)', c_v2, VC[1], BG, 12.5),
    ('V3 · 3 lệnh (2 lw/sw)', c_v3, VC[2], BG, 14.5),
    ('V4 · 1 lệnh (0 lw/sw)', c_v4, RED, PINK, 15.5),
]
for k, (hdr, txt, col, bg, sz) in enumerate(cols4):
    x = 0.45 + k * 3.16
    pill(s, x, 1.0, 2.98, 0.46, hdr, fill=col, size=14)
    code(s, x, 1.56, 2.98, 4.18, txt, size=sz, fill=bg, line=col if k == 3 else LINE, anchor='m' if k >= 2 else 't', spacing=1.08)

footer_bar(s, f'Cả chương trình demo_tang.kpl (nhập 7 → in 17): V1 {TANG_BYT[0]} B ({TANG_EXE[0]} lệnh chạy)  →  V4 [[{TANG_BYT[3]} B ({TANG_EXE[3]} lệnh chạy)|b r]].', y=5.98, fill=ICE, border=NAVY)

# ================================================================ Slide 8: Ví dụ Tich + 2 biểu đồ
s = page('Ví dụ chính: Tich (nhập 5 → in 120) và hiệu năng 4 phiên bản', 'PHẦN 2',
         'Chương trình Tich có đủ vòng lặp for, câu if, phép nhân và gọi hàm Tang(x) = x + 1. Nhập 5 chỉ nhân các giá trị khi i > 2, tức là Tang(3)*Tang(4)*Tang(5) = 4*5*6 = 120. Biểu đồ cho thấy V4 chỉ chạy 56 lệnh (giảm 85% so với V1) và mã máy chỉ còn 96 byte (giảm 81%).')
src_tich = (
    'program Tich;\n'
    'var n : integer; i : integer; p : integer;\n\n'
    '@function Tang(x : integer) : integer;\n'
    '@begin Tang := x + 1 end;\n\n'
    'begin\n'
    '  n := READI;  p := 1;\n'
    '^  for i := 1 to n do\n'
    '!    if i > 2 then p := p * Tang(i);\n'
    '  call WRITEI(p); call WRITELN\n'
    'end.'
)
tb(s, 0.45, 0.94, 5.45, 0.38, 'tests/tich.kpl', 15, NAVY, True, 'l', font=MONO)
code(s, 0.45, 1.34, 5.45, 3.35, src_tich, size=13, fill=BG, anchor='m', spacing=1.08)

# Trace box under code
card(s, 0.45, 4.86, 5.45, 1.65, WHITE, LINE, accent=RED, radius=0.06)
tb(s, 0.65, 5.02, 5.05, 0.42, 'Theo dõi khi nhập [[n = 5|b r]]:  Tang(x) = x + 1', 15, NAVY, True)
tb(s, 0.65, 5.46, 5.05, 0.92, 'i = 1, 2: bỏ qua (i ≤ 2)\ni = 3, 4, 5:  p = 1 × [[4|b t]] × [[5|b t]] × [[6|b t]] = [[120|b r]]', 15, INK, False, 'l', 't', spacing=1.2)

# Right side: 2 charts stacked or side by side
tb(s, 6.18, 0.94, 3.25, 0.42, 'Lệnh thực thi (n = 5)', 15.5, NAVY, True, 'c')
bar_chart(s, 6.15, 1.38, 3.3, 4.35, ['V1', 'V2', 'V3', 'V4'], TICH_EXE, VC, [str(v) for v in TICH_EXE], 15, 14, maxv=440)
tb(s, 9.65, 0.94, 3.25, 0.42, 'Kích thước .text (byte)', 15.5, NAVY, True, 'c')
bar_chart(s, 9.62, 1.38, 3.3, 4.35, ['V1', 'V2', 'V3', 'V4'], TICH_BYT, VC, [f'{v} B' for v in TICH_BYT], 14, 14, maxv=580)

tb(s, 6.2, 5.82, 6.7, 0.7, f'Cả 4 bản đều in [[120|b r]]. V4 giảm [[{pct_str(100*(1-TICH_EXE[3]/TICH_EXE[0]))}|b r]] số lệnh chạy và [[{pct_str(100*(1-TICH_BYT[3]/TICH_BYT[0]))}|b t]] dung lượng mã!', 14.5, INK, False, 'c', fill=PINK, radius=0.14)

# ================================================================ Slide 9: Kiến trúc 5 tầng V4
s = page('Kiến trúc 5 tầng của V4: tách biệt phân tích và sinh mã', 'PHẦN 2',
         'Khác với V2 và V3 sinh lệnh ngay trong lúc phân tích, V4 tổ chức theo chuẩn trình biên dịch hiện đại gồm 5 tầng: parser dựng cây AST, ir hạ xuống mã 3 địa chỉ TAC, regalloc phân tích thời gian sống và tô màu thanh ghi, cuối cùng riscv xuất hợp ngữ. Nhờ vậy toàn bộ trình dịch rõ ràng, có cờ -ast và -ir để kiểm tra từng bước.')
stages = [
    ('1', 'parser.c', 'Đọc KPL & kiểm tra\ncú pháp, ngữ nghĩa', BG, NAVY),
    ('2', 'ast.c', 'Dựng cây cú pháp\n(AST) + escape analysis', ICE, NAVY),
    ('3', 'ir.c', 'Hạ xuống mã 3 địa chỉ\n(TAC) + gộp hằng', TEAL_L, TEAL),
    ('4', 'regalloc.c', 'Phân tích Liveness &\nTô màu thanh ghi', PINK, RED),
    ('5', 'riscv.c', 'Xuất hợp ngữ RV32IM\nchạy trên RARS 1.6', NAVY, WHITE),
]
x = 0.45
for k, (num, fn, desc, fc, tc) in enumerate(stages):
    w = 2.26
    card(s, x, 1.08, w, 1.92, WHITE if fc != NAVY else NAVY, LINE if fc != NAVY else NAVY, accent=tc if fc != NAVY else RED, radius=0.07)
    pill(s, x + 0.14, 1.24, 0.42, 0.36, num, fill=RED if fc == NAVY else tc, size=13)
    tb(s, x + 0.62, 1.22, w - 0.72, 0.4, fn, 14.5, WHITE if fc == NAVY else tc, True, 'l', 'm', font=MONO)
    tb(s, x + 0.14, 1.72, w - 0.28, 1.15, desc, 13.5, WHITE if fc == NAVY else INK, False, 'l', 't', spacing=1.18)
    if k:
        arrow(s, x - 0.25, 2.04, x - 0.03, 2.04, NAVY, 2.0)
    x += w + 0.29

# File changes table below
frows = [
    ['Nhóm tệp', 'Tệp cụ thể trong Code_Version4', 'Vai trò'],
    ['Giữ nguyên (10 tệp)', 'reader, scanner, token, charcode, semantics (.c/.h)', 'Bảo toàn 100% từ vựng, kiểu và chẩn đoán lỗi gốc'],
    ['Sửa để dựng AST', 'parser.c, main.c, symtab.c/.h', 'Dựng cây AST thay vì sinh mã ngăn xếp; thêm cờ -ast, -ir, -dump'],
    ['Bỏ hẳn mã ngăn xếp', 'codegen.c/.h, instructions.c/.h', 'Loại bỏ hoàn toàn giao diện máy ảo ngăn xếp của V1'],
    ['Thêm tầng tối ưu mới', 'ast.c/.h, ir.c/.h, regalloc.c/.h, riscv.c/.h, emit.c', 'Dựng AST, tạo TAC, phân tích thời gian sống & phát RV32IM'],
]
ffills = [None, [BG, WHITE, WHITE], [ICE, BG, BG], [AMBER_L, WHITE, WHITE], [TEAL_L, TEAL_L, TEAL_L]]
fcols = [None, [NAVY, INK, INK], [NAVY, INK, INK], [AMBER, INK, INK], [TEAL, TEAL, INK]]
table(s, 0.45, 3.3, 12.45, frows, [2.35, 5.15, 4.95], rowh=0.62, size=13.5, fills=ffills, colors=fcols,
      bold_cols=(0,), fonts=[FONT, MONO, FONT], header_size=14)

# ================================================================ Slide 10: Tầng 1-2 Cây cú pháp AST
s = page('Tầng 1–2: Dựng cây cú pháp (AST) và đánh dấu biến', 'PHẦN 2',
         'Khi parser phân tích câu lệnh p := p * Tang(i), nó tạo một cây AST thật trong bộ nhớ. Bên trái là sơ đồ cây trực quan, bên phải là đầu ra thật của cờ -ast. Ngay trong lúc dựng cây, hàm astMarkAccess kiểm tra luôn xem biến có phải mảng, truyền VAR hay bị hàm lồng truy cập hay không.')
# Visual AST diagram on left
tb(s, 0.45, 0.94, 6.75, 0.4, 'Cây AST của câu gán  [[p := p * Tang(i)|c b r]]', 16.5, NAVY, True, 'c')
# Nodes
n_ass = tb(s, 3.05, 1.5, 1.65, 0.56, 'Assign', 16, WHITE, True, 'c', fill=NAVY, radius=0.18)
n_lhs = tb(s, 1.0, 2.55, 1.95, 0.56, 'Var(P, word=6)', 14, NAVY, True, 'c', font=MONO, fill=ICE, line=NAVY, radius=0.14)
n_mul = tb(s, 4.35, 2.55, 1.85, 0.56, 'Binary ( * )', 15, WHITE, True, 'c', font=MONO, fill=TEAL, radius=0.18)
n_rp  = tb(s, 2.7, 3.72, 1.9, 0.56, 'Var(P, word=6)', 13.5, NAVY, True, 'c', font=MONO, fill=ICE, line=NAVY, radius=0.14)
n_cal = tb(s, 5.05, 3.72, 1.95, 0.56, 'Call(TANG)', 14.5, RED, True, 'c', font=MONO, fill=PINK, line=RED, radius=0.18)
n_arg = tb(s, 5.05, 4.82, 1.95, 0.56, 'Var(I, word=5)', 13.5, AMBER, True, 'c', font=MONO, fill=AMBER_L, line=AMBER, radius=0.14)

arrow(s, 3.45, 2.06, 2.05, 2.53, NAVY, 1.8)
arrow(s, 4.3, 2.06, 5.15, 2.53, NAVY, 1.8)
arrow(s, 4.85, 3.11, 3.75, 3.70, TEAL, 1.8)
arrow(s, 5.55, 3.11, 5.95, 3.70, TEAL, 1.8)
arrow(s, 6.02, 4.28, 6.02, 4.80, RED, 1.8)

tb(s, 0.55, 3.35, 1.9, 0.8, 'Vế trái:\nđích nhận tích mới', 13, MUTED, False, 'c')
tb(s, 2.5, 4.42, 2.3, 0.85, 'Vế phải: đọc P cũ\ntrước khi gọi TANG', 13, MUTED, False, 'c')

# Real -ast output on right
tb(s, 7.45, 0.94, 5.45, 0.4, 'Đầu ra thật khi chạy  [[kplc tich.kpl tich.s -ast|c b t]]', 14.5, TEAL, True, 'l')
ast_txt = (
    'Program TICH (id=0, words=7)\n'
    '  Assign  Var(N) ← Call(READI)\n'
    '  Assign  Var(P) ← Int(1)\n'
    '  For(I)  Init: Int(1)  Limit: Var(N)\n'
    '    If(>)  Var(I), Int(2)\n'
    '    Then:\n'
    '!      Assign  Var(P)\n'
    '!        Binary(*)\n'
    '!          Var(P)\n'
    '!          Call(TANG) → Var(I)\n'
    '  CallStmt(WRITEI)  Var(P)\n'
    '@Function TANG (id=1, words=5)\n'
    '@  Assign Var(TANG) ← Binary(+)(Var(X), Int(1))'
)
code(s, 7.45, 1.38, 5.45, 4.32, ast_txt, size=12, fill=BG, spacing=1.08)
footer_bar(s, 'Dựng đủ toàn bộ cây AST của chương trình rồi mới tối ưu → biết chắc [[N, I, P|b t]] không bị lấy địa chỉ nên đủ điều kiện vào thanh ghi.', y=5.96, fill=TEAL_L, border=TEAL)

# ================================================================ Slide 11: Tầng 3 Mã ba địa chỉ (TAC)
s = page('Tầng 3: Hạ cây AST xuống Mã ba địa chỉ (TAC)', 'PHẦN 2',
         'Tệp ir.c duyệt cây AST và tạo mã ba địa chỉ (Three-Address Code). Mỗi lệnh có tối đa hai toán hạng đầu vào và một đích ghi kết quả. Các biến an toàn được gán thanh ghi ảo cố định như v0.N, v1.I, v2.P; kết quả gọi hàm Tang nằm ở thanh ghi ảo tạm v3.')
ir_txt = (
    '^program main():\n'
    '  [ 0] [[v0.N|b t ht]] := READI\n'
    '  [ 1] [[v2.P|b n hb]] := 1\n'
    '  [ 2] [[v1.I|b a ha]] := 1\n'
    'L0:\n'
    '  [ 4] if [[v1.I|b a ha]] > [[v0.N|b t ht]] goto L1\n'
    '  [ 5] if [[v1.I|b a ha]] <= 2 goto L2\n'
    '  [ 6] [[v3|b p hp]] := call TANG([[v1.I|b a ha]])\n'
    '  [ 7] [[v2.P|b n hb]] := [[v2.P|b n hb]] * [[v3|b p hp]]\n'
    'L2:\n'
    '  [ 9] [[v1.I|b a ha]] := [[v1.I|b a ha]] + 1\n'
    '  [10] goto L0\n'
    'L1:\n'
    '  [12] WRITEI [[v2.P|b n hb]]\n'
    '  [13] WRITELN\n\n'
    '^func TANG([[v1.X|b r hr]]):\n'
    '  [ 0] [[v0.TANG|b r hr]] := [[v1.X|b r hr]] + 1\n'
    '  [ 1] return [[v0.TANG|b r hr]]'
)
tb(s, 0.45, 0.94, 7.1, 0.38, 'Đầu ra thật khi chạy  [[kplc tich.kpl tich.s -ir|c b t]]', 14.5, TEAL, True)
code(s, 0.45, 1.35, 7.1, 5.2, ir_txt, size=13, fill=WHITE, line=LINE, spacing=1.08)

feats = [
    ('Thanh ghi ảo có tên', 'Biến cục bộ an toàn trở thành thanh ghi ảo bền vững (v0.N, v1.I, v2.P); kết quả trung gian dùng thanh ghi ảo tạm (v3).', TEAL),
    ('Gộp hằng & Đảo điều kiện', 'Biểu thức hằng như 3 * 4 được tính sẵn lúc dịch. Câu if i > 2 được đảo ngay thành nhánh bỏ qua if v1.I <= 2 goto L2.', NAVY),
    ('Ghi thẳng vào biến đích', 'v1.I := v1.I + 1 và v2.P := v2.P * v3 viết trực tiếp vào biến đích — không sinh biến tạm thừa.', RED),
]
for k, (h, d, col) in enumerate(feats):
    y = 1.35 + k * 1.75
    card(s, 7.82, y, 5.08, 1.56, BG, LINE, accent=col, radius=0.06)
    tb(s, 8.0, y + 0.16, 4.72, 0.42, h, 16, col, True)
    tb(s, 8.0, y + 0.6, 4.72, 0.88, d, 13.5, INK, False, 'l', 't', spacing=1.15)

# ================================================================ Slide 12: Tầng 4a Liveness Analysis
s = page('Tầng 4a: Phân tích thời gian sống (Liveness Analysis)', 'PHẦN 2',
         'regalloc.c chạy thuật toán luồng dữ liệu ngược trên đồ thị dòng điều khiển (CFG) cho tới khi hội tụ để biết sau mỗi dòng TAC, thanh ghi ảo nào còn cần dùng tiếp. Điểm mấu chốt nằm ở dòng [6] call TANG: cả v0.N, v1.I và v2.P đều đang sống qua lời gọi hàm nên bắt buộc dùng nhóm s1–s11, còn v3 chỉ sinh ra sau lời gọi nên dùng được t0.')
tb(s, 0.45, 0.92, 12.45, 0.44, 'Công thức ngược trên CFG:   [[liveIn[i] = use[i] ∪ (liveOut[i] \\ def[i])|c b n]]   ·   Ô tô màu = giá trị còn sống sau dòng lệnh', 15, INK, False, 'c')

lrows = [
    ['Dòng TAC trong main', 'v0.N', 'v1.I', 'v2.P', 'v3', 'Nhận xét của regalloc.c'],
    ['[0] v0.N := READI',            '●', '',  '',  '',  'v0.N bắt đầu sống'],
    ['[1] v2.P := 1',                '●', '',  '●', '',  'v2.P khởi tạo bằng 1'],
    ['[2] v1.I := 1',                '●', '●', '●', '',  'Cả 3 biến vòng lặp cùng sống'],
    ['[4] if v1.I > v0.N goto L1',   '●', '●', '●', '',  'Cần cả 3 cho thân lặp hoặc in P'],
    ['[5] if v1.I <= 2 goto L2',     '●', '●', '●', '',  'Nhánh bỏ qua vẫn cần N, I, P'],
    ['[6] v3 := call TANG(v1.I)',    '●', '●', '●', '●', 'N, I, P sống QUA lời gọi → cần s1–s11!'],
    ['[7] v2.P := v2.P * v3',        '●', '●', '●', '',  'Dùng xong v3 → v3 chết ngay tại đây'],
    ['[9] v1.I := v1.I + 1',         '●', '●', '●', '',  'Quay lại L0 nên N, I, P vẫn sống'],
    ['[12] WRITEI v2.P',             '',  '',  '',  '',  'In xong P → tất cả đã hết dùng'],
]
lfills = [None]
lcols = [None]
for idx, r in enumerate(lrows[1:], 1):
    is_call = (idx == 6)
    base = PINK if is_call else (WHITE if idx % 2 else BG)
    lfills.append([
        base,
        TEAL_L if r[1] else base,
        AMBER_L if r[2] else base,
        ICE if r[3] else base,
        PURP_L if r[4] else base,
        base,
    ])
    lcols.append([
        RED if is_call else INK,
        TEAL, AMBER, NAVY, PURPLE,
        RED if is_call else MUTED,
    ])
table(s, 0.45, 1.44, 12.45, lrows, [3.65, 0.85, 0.85, 0.85, 0.85, 5.4], rowh=0.44, size=13.5,
      fills=lfills, colors=lcols, bold_cols=(1, 2, 3, 4), aligns=['l', 'c', 'c', 'c', 'c', 'l'],
      fonts=[MONO, FONT, FONT, FONT, FONT, FONT], header_size=14)
footer_bar(s, 'Trong hàm lá [[TANG|c b]]: dòng [0] đọc v1.X rồi ghi v0.TANG; v1.X chết ngay tại đó → [[v0.TANG không xung đột với v1.X|b r]] → dùng chung [[a0|c b r]]!', y=6.02, fill=PINK, border=RED)

# ================================================================ Slide 13: Đồ thị xung đột & Tô màu thanh ghi
s = page('Tầng 4b: Đồ thị xung đột & Tô màu thanh ghi', 'PHẦN 2',
         'Từ kết quả thời gian sống, regalloc.c dựng đồ thị xung đột: hai thanh ghi ảo có cạnh nối khi chúng cùng sống tại một thời điểm nên không thể dùng chung thanh ghi vật lý. Trong main, 4 nút tạo thành 1 đồ thị đầy đủ K4 nên nhận 4 thanh ghi s1, s2, s3 và t0. Riêng hàm lá Tang, hai nút v1.X và v0.TANG không có cạnh nối nên được tô chung một màu a0.')
# Left card: main K4 interference graph
card(s, 0.45, 1.02, 6.2, 4.78, WHITE, LINE, accent=NAVY, radius=0.06)
tb(s, 0.65, 1.18, 5.8, 0.42, 'Đồ thị xung đột của [[main|c b n]] (4 đỉnh, 6 cạnh)', 16.5, NAVY, True, 'c')

# Draw edges first so nodes sit on top
# Centers: I(2.0, 2.45), P(5.1, 2.45), N(2.0, 4.55), v3(5.1, 4.55)
coords = {'I': (2.0, 2.45), 'P': (5.1, 2.45), 'N': (2.0, 4.55), 'v3': (5.1, 4.55)}
for a, b in [('I', 'P'), ('I', 'N'), ('I', 'v3'), ('P', 'N'), ('P', 'v3'), ('N', 'v3')]:
    line_seg(s, coords[a][0], coords[a][1], coords[b][0], coords[b][1], '94A3B8', 2.0)

nodes_m = [
    ('I',  'v1.I\n→ s1', AMBER, AMBER_L),
    ('P',  'v2.P\n→ s2', NAVY,  ICE),
    ('N',  'v0.N\n→ s3', TEAL,  TEAL_L),
    ('v3', 'v3\n→ t0',   PURPLE, PURP_L),
]
for key, lbl, col, bg in nodes_m:
    cx, cy = coords[key]
    tb(s, cx - 0.72, cy - 0.48, 1.44, 0.96, lbl, 15, col, True, 'c', 'm', font=MONO,
       fill=bg, line=col, lw=2.2, shape=MSO_SHAPE.OVAL)

tb(s, 0.7, 5.2, 5.7, 0.48, 'Xếp ưu tiên theo số lần dùng: I (5) → s1, P (4) → s2, N (2) → s3; tạm v3 → t0', 13, MUTED, False, 'c')

# Right top card: Tang (no edge -> coalesce a0!)
card(s, 6.95, 1.02, 5.95, 2.38, PINK, RED, accent=RED, radius=0.06)
tb(s, 7.15, 1.18, 5.55, 0.4, 'Hàm lá [[TANG|c b r]]: KHÔNG có cạnh xung đột!', 16.5, RED, True, 'c')
tb(s, 7.65, 1.82, 1.75, 0.9, 'v1.X\n→ a0', 15, RED, True, 'c', font=MONO, fill=WHITE, line=RED, lw=2.2, shape=MSO_SHAPE.OVAL)
tb(s, 10.45, 1.82, 1.75, 0.9, 'v0.TANG\n→ a0', 15, RED, True, 'c', font=MONO, fill=WHITE, line=RED, lw=2.2, shape=MSO_SHAPE.OVAL)
line_seg(s, 9.48, 2.27, 10.37, 2.27, RED, 1.8, dash=True)
tb(s, 9.3, 1.78, 1.25, 0.42, 'dùng chung', 12, RED, True, 'c')
tb(s, 7.2, 2.86, 5.45, 0.42, 'v1.X chết ngay khi tính xong v1.X + 1 → gộp cả hai vào a0, khung 0 byte!', 13.5, INK, False, 'c')

# Right bottom card: Register pool rules
card(s, 6.95, 3.6, 5.95, 2.2, BG, LINE, accent=TEAL, radius=0.06)
tb(s, 7.15, 3.76, 5.55, 0.4, 'Quy tắc tô màu thanh ghi của regalloc.c', 15.5, TEAL, True)
rules = (
    '• [[s1–s11|c b n]]: giá trị sống qua lời gọi hàm & biến bền vững.\n'
    '• [[t0–t3|c b p]]: giá trị tạm ngắn hạn (không tốn cất/khôi phục).\n'
    '• [[a0–a7|c b r]]: giữ tham số & kết quả ngay tại chỗ cho hàm lá.\n'
    '• [[Spill|b]]: nếu hết thanh ghi, chia sẻ ô tràn cho các nút không nối cạnh.'
)
tb(s, 7.15, 4.2, 5.55, 1.5, rules, 13.5, INK, False, 'l', 't', spacing=1.22)
footer_bar(s, 'Hết xung đột là tái sử dụng thanh ghi ngay — nếu chương trình có nhiều biến độc lập theo giai đoạn, chúng dùng chung thanh ghi được!', y=5.98, fill=ICE, border=NAVY)

# ================================================================ Slide 14: Tầng 5 — 6 lệnh gọi Tang(4)
s = page('Tầng 5: Luồng chạy 6 lệnh khi gọi Tang(4) ở V4', 'PHẦN 3',
         'Theo dõi từng lệnh thực thi của V4 cho câu gán p := p * Tang(i) ở lượt i = 4 (khi đó s1 = 4, s2 = 4). Bốn lệnh thuộc main và hai lệnh thuộc Tang. Không có bất kỳ lệnh đọc ghi bộ nhớ nào; trong lúc Tang cộng 1 trong a0 thì tích cũ 4 trong s2 vẫn còn nguyên vẹn.')
trows = [
    ['Bước', 'Nơi chạy', 'Lệnh RV32IM', 'a0', 's1 (i)', 's2 (p)', 't0 (tạm)', 'Diễn giải'],
    ['1', 'main', 'mv a0, s1',      '4', '4', '4', '—', 'Chép đối số i = 4 sang a0'],
    ['2', 'main', 'jal ra, P1_TANG','4', '4', '4', '—', 'Lưu địa chỉ về vào ra, nhảy sang Tang'],
    ['3', 'Tang', 'addi a0, a0, 1', '5', '4', '4', '—', 'Cộng trực tiếp trên a0: 4 + 1 = 5'],
    ['4', 'Tang', 'ret',            '5', '4', '4', '—', 'Trở về main (không phải đóng khung!)'],
    ['5', 'main', 'mv t0, a0',      '5', '4', '4', '5', 'Nhận kết quả 5 vào t0'],
    ['6', 'main', 'mul s2, s2, t0', '5', '4', '20','5', 'Nhân 4 × 5 = 20, ghi thẳng vào s2'],
]
tfills = [None]
tcols = [None]
for k in range(1, 7):
    in_tang = k in (3, 4)
    base = PINK if in_tang else (WHITE if k % 2 else BG)
    tfills.append([base, base, base, TEAL_L if k in (1, 3) else base, base, ICE if k == 6 else base, PURP_L if k == 5 else base, base])
    tcols.append([NAVY, RED if in_tang else NAVY, RED if in_tang else INK,
                  TEAL if k in (1, 3) else INK, INK, RED if k == 6 else INK, PURPLE if k == 5 else INK, INK])
table(s, 0.45, 1.05, 12.45, trows, [0.85, 0.95, 2.35, 0.65, 0.85, 0.85, 1.0, 4.9], rowh=0.66, size=14,
      fills=tfills, colors=tcols, bold_cols=(0, 2, 3, 5), aligns=['c', 'c', 'l', 'c', 'c', 'c', 'c', 'l'],
      fonts=[FONT, FONT, MONO, MONO, MONO, MONO, MONO, FONT], header_size=14)
footer_bar(s, 'Cộng 5 lệnh điều khiển vòng lặp (blt, li, bge, addi, j) → cả lượt i = 4 chỉ chạy [[11 lệnh|b r]]. Tổng cả chương trình với n = 5 là [[56 lệnh|b r]]!', y=5.95, fill=PINK, border=RED)

# ================================================================ Slide 15: So sánh cận cảnh if & mul
s = page('So sánh cận cảnh: rẽ nhánh i > 2 và nhân tích p * Tang(i)', 'PHẦN 3',
         'Slide này đặt trực tiếp mã RISC-V của V2, V3 và V4 cạnh nhau tại hai vị trí nóng nhất trong vòng lặp. Ở phía trên là kiểm tra i > 2: từ 5 lệnh ở V2 xuống 3 lệnh ở V3 và 2 lệnh ở V4. Ở phía dưới là nhân kết quả Tang vào p: V3 phải cất tạm tích cũ ra ô 28(s0) trước khi gọi hàm rồi đọc lại, còn V4 giữ p trong s2 nên chỉ cần 2 lệnh.')

# Top band: if i > 2
pill(s, 0.45, 0.96, 4.3, 0.4, '1. Kiểm tra điều kiện  if i > 2  (khi i = 4)', fill=NAVY, size=14)
if_cards = [
    ('V2 · 5 lệnh (2 lw + slt + bne + j)', 'lw  t5, 28(s0)\nlw  t6, 32(s0)\nslt t5, t6, t5\nbne t5, zero, L4\nj   L3', VC[1], BG),
    ('V3 · 3 lệnh (còn 1 lw)', 'lw  t0, 20(s0)\nli  t6, 2\nbge t6, t0, L2', VC[2], BG),
    ('V4 · 2 lệnh (0 lw/sw!)', 'li  t6, 2\n[[bge t6, s1, L2|b r]]', RED, PINK),
]
for k, (h, c, col, bg) in enumerate(if_cards):
    x = 0.45 + k * 4.22
    tb(s, x, 1.44, 4.02, 0.36, h, 13.5, col, True, 'l')
    code(s, x, 1.82, 4.02, 1.55, c, size=13, fill=bg, line=col if k == 2 else LINE, anchor='m', spacing=1.05)

# Bottom band: p := p * Tang(i)
pill(s, 0.45, 3.62, 5.2, 0.4, '2. Nhân kết quả Tang(4) = 5 với tích cũ p = 4', fill=TEAL, size=14)
mul_cards = [
    ('V1 · 4 lệnh (+ chép về p)', 'lw  t5, 36(s0)\nlw  t6, 40(s0)\nmul t5, t5, t6\nsw  t5, 36(s0)', VC[0], BG),
    ('V3 · 4 lệnh (phải cất p ra 28(s0))', 'lw  t0, 28(s0)  # lấy p đã cất\nmv  t1, a0\nmul t0, t0, t1\nsw  t0, 24(s0)  # ghi lại p', VC[2], BG),
    ('V4 · 2 lệnh (s2 giữ nguyên 4!)', 'mv  t0, a0\n[[mul s2, s2, t0|b r]]', RED, PINK),
]
for k, (h, c, col, bg) in enumerate(mul_cards):
    x = 0.45 + k * 4.22
    tb(s, x, 4.1, 4.02, 0.36, h, 13.5, col, True, 'l')
    code(s, x, 4.48, 4.02, 1.4, c, size=13, fill=bg, line=col if k == 2 else LINE, anchor='m', spacing=1.05)

footer_bar(s, 'Trong vòng lặp, V4 loại bỏ [[100% lệnh lw / sw|b r]] → vòng lặp càng nhiều lượt, lợi ích của V4 càng vượt trội.', y=6.04, fill=TEAL_L, border=TEAL)

# ================================================================ Slide 16: So sánh hàm Tang
s = page('So sánh thân hàm Tang(x) := x + 1: từ 24 lệnh còn 2 lệnh', 'PHẦN 3',
         'Hàm Tang chỉ tính x + 1, nhưng V1 mất 24 lệnh và V3 vẫn mất 14 lệnh vì phải dựng và thu hồi khung 32 byte (phần chữ mờ màu xám). V4 nhận diện Tang là hàm lá không dùng ô nhớ, không gọi hàm khác, và x với kết quả đều gộp vào a0 nên chỉ còn đúng 2 lệnh: addi a0, a0, 1 và ret.')
tang_v3 = (
    '~addi sp, sp, -32\n'
    '~sw   s0, 4(sp)\n'
    '~sw   ra, 8(sp)\n'
    '~sw   t5, 12(sp)\n'
    '~mv   s0, sp\n'
    'sw   a0, 16(s0)\n'
    'lw   t0, 16(s0)\n'
    'addi t0, t0, 1\n'
    'sw   t0, 0(s0)\n'
    'lw   a0, 0(s0)\n'
    '~lw   ra, 8(sp)\n'
    '~lw   s0, 4(sp)\n'
    '~addi sp, sp, 32\n'
    '~ret'
)
tb(s, 0.45, 0.94, 4.1, 0.42, 'V3 · 14 lệnh (khung 32 byte)', 16, VC[2], True, 'c')
code(s, 0.45, 1.4, 4.1, 4.35, tang_v3, size=12.5, fill=BG, spacing=1.06)

tb(s, 4.82, 0.94, 3.9, 0.42, 'V4 · 2 lệnh (khung 0 byte)', 16, RED, True, 'c')
code(s, 4.82, 1.4, 3.9, 1.48, 'P1_TANG:\n  # TANG -> a0, X -> a0\n[[  addi a0, a0, 1|b r]]\n[[  ret|b r]]', size=14, fill=PINK, line=RED, anchor='m', spacing=1.12)

card(s, 4.82, 3.1, 3.9, 2.65, WHITE, LINE, accent=TEAL, radius=0.06)
tb(s, 5.0, 3.26, 3.55, 0.4, '4 điều kiện để bỏ khung hàm:', 14.5, TEAL, True)
tb(s, 5.0, 3.7, 3.55, 1.95, '✔ Không gọi hàm khác (hàm lá)\n✔ Không có biến nào ở bộ nhớ\n✔ Không tràn thanh ghi tạm\n✔ Không dùng thanh ghi s1–s11', 13.5, INK, False, 'l', 't', spacing=1.32)

# Right chart: Tang instruction count across V1..V4
tb(s, 9.0, 0.94, 3.9, 0.42, 'Số lệnh của hàm Tang', 16, NAVY, True, 'c')
bar_chart(s, 8.95, 1.4, 3.95, 4.35, ['V1', 'V2', 'V3', 'V4'], [24, 21, 14, 2], VC, ['24', '21', '14', '2'], 16, 15, maxv=28)
footer_bar(s, 'Chữ xám bên trái là chi phí dựng / thu hồi khung (8 lệnh). V4 loại bỏ hoàn toàn: [[24 → 21 → 14 → 2 lệnh|b r]] (giảm 91,7%).', y=5.98, fill=PINK, border=RED)

# ================================================================ Slide 17: Ngoại lệ bộ nhớ — Swap
s = page('Khi nào V4 phải giữ biến trong bộ nhớ? (Ví dụ Swap)', 'PHẦN 3',
         'Tối ưu không bao giờ được làm sai ngữ nghĩa. Trong demo_swap.kpl, x và y được truyền theo tham biến VAR nên hàm Swap cần địa chỉ bộ nhớ của chúng. Ngay ở tầng AST, astMarkAccess phát hiện tham biến VAR nên đánh dấu x, y ở bộ nhớ khung main (16(s0), 20(s0)). Tuy nhiên bản thân P1_SWAP vẫn là thủ tục lá không cần khung, chỉ tốn 5 lệnh.')
swap_kpl = (
    'procedure Swap(var a : integer;\n'
    '               var b : integer);\n'
    'var tmp : integer;\n'
    'begin\n'
    '  tmp := a; a := b; b := tmp\n'
    'end;\n'
    'begin\n'
    '  x := READI; y := READI;\n'
    '!  call Swap(x, y);\n'
    '  call WRITEI(x); call WRITELN;\n'
    '  call WRITEI(y); call WRITELN\n'
    'end.'
)
tb(s, 0.45, 0.94, 4.45, 0.38, 'tests/demo_swap.kpl', 15, NAVY, True, font=MONO)
code(s, 0.45, 1.34, 4.45, 3.55, swap_kpl, size=12.5, fill=BG, anchor='m', spacing=1.08)

card(s, 0.45, 5.05, 4.45, 1.48, AMBER_L, AMBER, radius=0.06)
tb(s, 0.62, 5.15, 4.1, 0.38, '3 trường hợp astMarkAccess giữ ở Bộ nhớ:', 13.5, AMBER, True)
tb(s, 0.62, 5.52, 4.1, 0.95, '1. Biến mảng (TP_ARRAY)\n2. Biến truyền tham biến (VAR)\n3. Biến bị thủ tục lồng truy cập', 13, INK, False, 'l', 't', spacing=1.18)

# Middle: V4 assembly
tb(s, 5.15, 0.94, 4.35, 0.38, 'Mã RV32IM của V4', 15.5, RED, True, 'c')
code(s, 5.15, 1.34, 4.35, 1.85,
     '# Trong main: truyền ĐỊA CHỈ x, y\n'
     '[[addi t0, s0, 16|b n]]   # &x\n'
     '[[addi t1, s0, 20|b n]]   # &y\n'
     'mv   a0, t0\n'
     'mv   a1, t1\n'
     'jal  ra, P1_SWAP', size=12.5, fill=ICE, line=NAVY, anchor='m', spacing=1.08)
code(s, 5.15, 3.38, 4.35, 2.2,
     'P1_SWAP:  # frame 0 bytes!\n'
     '  # A->a0, B->a1, TMP->a2\n'
     '  lw  a2, 0(a0)   # tmp = *a (9)\n'
     '  lw  a3, 0(a1)   # a3  = *b (2)\n'
     '  sw  a3, 0(a0)   # *a  = 2\n'
     '  sw  a2, 0(a1)   # *b  = 9\n'
     '[[  ret|b r]]', size=12.5, fill=PINK, line=RED, anchor='m', spacing=1.08)
tb(s, 5.15, 5.72, 4.35, 0.8, 'Vẫn đúng kể cả khi gọi bí danh [[Swap(x, x)|c b]] (đã kiểm tra bằng [[alias.kpl|c]])!', 13.5, INK, False, 'c')

# Right: RARS output + byte table
tb(s, 9.75, 0.94, 3.15, 0.38, 'Chạy trên RARS 1.6', 15, NAVY, True, 'c')
code(s, 9.75, 1.34, 3.15, 1.85, 'Nhập:  9\nNhập:  2\n-----------\nIn ra: [[2|b r]]\nIn ra: [[9|b r]]', size=15, fill='1B2A3A', color='E2E8F0', line='1B2A3A', anchor='m', spacing=1.12)

srows = [['Bản', 'Byte .text'], *[[f'V{v}', f'{b} B'] for v, b in zip(range(1, 5), SWAP_BYT)]]
table(s, 9.75, 3.42, 3.15, srows, [1.2, 1.95], rowh=0.45, size=14.5,
      fills=[None, [VT[0]] * 2, [VT[1]] * 2, [VT[2]] * 2, [PINK] * 2],
      colors=[None, [VC[0]] * 2, [VC[1]] * 2, [VC[2]] * 2, [RED] * 2],
      bold_cols=(0, 1), aligns=['c', 'c'])
tb(s, 9.75, 5.82, 3.15, 0.7, f'V4 giảm [[{pct_str(100*(1-SWAP_BYT[3]/SWAP_BYT[0]))}|b r]] so với V1 dù vẫn giữ x, y ở bộ nhớ.', 13, MUTED, False, 'c')

# ================================================================ Slide 18: Toàn văn Tich V4 vs V3
s = page('Toàn văn chương trình Tich ở V4: chỉ 24 lệnh (96 byte)', 'PHẦN 3',
         'Đặt toàn bộ mã hợp ngữ của Tich ở V4 lên một slide với cỡ chữ lớn đọc rõ từng dòng: cả main lẫn P1_TANG đều có khung 0 byte, tổng cộng chỉ 24 lệnh máy tương đương 96 byte (giảm 81% so với 504 byte của V1 và chưa bằng một nửa 220 byte của V3).')
v4_left = (
    '.text\n'
    '.globl main\n'
    '^main:  # frame 0 bytes\n'
    '~  # N->s3, I->s1, P->s2\n'
    '  li   a7, 5\n'
    '  ecall\n'
    '  mv   s3, a0     # n := READI\n'
    '  li   s2, 1      # p := 1\n'
    '  li   s1, 1      # i := 1\n'
    '^L0:\n'
    '  blt  s3, s1, L1 # thoát nếu i > n\n'
    '  li   t6, 2\n'
    '  bge  t6, s1, L2 # bỏ qua nếu i <= 2'
)
v4_right = (
    '  mv   a0, s1\n'
    '!  jal  ra, P1_TANG\n'
    '  mv   t0, a0\n'
    '!  mul  s2, s2, t0 # p := p * Tang(i)\n'
    '^L2:\n'
    '  addi s1, s1, 1  # i := i + 1\n'
    '  j    L0\n'
    '^L1:\n'
    '  mv   a0, s2     # WRITEI(p)\n'
    '  li   a7, 1\n'
    '  ecall\n'
    '  li   a0, 10     # WRITELN\n'
    '  li   a7, 11\n'
    '  ecall\n'
    '  li   a7, 10     # HALT\n'
    '  ecall\n\n'
    '!P1_TANG:  # frame 0 bytes\n'
    '!  addi a0, a0, 1\n'
    '!  ret'
)
code(s, 0.45, 1.0, 4.35, 4.85, v4_left, size=12.5, fill=PINK, line=RED, spacing=1.08)
code(s, 5.0, 1.0, 4.45, 4.85, v4_right, size=11.0, fill=PINK, line=RED, spacing=0.96)

# Summary stats card on right
card(s, 9.7, 1.0, 3.2, 4.85, WHITE, LINE, accent=NAVY, radius=0.06)
tb(s, 9.85, 1.18, 2.9, 0.44, 'Đối chiếu 4 bản', 16.5, NAVY, True, 'c')
mrows = [['Bản', 'Lệnh', 'Byte'],
         ['V1', str(TICH_STA[0]), str(TICH_BYT[0])],
         ['V2', str(TICH_STA[1]), str(TICH_BYT[1])],
         ['V3', str(TICH_STA[2]), str(TICH_BYT[2])],
         ['V4', str(TICH_STA[3]), str(TICH_BYT[3])]]
table(s, 9.88, 1.72, 2.84, mrows, [0.8, 1.0, 1.04], rowh=0.45, size=14,
      fills=[None, [VT[0]] * 3, [VT[1]] * 3, [VT[2]] * 3, [PINK] * 3],
      colors=[None, [VC[0]] * 3, [VC[1]] * 3, [VC[2]] * 3, [RED] * 3],
      bold_cols=(0, 1, 2), aligns=['c', 'c', 'c'])
tb(s, 9.88, 4.15, 2.84, 1.5, '• main đặt trước → bỏ được cả lệnh j main!\n• 0 byte khung ngăn xếp\n• 0 lệnh lw / sw', 13.5, INK, False, 'l', 't', spacing=1.28)
footer_bar(s, f'Chênh lệch kích thước: V1 = {TICH_BYT[0]} B → V4 = [[{TICH_BYT[3]} B|b r]] (giảm [[{pct_str(100*(1-TICH_BYT[3]/TICH_BYT[0]))}|b r]]). Chạy với n = 5 hết [[{TICH_EXE[3]} lệnh|b r]].', y=6.02, fill=ICE, border=NAVY)

# ================================================================ Slide 19: Kết quả đo 31 chương trình
s = page('Đo lường trên 31 tệp KPL: tổng dung lượng mã giảm 74,7%', 'PHẦN 4',
         'RARS hợp dịch và xuất vùng .text cho 31 tệp KPL có kết quả xác định, mỗi lệnh máy 4 byte. Tổng giảm từ 19.040 byte ở V1 xuống 4.824 byte ở V4, tức giảm 74,66%. Bên phải là 10 chương trình tiêu biểu: example8 giảm tới 94,6% nhờ mảng 3 chiều và nhiều biến vòng lặp vào thanh ghi, example5 giảm 87,5% nhờ loại bỏ hàm không bao giờ được gọi.')
tb(s, 0.45, 0.94, 5.45, 0.42, 'Tổng dung lượng vùng .text (31 tệp KPL)', 16, NAVY, True, 'c')
bar_chart(s, 0.45, 1.4, 5.45, 4.28, ['V1', 'V2', 'V3', 'V4'], TOTAL, VC, [vn(v) + ' B' for v in TOTAL], 15, 15, maxv=22000)

# Right: Top representative programs horizontal bar chart
picks = ['example8', 'example5', 'bigframe', 'squares', 'fold', 'loops', 'example7', 'array', 'targets', 'fib']
p_map = {r['program']: float(r['reduction_pct']) for r in SIZE_ROWS[:-1]}
h_cats = ['TỔNG 31 TỆP'] + picks
h_vals = [TOTAL_PCT] + [p_map[p] for p in picks]
h_cols = [RED] + [TEAL if p_map[p] >= 80 else VC[2] for p in picks]
h_lbls = [pct_str(v) for v in h_vals]

tb(s, 6.2, 0.94, 6.7, 0.42, 'Mức giảm của V4 so với V1 ở 10 chương trình tiêu biểu (%)', 15.5, NAVY, True, 'c')
bar_chart(s, 6.15, 1.38, 6.75, 4.4, h_cats, h_vals, h_cols, h_lbls, 11.5, 12, horizontal=True, gap=38, maxv=108)

footer_bar(s, f'Bước V3 → V4 vẫn giảm thêm [[{vn(TOTAL[2]-TOTAL[3])} byte|b r]] ({pct_str(100*(1-TOTAL[3]/TOTAL[2]))} của V3). [[31/31|b t]] chương trình đều nhỏ hơn ở V4!', y=5.98, fill=PINK, border=RED)

# ================================================================ Slide 20: Kiểm chứng & Demo
s = page('Kiểm chứng toàn diện & Demo chạy trực tiếp V4', 'PHẦN 4',
         'Mọi phiên bản đều được đối chiếu tự động với máy ảo gốc: 152 trên 152 ca chuẩn khớp, 480 trên 480 biểu thức ngẫu nhiên khớp, 20 trên 20 thông báo lỗi trùng bản gốc. Riêng example4 quên gán SUM := S nên tách riêng và kiểm chứng bằng fixed4. Bên phải là 3 lệnh demo trực tiếp để xem cây AST, mã 3 địa chỉ, hợp ngữ và chạy trên RARS.')
# Left: Verification cards
vstats = [
    ('152 / 152', 'Ca kiểm thử xác định khớp máy ảo gốc (38 ca × 4 bản)', NAVY, ICE),
    ('480 / 480', 'Biểu thức sinh ngẫu nhiên khớp Python & VM (seed 3323)', TEAL, TEAL_L),
    ('20 / 20',   'Ca thuyết trình & 20/20 chẩn đoán lỗi sai cú pháp/kiểu', RED, PINK),
]
for k, (big, desc, col, bg) in enumerate(vstats):
    y = 1.02 + k * 1.15
    rect(s, 0.45, y, 5.75, 1.0, bg, None, MSO_SHAPE.ROUNDED_RECTANGLE, radius=0.1)
    tb(s, 0.6, y + 0.08, 2.05, 0.84, big, 26, col, True, 'c')
    tb(s, 2.7, y + 0.12, 3.35, 0.78, desc, 13.5, INK, False, 'l', 'm', spacing=1.15)

card(s, 0.45, 4.58, 5.75, 1.9, AMBER_L, AMBER, radius=0.06)
tb(s, 0.65, 4.72, 5.35, 0.38, 'Ghi chú trung thực về example4.kpl:', 14.5, AMBER, True)
tb(s, 0.65, 5.12, 5.35, 1.25, 'Hàm SUM trong bộ đề gốc thiếu dòng [[SUM := S|c b]] nên giá trị trả về không xác định (tách riêng 4 lượt UNDEFINED). Bản sửa [[fixed4.kpl|c b]] bổ sung phép gán cho đúng tổng 4 + 5 + 6 = 15 ở cả 4 bản.', 13.5, INK, False, 'l', 't', spacing=1.18)

# Right: Live demo commands
card(s, 6.5, 1.02, 6.4, 5.46, WHITE, LINE, accent=NAVY, radius=0.05)
tb(s, 6.72, 1.18, 5.95, 0.42, 'Demo trực tiếp (PowerShell · KPL_Direct)', 16, NAVY, True)
demos = [
    ('1. Biên dịch trình dịch V4', 'python tools/build.py 4'),
    ('2. Dịch Tich — xem AST, TAC & RISC-V', '.\\Code_Version4\\kplc.exe tests/tich.kpl tich.s -ast -ir -dump'),
    ('3. Chạy trên RARS 1.6 và đếm lệnh', "'5' | java -jar tools/rars1_6.jar nc me ic tich.s"),
    ('4. Chạy toàn bộ bộ kiểm thử tự động', 'python tools/check.py --jobs 4'),
]
for k, (lbl, cmd) in enumerate(demos):
    y = 1.72 + k * 0.94
    tb(s, 6.72, y, 5.95, 0.34, lbl, 13.5, TEAL, True)
    code(s, 6.72, y + 0.34, 5.95, 0.48, cmd, size=11.5, fill=BG, anchor='m', inset=0.1)

# Result banner inside demo card
rect(s, 6.72, 5.6, 5.95, 0.68, PINK, RED, MSO_SHAPE.ROUNDED_RECTANGLE, 1.0, radius=0.12)
tb(s, 6.82, 5.65, 5.75, 0.58, 'Nhập [[5|b]]  →  In ra [[120|b r]]  ·  RARS đếm [[56 lệnh|b r]]  (96 byte)', 15.5, INK, True, 'c')

# ================================================================ Slide 21: Tổng kết & Hướng phát triển
s = page('Tổng kết: Vì sao V4 tối ưu nhất & Hướng mở rộng', 'KẾT LUẬN',
         'Bảng tổng hợp so sánh đầy đủ kỹ thuật và số đo cho thấy V4 vượt trội trên mọi tiêu chí: mã nhỏ nhất, chạy ít lệnh nhất, vẫn đúng 100% và kiến trúc tách bạch dễ mở rộng. Hướng phát triển tiếp theo là tối ưu trên đồ thị dòng điều khiển như truyền hằng, loại mã chết và chuẩn hóa ABI để liên kết thư viện C.')
Y, N_ = '✔', '—'
srows = [
    ['Tiêu chí so sánh', 'V1', 'V2', 'V3', 'V4'],
    ['Loại bỏ mã máy ngăn xếp',                N_, Y, Y, Y],
    ['Thanh ghi tạm t0–t3, gộp hằng, addi',    N_, N_, Y, Y],
    ['Cây AST + Mã 3 địa chỉ (TAC)',           N_, N_, N_, Y],
    ['Phân tích Liveness & Tô màu thanh ghi',  N_, N_, N_, Y],
    ['Bỏ khung hàm lá & loại hàm không gọi',   N_, N_, N_, Y],
    ['Tổng byte .text (31 tệp KPL)',           vn(TOTAL[0]), vn(TOTAL[1]), vn(TOTAL[2]), vn(TOTAL[3])],
    ['Lệnh thực thi Tich (n = 5)',             str(TICH_EXE[0]), str(TICH_EXE[1]), str(TICH_EXE[2]), str(TICH_EXE[3])],
    ['Số lệnh cho x := x + 10',                '13', '10', '3', '1'],
]
sfills, scols = [None], [None]
for i, r in enumerate(srows[1:], 1):
    met = i >= 6
    bf = ICE if met else (WHITE if i % 2 else BG)
    sfills.append([bf, bf, bf, bf, PINK])
    scols.append([NAVY if met else INK] + [(GREEN if c == Y else ('94A3B8' if c == N_ else INK)) for c in r[1:4]] + [RED])
table(s, 0.45, 1.0, 8.0, srows, [3.8, 1.0, 1.0, 1.0, 1.2], rowh=0.52, size=13.5,
      fills=sfills, colors=scols, bold_cols=(1, 2, 3, 4), aligns=['l', 'c', 'c', 'c', 'c'], header_size=14)

# Right side: Limits & Future work
card(s, 8.72, 1.0, 4.18, 2.25, WHITE, LINE, accent=AMBER, radius=0.06)
tb(s, 8.92, 1.18, 3.8, 0.4, 'Giới hạn hiện tại', 16, AMBER, True)
tb(s, 8.92, 1.62, 3.8, 1.5, '• Chưa kiểm tra biên mảng lúc chạy.\n• Quy ước liên kết tĩnh riêng (t5), chưa ghép trực tiếp thư viện C.\n• Số lệnh RARS chưa phản ánh cache/pipeline phần cứng.', 13.5, INK, False, 'l', 't', spacing=1.2)

card(s, 8.72, 3.45, 4.18, 2.25, TEAL_L, TEAL, accent=TEAL, radius=0.06)
tb(s, 8.92, 3.63, 3.8, 0.4, 'Hướng phát triển', 16, TEAL, True)
tb(s, 8.92, 4.07, 3.8, 1.5, '• Tối ưu trên TAC: truyền bản sao, loại mã chết, đưa bất biến ra khỏi vòng lặp.\n• Khai triển nội tuyến (inline) hàm lá nhỏ.\n• Hỗ trợ kiểm tra biên mảng tùy chọn.', 13.5, INK, False, 'l', 't', spacing=1.2)

footer_bar(s, 'Kết luận: [[V4 (AST + TAC + Liveness & Graph Coloring)|b r]] là phiên bản tối ưu toàn diện nhất — nhỏ nhất, nhanh nhất và sạch nhất.', y=5.95, fill=PINK, border=RED)

# ================================================================ Slide 22: Cảm ơn
thanks = prs.slides.add_slide(THANKS_LAYOUT)
tb(thanks, 5.15, 2.2, 7.6, 2.1, 'Cảm ơn thầy và các bạn\nđã lắng nghe!', 38, 'C00000', True, 'c', 'm', spacing=1.18)
tb(thanks, 5.15, 4.55, 7.6, 0.9, 'Đỗ Khắc Hoàng · 20235721 · IT3323 (Lớp 171162)\nSẵn sàng trả lời câu hỏi và chạy demo trực tiếp', 16, MUTED, False, 'c', 'm', spacing=1.25)
tb(thanks, 12.2, 6.93, 0.8, 0.36, str(pno[0] + 1), 12, NAVY, True, 'r', 'm')
notes(thanks, 'Em xin cảm ơn thầy và các bạn đã lắng nghe. Em sẵn sàng trả lời câu hỏi và chạy demo trực tiếp với bất kỳ đầu vào nào ạ.')

prs.save(OUT)
print(f'Saved {OUT} ({len(prs.slides)} slides)')
