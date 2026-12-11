import cairocffi as cairo, math
def hexc(h): h=h.lstrip('#'); return tuple(int(h[i:i+2],16)/255 for i in (0,2,4))
P={'g':dict(bg='#E5EEDF',dk='#2E3D35',md='#3E8A58',lt='#9CC492',cr='#F6F8F3',sh='#C9DCC1'),
   'b':dict(bg='#E2EBF6',dk='#1F2B3A',md='#2F6DB5',lt='#9DBDE6',cr='#F6F8FB',sh='#C3D5EC')}
def start(pal):
    s=cairo.ImageSurface(cairo.FORMAT_ARGB32,400,400); c=cairo.Context(s)
    c.set_source_rgb(*hexc(P[pal]['bg'])); c.arc(200,200,182,0,2*math.pi); c.fill()
    return s,c,P[pal]
def col(c,h,a=1): c.set_source_rgba(*hexc(h),a)
def rr(c,x,y,w,h,r):
    c.new_sub_path(); c.arc(x+w-r,y+r,r,-math.pi/2,0); c.arc(x+w-r,y+h-r,r,0,math.pi/2); c.arc(x+r,y+h-r,r,math.pi/2,math.pi); c.arc(x+r,y+r,r,math.pi,1.5*math.pi); c.close_path()
def shadow(c,p,x,y,w): col(c,p['sh']); c.save(); c.translate(x,y); c.scale(w,14); c.arc(0,0,1,0,2*math.pi); c.restore(); c.fill()
def check(c,x,y,s,h,lw=7):
    col(c,h); c.set_line_width(lw); c.set_line_cap(cairo.LINE_CAP_ROUND); c.set_line_join(cairo.LINE_JOIN_ROUND)
    c.move_to(x-s,y); c.line_to(x-s*0.3,y+s*0.7); c.line_to(x+s,y-s*0.7); c.stroke()

# 1 pure-play: three product tiles on a shelf + check on one
s,c,p=start('g')
shadow(c,p,200,300,140)
col(c,p['dk']); rr(c,52,282,296,14,6); c.fill()
for x in (60,156,252):
    col(c,p['cr']); rr(c,x,176,88,100,12); c.fill(); col(c,p['dk']); c.set_line_width(5); rr(c,x,176,88,100,12); c.stroke()
col(c,p['lt']); c.move_to(76,252); c.line_to(132,252); c.line_to(122,228); c.line_to(86,228); c.close_path(); c.fill()
col(c,p['md']); c.move_to(84,224); c.line_to(124,224); c.line_to(116,204); c.line_to(92,204); c.close_path(); c.fill()
col(c,p['md']); rr(c,176,196,48,62,10); c.fill(); col(c,p['cr']); c.rectangle(176,212,48,5); c.fill(); c.rectangle(176,236,48,5); c.fill()
col(c,p['dk']); c.move_to(304,192); c.line_to(274,236); c.line_to(296,236); c.line_to(286,266); c.line_to(320,218); c.line_to(298,218); c.close_path(); c.fill()
col(c,p['md']); c.arc(200,128,30,0,2*math.pi); c.fill(); check(c,200,128,13,'#FFFFFF',7)
col(c,p['dk']); c.set_line_width(5); c.set_line_cap(cairo.LINE_CAP_ROUND); c.set_dash([8,8]); c.move_to(200,160); c.line_to(200,174); c.stroke(); c.set_dash([])
col(c,p['lt']); c.arc(104,136,10,0,2*math.pi); c.fill(); c.arc(296,140,10,0,2*math.pi); c.fill()
s.write_to_png('pureplay.png')

# 2 debt: falling bars + weight being lifted off
s,c,p=start('g')
shadow(c,p,200,302,130)
for i,(x,h) in enumerate([(92,150),(142,118),(192,88),(242,58)]):
    col(c,[p['dk'],p['md'],p['md'],p['lt']][i]); rr(c,x,296-h,38,h,6); c.fill()
col(c,p['dk']); c.set_line_width(7); c.set_line_cap(cairo.LINE_CAP_ROUND)
c.move_to(96,120); c.curve_to(160,128,230,170,288,214); c.stroke()
c.move_to(288,214); c.line_to(266,214); c.move_to(288,214); c.line_to(284,192); c.stroke()
# weight
col(c,p['dk']); c.set_line_width(8); c.arc(300,98,16,math.pi,2*math.pi); c.stroke()
col(c,p['dk']); c.move_to(272,104); c.line_to(328,104); c.line_to(340,158); c.line_to(260,158); c.close_path(); c.fill()
col(c,p['lt']); c.arc(300,132,15,0,2*math.pi); c.fill()
col(c,p['dk']); c.set_line_width(4); c.move_to(293,124); c.line_to(307,124); c.move_to(293,130); c.line_to(307,130); c.move_to(296,124); c.curve_to(310,124,310,136,296,136); c.line_to(306,144); c.stroke()
s.write_to_png('debt.png')

# 3 ice cream cold chain (blue)
s,c,p=start('b')
shadow(c,p,200,304,140)
# freezer
col(c,p['dk']); rr(c,186,196,150,104,12); c.fill(); col(c,p['md']); rr(c,196,206,130,30,8); c.fill()
col(c,p['cr']); rr(c,238,252,46,8,4); c.fill()
# snowflake
col(c,'#FFFFFF'); c.set_line_width(4); c.set_line_cap(cairo.LINE_CAP_ROUND)
for k in range(3):
    a=k*math.pi/3; c.move_to(261-16*math.cos(a),221-16*math.sin(a)*0.0-0); 
for k in range(6):
    a=k*math.pi/3; c.move_to(261,221); c.line_to(261+12*math.cos(a),221+12*math.sin(a))
c.stroke()
# cone
col(c,'#D9A55B'); c.move_to(96,190); c.line_to(176,190); c.line_to(136,312); c.close_path(); c.fill()
col(c,'#B9853E'); c.set_line_width(3)
for t in range(1,5):
    c.move_to(96+t*16,190); c.line_to(136+t*4-10,300-0); 
c.stroke()
col(c,p['lt']); c.arc(136,170,44,0,2*math.pi); c.fill()
col(c,p['md']); c.arc(136,124,34,0,2*math.pi); c.fill()
col(c,'#FFFFFF',0.6); c.arc(124,112,8,0,2*math.pi); c.fill()
col(c,p['dk']); c.arc(136,86,9,0,2*math.pi); c.fill()
s.write_to_png('icecream.png')

# 4 globe with exit arrow (blue)
s,c,p=start('b')
shadow(c,p,186,306,110)
col(c,p['md']); c.arc(186,200,92,0,2*math.pi); c.fill()
col(c,p['lt']); 
c.move_to(140,140); c.curve_to(170,120,210,140,200,170); c.curve_to(190,196,150,190,138,176); c.close_path(); c.fill()
c.move_to(196,214); c.curve_to(230,206,250,230,236,262); c.curve_to(222,284,196,270,190,246); c.close_path(); c.fill()
col(c,p['dk']); c.set_line_width(4); c.arc(186,200,92,0,2*math.pi); c.stroke()
c.save(); c.translate(186,200); c.scale(0.45,1); c.arc(0,0,92,0,2*math.pi); c.restore(); c.stroke()
c.move_to(94,200); c.line_to(278,200); c.stroke()
# exit arrow
col(c,p['dk']); c.set_line_width(12); c.set_line_cap(cairo.LINE_CAP_ROUND)
c.move_to(244,140); c.curve_to(276,112,300,104,318,104); c.stroke()
c.move_to(334,104); c.line_to(306,84); c.line_to(306,124); c.close_path(); c.fill()
s.write_to_png('globe.png')

# 5 share certificate + growth sprout (blue)
s,c,p=start('b')
shadow(c,p,196,306,130)
col(c,p['cr']); rr(c,96,100,170,200,12); c.fill(); col(c,p['dk']); c.set_line_width(5); rr(c,96,100,170,200,12); c.stroke()
col(c,p['md']); rr(c,118,124,126,12,6); c.fill()
col(c,p['lt']);
for y in (152,172,192): rr(c,118,y,110,8,4); c.fill()
col(c,p['md']); c.arc(150,252,26,0,2*math.pi); c.fill(); col(c,p['lt']); c.arc(150,252,16,0,2*math.pi); c.fill()
col(c,p['md']); c.move_to(136,272); c.line_to(130,300); c.line_to(142,292); c.line_to(150,302); c.line_to(152,276); c.close_path(); c.fill()
# sprout pot
col(c,p['dk']); c.move_to(250,256); c.line_to(318,256); c.line_to(308,304); c.line_to(260,304); c.close_path(); c.fill()
col(c,'#3E8A58'); c.set_line_width(6); c.move_to(284,256); c.curve_to(284,230,284,214,286,196); c.stroke()
c.move_to(285,222); c.curve_to(258,214,252,192,262,184); c.curve_to(280,192,286,206,285,222); c.fill()
c.move_to(286,206); c.curve_to(310,196,320,174,312,166); c.curve_to(292,172,284,188,286,206); c.fill()
s.write_to_png('stake.png')

# 6 retail investor (green): person + coin stack + phone chart
s,c,p=start('g')
shadow(c,p,200,312,150)
col(c,p['md']); c.move_to(110,312); c.curve_to(110,240,140,214,180,214); c.curve_to(220,214,250,240,250,312); c.close_path(); c.fill()
col(c,'#D8A988'); c.arc(180,170,40,0,2*math.pi); c.fill()
col(c,p['dk']); c.move_to(140,166); c.curve_to(138,124,224,120,220,166); c.curve_to(204,146,170,142,140,166); c.fill()
col(c,p['cr']); c.move_to(166,214); c.line_to(180,240); c.line_to(194,214); c.close_path(); c.fill()
# coins
for i in range(5):
    col(c,p['lt']); c.save(); c.translate(296,292-i*18); c.scale(34,11); c.arc(0,0,1,0,2*math.pi); c.restore(); c.fill()
    col(c,p['md']); c.set_line_width(3); c.save(); c.translate(296,292-i*18); c.scale(34,11); c.arc(0,0,1,0,2*math.pi); c.restore(); c.stroke()
# phone with chart
col(c,p['dk']); rr(c,226,96,72,118,12); c.fill(); col(c,p['cr']); rr(c,233,108,58,90,6); c.fill()
col(c,'#3E8A58'); c.set_line_width(5); c.set_line_cap(cairo.LINE_CAP_ROUND); c.move_to(240,184); c.line_to(256,164); c.line_to(268,172); c.line_to(284,128); c.stroke()
s.write_to_png('investor.png')

# 7 binoculars (green) - what to watch next
s,c,p=start('g')
shadow(c,p,200,298,120)
for x in (146,254):
    col(c,p['dk']); rr(c,x-42,150,84,120,22); c.fill()
    col(c,p['md']); c.arc(x,262,40,0,2*math.pi); c.fill()
    col(c,p['lt']); c.arc(x,262,26,0,2*math.pi); c.fill()
    col(c,'#FFFFFF',0.6); c.arc(x-9,253,7,0,2*math.pi); c.fill()
col(c,p['dk']); rr(c,180,176,40,60,10); c.fill()
for x in (146,254): col(c,p['md']); rr(c,x-30,118,60,40,10); c.fill()
col(c,p['md']); c.arc(316,104,16,0,2*math.pi); c.fill(); col(c,p['lt']); c.arc(96,112,10,0,2*math.pi); c.fill()
s.write_to_png('watch.png')
print('ok')
