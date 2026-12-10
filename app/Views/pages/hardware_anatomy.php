<?php
use App\Core\Helper;
?>

<!-- Breadcrumbs & Header -->
<div class="bg-white border-b border-slate-200 py-6">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
            <div>
                <div class="flex items-center gap-2 text-xs font-semibold text-slate-500 mb-1">
                    <a href="<?= Helper::url() ?>" class="hover:text-blue-600 transition">Portal Home</a>
                    <i class="fas fa-chevron-right text-[9px] text-slate-400"></i>
                    <span class="text-blue-600 font-bold">Interactive Tools</span>
                    <i class="fas fa-chevron-right text-[9px] text-slate-400"></i>
                    <span class="text-slate-800">Hardware Subsystem Anatomy</span>
                </div>
                <h1 class="text-2xl sm:text-3xl font-black text-slate-900 tracking-tight">Creality Ender-3 Pro Hardware Anatomy & Maintenance Viewer</h1>
                <p class="text-slate-600 text-sm mt-1 max-w-3xl">
                    Engineering component inspection for the Creality Ender-3 Pro: MK8 Hotend, Bowden Extruder, Magnetic C-MAG Heated Bed, 40×40 V-Slot Frame &amp; Z-Lead Screw, V4.2.2 32-Bit Board &amp; MeanWell PSU, and NEMA 17 Stepper Motors.
                </p>
            </div>
            <div class="flex items-center gap-2">
                <span class="px-3 py-1.5 rounded-xl bg-blue-50 text-blue-700 text-xs font-bold border border-blue-200">
                    <i class="fas fa-shield-alt mr-1"></i> Creality Ender-3 Pro Spec
                </span>
            </div>
        </div>
    </div>
</div>

<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10" x-data="hardwareViewer()">
    
    <!-- Subsystem Selector Bar -->
    <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-3 mb-8">
        <template x-for="(sub, key) in subsystems" :key="key">
            <button @click="activeKey = key" 
                    :class="activeKey === key ? 'border-blue-600 bg-blue-50 text-blue-700 font-bold shadow-sm' : 'border-slate-200 bg-white text-slate-700 hover:bg-slate-50 font-medium'"
                    class="p-4 rounded-2xl border text-center transition flex flex-col items-center justify-center gap-2 cursor-pointer">
                <div :class="activeKey === key ? 'bg-blue-600 text-white' : 'bg-slate-100 text-slate-600'" 
                     class="w-10 h-10 rounded-xl flex items-center justify-center text-lg transition">
                    <i class="fas" :class="sub.icon"></i>
                </div>
                <span class="text-xs" x-text="sub.name"></span>
            </button>
        </template>
    </div>

    <!-- Active Subsystem Deep-Dive Container -->
    <div class="max-w-5xl mx-auto">
        
        <!-- Component Specs & Subsystem Overview -->
        <div class="space-y-6">
            
            <div class="bg-white rounded-2xl border border-slate-200 shadow-sm p-6 sm:p-8 space-y-5">
                <div class="rounded-xl overflow-hidden border border-slate-200 bg-slate-900 h-64 sm:h-80">
                    <img :src="activeSubsystem.image" :alt="activeSubsystem.fullName" class="w-full h-full object-cover">
                </div>

                <div class="flex items-center justify-between">
                    <span class="px-3 py-1 rounded-full bg-blue-50 text-blue-700 text-xs font-bold border border-blue-100 uppercase" x-text="activeSubsystem.category"></span>
                    <span class="text-xs font-mono font-bold text-slate-500" x-text="'TECH: ' + activeSubsystem.tech"></span>
                </div>

                <h2 class="text-xl sm:text-2xl font-black text-slate-900" x-text="activeSubsystem.fullName"></h2>
                
                <p class="text-slate-600 text-sm leading-relaxed" x-text="activeSubsystem.description"></p>

                <!-- Defense SLAF Role Callout -->
                <div class="bg-blue-50/70 border border-blue-200 rounded-xl p-4 text-xs space-y-1">
                    <div class="font-bold text-blue-900 flex items-center gap-1.5">
                        <i class="fas fa-plane-circle-check text-blue-600"></i> Sri Lanka Air Force Operational Role:
                    </div>
                    <p class="text-slate-700 leading-relaxed" x-text="activeSubsystem.slafRole"></p>
                </div>

                <!-- Technical Specification Grid -->
                <div class="space-y-2 pt-2">
                    <h3 class="text-xs font-bold uppercase tracking-wider text-slate-800">Technical Specifications</h3>
                    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3 text-xs">
                        <template x-for="(val, label) in activeSubsystem.specs" :key="label">
                            <div class="bg-slate-50 p-3 rounded-xl border border-slate-200">
                                <span class="text-slate-500 block text-[11px]" x-text="label"></span>
                                <span class="font-bold text-slate-900 font-mono" x-text="val"></span>
                            </div>
                        </template>
                    </div>
                </div>
            </div>

        </div>

    </div>
</div>

<script>
function hardwareViewer() {
    return {
        activeKey: 'hotend',
        
        subsystems: {
            'hotend': {
                name: 'MK8 Hotend',
                icon: 'fa-fire-flame-curved',
                image: '<?= Helper::asset('assets/images/components/ender3-hotend.jpg') ?>',
                fullName: 'Creality Ender-3 Pro MK8 Hotend Assembly (255°C)',
                category: 'Thermal & Extrusion',
                tech: 'FDM / MK8',
                description: 'Standard Creality MK8 hotend featuring a finned aluminum heatsink, PTFE-lined throat, 24V 40W ceramic cartridge heater, aluminum heater block with silicone sock, and 0.4mm brass nozzle.',
                slafRole: 'Delivers consistent melt flow for PLA, PLA+, PETG, and enclosed ABS training fixtures, aircraft ground jigs, and avionics brackets.',
                specs: {
                    'Max Temperature': '255°C Continuous (PTFE-Lined MK8)',
                    'Nozzle Size': '0.4mm Brass M6 (0.2–0.8mm Supported)',
                    'Heater Cartridge': '24V 40W Ceramic Cartridge',
                    'Thermistor': 'NTC 100K 3950 Glass Bead'
                },
                maintenance: [
                    'Verify the white PTFE Bowden tube is cut completely square and seated flush against the nozzle.',
                    'Inspect 4010 axial heatsink fan blades for dust buildup to prevent heat creep jams.',
                    'Hot-tighten brass nozzle at 230–240°C whenever swapping nozzle diameters.',
                    'Check silicone sock condition around heater block to preserve PID thermal stability.'
                ],
                failureModes: 'Bowden gap clog caused by PTFE tube backing out of pneumatic coupler; heat creep from failing 4010 heatsink fan.'
            },
            'extruder': {
                name: 'Bowden Extruder',
                icon: 'fa-gear',
                image: '<?= Helper::asset('assets/images/components/ender3-extruder.jpg') ?>',
                fullName: 'MK8 Bowden Extruder & PTFE Feed Tube',
                category: 'Extrusion Motion',
                tech: 'FDM / Bowden',
                description: 'Frame-mounted MK8 Bowden extruder driven by a 42-40 NEMA 17 motor with a brass toothed drive gear, spring-loaded idler arm, and 1.75mm PTFE feed tube routed to the carriage.',
                slafRole: 'Keeps moving X-carriage mass lightweight so the Ender-3 Pro prints cleanly at 50–80 mm/s with minimal ghosting or ringing.',
                specs: {
                    'Drive Type': 'MK8 Single-Gear Bowden (93 steps/mm)',
                    'Motor': 'NEMA 17 (42-40 High-Torque)',
                    'Bowden Tube': 'PTFE 4mm OD / 2mm ID (~420mm)',
                    'Retraction Target': '5.0 – 6.5 mm @ 45 mm/s'
                },
                maintenance: [
                    'Clean brass drive gear teeth with a brass wire brush every 50 print hours.',
                    'Verify blue retention clips are locked on both pneumatic PC4-M6 and PC4-M10 couplers.',
                    'Inspect molded extruder arm for hairline cracks (or upgrade to aluminum MK8 arm).',
                    'Calibrate E-steps (default 93 steps/mm) using the 100mm filament feed test.'
                ],
                failureModes: 'PTFE tube slippage inside pneumatic coupler causing stringing; worn brass drive gear or cracked tension arm causing under-extrusion.'
            },
            'heatbed': {
                name: 'C-MAG Heated Bed',
                icon: 'fa-layer-group',
                image: '<?= Helper::asset('assets/images/components/ender3-heatbed.jpg') ?>',
                fullName: '235×235mm Magnetic C-MAG Plate & 24V Heated Bed',
                category: 'Thermal & Structural',
                tech: 'FDM / 24V Bed',
                description: 'Removable flexible magnetic C-MAG textured build surface mounted over a 235×235mm (220×220mm printable) 24V aluminum PCB heated bed supported by 4 manual leveling wheels.',
                slafRole: 'Allows rapid, tool-free part release by flexing the magnetic sheet after printing DGCE site models or DGGE workshop brackets.',
                specs: {
                    'Printable Area': '220 × 220 mm (235 × 235 mm Plate)',
                    'Max Bed Temp': '110°C (60°C PLA / 75°C PETG)',
                    'Power Rating': '24V DC / 220W Aluminum PCB',
                    'Leveling': '4-Point Manual Rotary Knobs + Springs'
                },
                maintenance: [
                    'Clean magnetic C-MAG surface with 99% Isopropyl Alcohol (IPA) before printing.',
                    'Perform 4-corner paper friction leveling at 60°C bed temperature.',
                    'Verify C-MAG temperature stays ≤80°C to preserve magnetic base strength (use glass/PEI for 100°C ABS).',
                    'Check Y-carriage eccentric nuts and leveling spring compression tension.'
                ],
                failureModes: 'First-layer corner lifting from skin oils or uncalibrated bed corners; magnetic sheet demagnetization if heated repeatedly above 85°C.'
            },
            'motion': {
                name: '40×40 Frame & Z-Axis',
                icon: 'fa-arrows-up-down-left-right',
                image: '<?= Helper::asset('assets/images/components/ender3-frame-z.jpg') ?>',
                fullName: '40×40 Y-Axis V-Slot Extrusion, POM V-Wheels & T8 Z-Screw',
                category: 'Mechanical Motion',
                tech: 'Cartesian XZ/Y',
                description: 'Signature Ender-3 Pro upgrade featuring a rigid 40×40 V-slot Y-axis extrusion (doubling stability over 20×40), POM V-slot roller wheels with eccentric nuts, GT2 belts, and a T8×8 Z lead screw.',
                slafRole: 'Eliminates Y-bed wobble during long multi-hour aerospace prototype prints while keeping maintenance simple for trainees.',
                specs: {
                    'Y-Axis Profile': '40 × 40 mm V-Slot Aluminum Extrusion',
                    'Z-Axis Lead Screw': 'Single T8 × 8 (2mm Pitch / 8mm Lead)',
                    'Rollers': 'Delrin/POM V-Wheels + Eccentric Nuts',
                    'Timing Belts': 'GT2 6mm Open-Loop Fiberglass Belts'
                },
                maintenance: [
                    'Adjust X, Y, and Z eccentric nuts so V-wheels turn smoothly without carriage play.',
                    'Check GT2 belt tension on X and Y axes (taut without over-straining stepper bearings).',
                    'Clean T8 Z-axis lead screw and apply light PTFE dry lubricant monthly.',
                    'Keep Z-axis brass nut screws slightly loose (~1/4 turn) to prevent Z-binding.'
                ],
                failureModes: 'Layer shifting from loose X/Y GT2 belts; bed wobble from loose Y-carriage eccentric nuts; Z-banding from misaligned Z-motor coupler.'
            },
            'board': {
                name: 'V4.2.2 Board & PSU',
                icon: 'fa-microchip',
                image: '<?= Helper::asset('assets/images/components/ender3-mainboard.jpg') ?>',
                fullName: 'Creality V4.2.2 32-Bit Mainboard & MeanWell LRS-350-24 PSU',
                category: 'Electronics & Power',
                tech: '32-Bit + 350W',
                description: 'STM32F103RET6 32-bit mainboard running Marlin 2.0/2.1 with Thermal Runaway Protection, paired with the Ender-3 Pro UL-certified MeanWell LRS-350-24 (24V / 350W) power supply and 12864 LCD.',
                slafRole: 'Provides fast, safe heat-up times, silent/smooth motion planning, and reliable air-gapped MicroSD / USB operation in workshop environments.',
                specs: {
                    'Mainboard MCU': 'STM32F103RET6 32-Bit ARM Cortex-M3',
                    'Power Supply': 'MeanWell LRS-350-24 (24V DC / 350W)',
                    'Display Interface': '12864 Monochrome LCD + Rotary Knob',
                    'Safety Feature': 'Marlin Thermal Runaway + Resume Print'
                },
                maintenance: [
                    'Inspect 115V/230V AC voltage selector switch on MeanWell PSU before powering on.',
                    'Clean mainboard cooling fan and PSU ventilation grill monthly.',
                    'Check green screw terminals for tight mechanical clamping on bed and heater wires.',
                    'Verify firmware Thermal Runaway Protection is active and SD card contacts are clean.'
                ],
                failureModes: 'Overheated screw terminals if wire ferrules loosen; PSU over-temperature shutdown if ventilation vents are blocked.'
            },
            'stepper': {
                name: 'NEMA 17 Steppers',
                icon: 'fa-bolt',
                image: '<?= Helper::asset('assets/images/components/ender3-stepper.jpg') ?>',
                fullName: 'NEMA 17 Stepper Motors (42-34 / 42-40) & Endstops',
                category: 'Actuators & Sensors',
                tech: '1.8° Stepper',
                description: 'Four precision 1.8° (200 steps/rev) NEMA 17 bipolar stepper motors driving X, Y, Z axes (42-34) and the MK8 extruder (42-40), paired with mechanical microswitch endstops.',
                slafRole: 'Provides repeatable open-loop positional accuracy (±0.10mm) and reliable G28 auto-homing across all trainee print jobs.',
                specs: {
                    'Step Angle': '1.8° (200 Full Steps / Revolution)',
                    'Axis Motors': '3× NEMA 17 42-34 (X, Y, Z)',
                    'Extruder Motor': '1× NEMA 17 42-40 High-Torque',
                    'Homing Sensors': '3× Mechanical Microswitch Endstops'
                },
                maintenance: [
                    'Inspect JST 4-pin stepper motor connectors at both motor and V4.2.2 board ends.',
                    'Verify GT2 pulley set screws on X and Y motor shafts are tight against the D-flat.',
                    'Check motor casing temperature during extended prints (should stay below 65°C).',
                    'Test X, Y, and Z endstop microswitch clicks before running G28 auto-home.'
                ],
                failureModes: 'Skipped steps or noisy homing from loose endstop switch levers; Y/X layer shifts from loose pulley grub screws.'
            }
        },

        get activeSubsystem() {
            return this.subsystems[this.activeKey] || this.subsystems['hotend'];
        }
    };
}
</script>
