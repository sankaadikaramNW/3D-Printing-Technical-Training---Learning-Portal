<?php
use App\Core\Helper;
?>

<!-- Page Header Hero -->
<section class="py-16 bg-[#0A2540] text-white relative dark-tech-grid-pattern border-b border-slate-800">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="max-w-3xl space-y-3">
            <span class="inline-flex items-center px-3 py-1 rounded-full bg-blue-900/60 text-cyan-400 text-xs font-bold uppercase tracking-wider border border-blue-700/60">
                Introduction &bull; Technical Dossier
            </span>
            <h1 class="text-3xl sm:text-5xl font-black font-heading tracking-tight leading-tight uppercase">
                PROJECT REPORT
            </h1>
            <p class="text-slate-300 text-sm sm:text-base">
                Comprehensive engineering report on the Creality Ender-3 Pro FDM 3D Printer technical training module, specifications, calibration methodology, and practical outcomes.
            </p>
        </div>
    </div>
</section>

<!-- Main Report Body -->
<section class="py-16 bg-slate-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-10">

            <div class="lg:col-span-8 space-y-8">
                <div class="bg-white rounded-3xl border border-slate-200 p-8 shadow-sm space-y-4">
                    <h2 class="text-2xl font-black text-slate-900 font-heading flex items-center gap-3">
                        <i class="fas fa-file-lines text-blue-600"></i>
                        <span>1. Executive Summary</span>
                    </h2>
                    <p class="text-sm text-slate-600 leading-relaxed">
                        This project establishes an open-architecture, hands-on additive manufacturing training platform centered on the <strong>Creality Ender-3 Pro</strong> (220 × 220 × 250 mm). Unlike sealed industrial machines, the Ender-3 Pro exposes trainees directly to Cartesian XZ/Y kinematics, 40×40 V-slot structural framing, MK8 Bowden extrusion, magnetic C-MAG bed tramming, and 32-bit Marlin firmware control.
                    </p>
                </div>

                <!-- 02 Project Summary -->
                <div class="bg-white rounded-3xl border border-slate-200 p-8 shadow-sm space-y-4">
                    <h2 class="text-2xl font-black text-slate-900 font-heading flex items-center gap-3">
                        <span class="px-2.5 py-1 rounded-lg bg-blue-600 text-white font-mono text-xs">02</span>
                        <span>Project Summary</span>
                    </h2>
                    <ul class="space-y-3 text-sm text-slate-600 leading-relaxed">
                        <li class="flex items-start gap-2.5">
                            <i class="fas fa-circle text-[6px] text-blue-600 mt-2 shrink-0"></i>
                            <span>Material waste compared to traditional subtractive methods.</span>
                        </li>
                        <li class="flex items-start gap-2.5">
                            <i class="fas fa-circle text-[6px] text-blue-600 mt-2 shrink-0"></i>
                            <span><strong class="text-slate-900">Digital Integration:</strong> Converts 3D CAD (Computer-Aided Design) models directly into physical products using specialized slicing software.</span>
                        </li>
                        <li class="flex items-start gap-2.5">
                            <i class="fas fa-circle text-[6px] text-blue-600 mt-2 shrink-0"></i>
                            <span><strong class="text-slate-900">Material Versatility:</strong> Supports various materials including PLA, ABS, and types of PVC allowing customization for different industries.</span>
                        </li>
                        <li class="flex items-start gap-2.5">
                            <i class="fas fa-circle text-[6px] text-blue-600 mt-2 shrink-0"></i>
                            <span><strong class="text-slate-900">Applications:</strong> Widely used in rapid prototyping, custom manufacturing, healthcare (prosthetics), education, and aerospace engineering.</span>
                        </li>
                    </ul>
                </div>

                <!-- 03 Benefits of the Project -->
                <div class="bg-white rounded-3xl border border-slate-200 p-8 shadow-sm space-y-4">
                    <h2 class="text-2xl font-black text-slate-900 font-heading flex items-center gap-3">
                        <span class="px-2.5 py-1 rounded-lg bg-emerald-600 text-white font-mono text-xs">03</span>
                        <span>Benefits of the Project</span>
                    </h2>
                    <ul class="space-y-3 text-sm text-slate-600 leading-relaxed">
                        <li class="flex items-start gap-2.5">
                            <i class="fas fa-check-circle text-emerald-600 mt-1 shrink-0"></i>
                            <span><strong class="text-slate-900">High demand in the job market:</strong> A trainee with practical training in modern technologies like 3D printing gets a higher priority in the job market compared to others.</span>
                        </li>
                        <li class="flex items-start gap-2.5">
                            <i class="fas fa-check-circle text-emerald-600 mt-1 shrink-0"></i>
                            <span><strong class="text-slate-900">Industry Hands-on Experience:</strong> Direct practical experience in the current manufacturing sector can be gained right during the basic training period.</span>
                        </li>
                    </ul>
                </div>

                <!-- 04 Project Planning -->
                <div class="bg-white rounded-3xl border border-slate-200 p-8 shadow-sm space-y-6">
                    <h2 class="text-2xl font-black text-slate-900 font-heading flex items-center gap-3">
                        <span class="px-2.5 py-1 rounded-lg bg-indigo-600 text-white font-mono text-xs">04</span>
                        <span>Project Planning</span>
                    </h2>

                    <div class="space-y-5 text-sm text-slate-600">
                        <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                            <h3 class="font-bold text-slate-900">1. Requirement Analysis &amp; Procurement</h3>
                            <ul class="list-disc pl-5 space-y-1 text-xs sm:text-sm">
                                <li>Finalizing system specifications for an FDM-based 3D printer.</li>
                                <li>Sourcing required mechanical, electrical, and electronic components (Extruder, Stepper Motors, Mainboard, Bed, and Power Supply).</li>
                            </ul>
                        </div>

                        <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                            <h3 class="font-bold text-slate-900">2. Mechanical Frame Assembly</h3>
                            <ul class="list-disc pl-5 space-y-1 text-xs sm:text-sm">
                                <li>Constructing the main chassis structure using aluminum extrusions.</li>
                                <li>Mounting linear rails, guide rods, stepper motors, and timing belts for X, Y, and Z axes.</li>
                            </ul>
                        </div>

                        <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                            <h3 class="font-bold text-slate-900">3. Electrical &amp; Electronics Wiring</h3>
                            <ul class="list-disc pl-5 space-y-1 text-xs sm:text-sm">
                                <li>Interfacing stepper motors, end stop switches, and thermistors with the main controller board.</li>
                                <li>Wiring the 24V power supply unit (PSU) to the hotend and heated build plate.</li>
                                <li>Performing short-circuit tests and continuity checks.</li>
                            </ul>
                        </div>

                        <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                            <h3 class="font-bold text-slate-900">4. Software Configuration &amp; Firmware Setup</h3>
                            <ul class="list-disc pl-5 space-y-1 text-xs sm:text-sm">
                                <li>Flashing open-source <strong>Marlin Firmware</strong> onto the microcontroller board.</li>
                                <li>Installing 3D slicing software (<strong>Ultimaker Cura / PrusaSlicer</strong>) on computer systems for CAD model processing.</li>
                            </ul>
                        </div>

                        <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                            <h3 class="font-bold text-slate-900">5. Calibration &amp; Testing</h3>
                            <ul class="list-disc pl-5 space-y-1 text-xs sm:text-sm">
                                <li>Performing motor steps/mm calculation, PID thermal tuning, and manual/auto bed leveling.</li>
                                <li>Executing initial test prints (e.g., 20mm calibration cube) to verify dimensional accuracy and layer adhesion.</li>
                            </ul>
                        </div>
                    </div>
                </div>

                <div class="bg-white rounded-3xl border border-slate-200 p-8 shadow-sm space-y-5">
                    <h2 class="text-2xl font-black text-slate-900 font-heading flex items-center gap-3">
                        <i class="fas fa-chart-line text-indigo-600"></i>
                        <span>Validation Results &amp; Documentation Links</span>
                    </h2>
                    <p class="text-sm text-slate-600 leading-relaxed">
                        Calibration test prints (20mm XYZ cube, retraction towers, and functional prototypes including planetary gearboxes and sensor enclosures) verified ±0.10mm dimensional accuracy and repeatable first-layer adhesion on the magnetic C-MAG build plate.
                    </p>
                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 pt-2">
                        <a href="<?= Helper::url('about-project') ?>" class="p-4 rounded-2xl bg-slate-50 border border-slate-200 hover:border-blue-500 transition text-xs font-bold text-slate-800 flex items-center justify-between">
                            <span>Full Background &amp; Aim</span>
                            <i class="fas fa-arrow-right text-blue-600"></i>
                        </a>
                        <a href="<?= Helper::url('project-development') ?>" class="p-4 rounded-2xl bg-slate-50 border border-slate-200 hover:border-blue-500 transition text-xs font-bold text-slate-800 flex items-center justify-between">
                            <span>13-Stage Journey</span>
                            <i class="fas fa-arrow-right text-blue-600"></i>
                        </a>
                        <a href="<?= Helper::url('final-project') ?>" class="p-4 rounded-2xl bg-slate-50 border border-slate-200 hover:border-blue-500 transition text-xs font-bold text-slate-800 flex items-center justify-between">
                            <span>Technical Dossier</span>
                            <i class="fas fa-arrow-right text-blue-600"></i>
                        </a>
                    </div>
                </div>
            </div>

            <!-- Right Column: Printer Image & Key Specs -->
            <div class="lg:col-span-4 space-y-6">
                <div class="bg-white rounded-3xl border border-slate-200 p-4 shadow-sm">
                    <img src="<?= Helper::asset('assets/images/ender3-pro-full.jpg') ?>"
                         alt="Creality Ender-3 Pro"
                         class="w-full h-56 object-cover rounded-2xl">
                    <div class="pt-3 px-1 flex items-center justify-between text-xs font-bold text-slate-900">
                        <span>Creality Ender-3 Pro</span>
                        <span class="font-mono text-blue-600">220×220×250 mm</span>
                    </div>
                </div>

                <div class="rounded-3xl bg-slate-950 text-white p-6 border border-slate-800 shadow-xl space-y-4">
                    <h3 class="font-bold text-base font-heading text-cyan-400 border-b border-slate-800 pb-3">
                        <i class="fas fa-microchip mr-2"></i>Ender-3 Pro Specs Summary
                    </h3>
                    <div class="space-y-2 text-xs">
                        <?php
                        $summarySpecs = array_merge(
                            array_slice($groupedSpecs['Core'] ?? [], 0, 2),
                            array_slice($groupedSpecs['Thermal'] ?? [], 0, 2),
                            array_slice($groupedSpecs['Electrical'] ?? [], 0, 1)
                        );
                        foreach ($summarySpecs as $s): ?>
                        <div class="p-2.5 rounded-xl bg-slate-900 border border-slate-800 flex justify-between gap-2">
                            <span class="text-slate-400"><?= htmlspecialchars((string)$s['spec_name']) ?></span>
                            <span class="font-mono font-bold text-slate-200 text-right"><?= htmlspecialchars((string)$s['spec_value']) ?> <?= htmlspecialchars((string)($s['unit'] ?? '')) ?></span>
                        </div>
                        <?php endforeach; ?>
                    </div>
                </div>
            </div>

        </div>
    </div>
</section>
