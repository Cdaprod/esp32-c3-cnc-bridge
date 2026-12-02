from pathlib import Path
import subprocess
root=Path(__file__).resolve().parent
views=[('01-open-assembly','inspection','55,38,65,22.5,12.5,4'),('02-exploded','exploded','65,-50,75,22.5,12.5,10'),('03-usb-end','inspection','-70,-20,25,22.5,12.5,4'),('04-uart-underside','inspection','65,55,-65,22.5,12.5,0'),('05-pin-fit','pin_fit_check','60,30,-35,41,7,-5'),('06-lid','lid','65,-50,70,22.5,12.5,17'),('07-bottom','bottom','65,-50,70,22.5,12.5,2'),('08-assembled','assembly','65,-50,70,22.5,12.5,6'),('09-component-reference','reference_models','55,38,65,22.5,12.5,8')]
for name,part,cam in views:
 cmd=['xvfb-run','-a','openscad','-o',str(root/'previews'/f'{name}.png'),'--imgsize','1400,1050','--camera',cam,'--projection','ortho','--colorscheme','Tomorrow','--autocenter','--viewall','-D',f'part="{part}"']
 if part in ('lid','bottom'):cmd.append('--render=true')
 subprocess.run(cmd+[str(root/'daughterboard.scad')],check=True)
