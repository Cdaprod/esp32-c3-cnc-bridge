# Cdaprod · Doesbot UART Daughterboard Enclosure — V010

**Status: fit-test prototype; not dimensionally verified or approved for final installation.**

V010 consolidates V007's mechanically featured parametric enclosure with V008's imported KiCad/STEP component references. Unlike V008, the base and lid are not replaced by simple blocks.

## Generated CAD previews

### 01 Open Assembly

![01-open-assembly](previews/01-open-assembly.png)

### 02 Exploded

![02-exploded](previews/02-exploded.png)

### 03 Usb End

![03-usb-end](previews/03-usb-end.png)

### 04 Uart Underside

![04-uart-underside](previews/04-uart-underside.png)

### 05 Pin Fit

![05-pin-fit](previews/05-pin-fit.png)

### 06 Lid

![06-lid](previews/06-lid.png)

### 07 Bottom

![07-bottom](previews/07-bottom.png)

### 08 Assembled

![08-assembled](previews/08-assembled.png)

### 09 Component Reference

![09-component-reference](previews/09-component-reference.png)

## Mechanical features retained from V007

- Parametric PCB, 45 × 25 × 1.6 mm; USB at one short end and UART at the opposite end.
- M01–M05 are physical measurements. M06–M10 remain `undef` pending measurements.
- Separate base/lid, internal corner PCB support pads, four lid cantilever beams and mating base-wall windows.
- USB-C side-wall cutout in both shell halves; four-sided UART housing opening in the bottom; pins modeled to project below the bottom face.
- Printable UART fit coupon and isolated pin-fit inspection geometry.
- Editable clearance, wall, roof, beam, latch, and component-placement variables.

## STEP models and caveats

Original uploaded STEP files are in `sources/`; converted reference meshes are in `models/`. `show_real_xiao` and `show_real_uart` toggle optional reference overlays. The STEP-derived XIAO has not been registered to measured carrier-board pads; overlay positioning is **provisional**. The simplified reference remains visible by default so physical layout is intelligible. Do not assume the reference overlay proves fit or USB alignment. The level shifter remains a provisional geometry. The actual male header's plastic housing and pin length must be checked against the board and mating socket; V007's modeled pin-drop is provisional.

## Build / reproduce

Open `daughterboard.scad` in OpenSCAD; select `part` from `inspection`, `assembly`, `exploded`, `bottom`, `lid`, `fit_coupon`, `pin_fit_check`, `reference_models`. Export printable base/lid after verifying dimensions. On Linux with OpenSCAD and Xvfb, run `python render_previews.py` to regenerate images. No external Python CAD library is required for the source geometry.

## Outstanding validation gates

1. Measure XIAO and level-shifter locations from PCB edges, not component origins; verify shared header height and pin overlap.
2. Measure USB metal shell position, opening clearance and cable plug envelope.
3. Verify UART plastic housing fits the bottom opening on all four sides, and male pins remain long enough for full engagement.
4. Verify snap cantilever strain and retention after a printed fit coupon; check support height and PCB underside solder/wire keepouts.
5. Test assembled interference and print tolerance before production.

## Version reconciliation

| Feature | V007 | V008 | V010 |
|---|---|---|---|
| Cantilever lid retention | yes | nominal teeth | restored V007 |
| Corner PCB supports | yes | no | restored |
| USB wall aperture | yes | yes | retained V007 |
| UART bottom housing slot | yes | yes | retained V007 |
| Protruding pins | modeled | reference models | retained modeled and added STEP reference |
| Real KiCad STEP models | no | yes | included, optional preview |
| Rendered README images | yes | yes | regenerated and embedded |
| Fit coupon | yes | no | restored |



## BSS138 level-shifter reference (V010)

Manufacturer 7Semi BO-10175: 15 x 13 x 2.58 mm envelope. This is a **similar reference**, not a verified match to the blue physical module. The source page advertises a STEP file at https://7semi.com/content/3d-files/dfx_step/10294.STEP . The download could not be retrieved in this environment, so **no original shifter STEP is included**. The SCAD file includes a parametric envelope using `M09`, `shifter_width`, and `shifter_component_h`; its registration follows the UART header position. The manufacturer's dimensions are not a substitute for caliper measurements.

The four UART pin centers remain derived from `header_pitch`, `uart_x`, and `uart_y`. The actual shifter board's pad registration and solder-joint clearances must be verified before printing.

![Level-shifter integration](previews/10-level-shifter-integration.png)
