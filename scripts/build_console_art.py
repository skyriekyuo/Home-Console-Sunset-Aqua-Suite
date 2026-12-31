import sys
from pathlib import Path
from PIL import Image, ImageDraw
sd = Path(sys.argv[1] if len(sys.argv)>1 else "E:/")
tdir = sd/"Themes"; tdir.mkdir(parents=True,exist_ok=True)
for name,c1,c2,acc in [("HomeConsole_1080p_Sunset.png",(43,16,85),(255,107,53),"#FFE8A3"),("HomeConsole_1080p_Aqua.png",(8,20,26),(0,139,158),"#7CF7FF")]:
    im=Image.new("RGB",(1920,1080)); d=ImageDraw.Draw(im)
    for y in range(1080): d.line([(0,y),(1920,y)],fill=tuple(int(c1[i]+(c2[i]-c1[i])*y/1080) for i in range(3)))
    d.rectangle([12,12,1907,1067],outline=acc,width=4); d.text((760,520),"HOME CONSOLE SUITE // "+name.split("_")[2].split(".")[0].upper(),fill=acc); im.save(tdir/name)
print("Generated 1920x1080 Sunset & Aqua Blue console dashboard wallpapers!")
