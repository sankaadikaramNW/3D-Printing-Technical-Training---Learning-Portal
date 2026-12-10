<?php
use App\Core\Helper;
?>

<!-- Page Header Hero -->
<section class="py-16 bg-[#0A2540] text-white relative dark-tech-grid-pattern border-b border-slate-800">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="max-w-3xl space-y-3">
            <span class="inline-flex items-center px-3 py-1 rounded-full bg-blue-900/60 text-cyan-400 text-xs font-bold uppercase tracking-wider border border-blue-700/60">
                Introduction &bull; Competency Framework
            </span>
            <h1 class="text-3xl sm:text-5xl font-black font-heading tracking-tight leading-tight">
                Competency Part of the Project Role
            </h1>
            <p class="text-cyan-300 text-sm sm:text-base font-bold tracking-wider uppercase">
                CAPABILITY &amp; WORKFLOW
            </p>
        </div>
    </div>
</section>

<!-- Capability & Workflow Section -->
<section class="py-16 bg-slate-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-12">

        <!-- 5-Step End-to-End Capability Workflow -->
        <div class="bg-white rounded-3xl border border-slate-200 p-8 shadow-sm space-y-6">
            <div class="max-w-2xl">
                <h2 class="text-2xl font-black text-slate-900 font-heading">End-to-End Engineering Capability &amp; Workflow</h2>
                <p class="text-xs sm:text-sm text-slate-600 mt-1">
                    Core practical competencies developed by trainees operating the Creality Ender-3 Pro FDM training module.
                </p>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-4">
                <div class="p-5 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                    <span class="text-xs font-mono font-black text-blue-600">01 / DESIGN</span>
                    <h3 class="font-bold text-slate-900 text-sm">Parametric CAD</h3>
                    <p class="text-xs text-slate-600 leading-relaxed">Design functional parts respecting overhangs, wall thickness, and Ender-3 Pro 220×220×250mm volume.</p>
                </div>

                <div class="p-5 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                    <span class="text-xs font-mono font-black text-indigo-600">02 / SLICE</span>
                    <h3 class="font-bold text-slate-900 text-sm">Cura G-Code Prep</h3>
                    <p class="text-xs text-slate-600 leading-relaxed">Configure layer height (0.12–0.28mm), 4+ walls, Gyroid infill, and 5–6mm Bowden retraction.</p>
                </div>

                <div class="p-5 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                    <span class="text-xs font-mono font-black text-emerald-600">03 / CALIBRATE</span>
                    <h3 class="font-bold text-slate-900 text-sm">Machine Readiness</h3>
                    <p class="text-xs text-slate-600 leading-relaxed">Execute 4-corner paper leveling at 60°C, degrease C-MAG bed with 99% IPA, and load 1.75mm filament.</p>
                </div>

                <div class="p-5 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                    <span class="text-xs font-mono font-black text-amber-600">04 / FABRICATE</span>
                    <h3 class="font-bold text-slate-900 text-sm">Print Execution</h3>
                    <p class="text-xs text-slate-600 leading-relaxed">Monitor first-layer squish, thermal stability (PID), and extruder flow during active printing.</p>
                </div>

                <div class="p-5 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                    <span class="text-xs font-mono font-black text-rose-600">05 / INSPECT</span>
                    <h3 class="font-bold text-slate-900 text-sm">QA &amp; Diagnostics</h3>
                    <p class="text-xs text-slate-600 leading-relaxed">Verify ±0.10mm tolerances with calipers and diagnose stringing, warping, or nozzle clogs.</p>
                </div>
            </div>
        </div>

        <!-- Role Competency Breakdown -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
            <div class="bg-white rounded-2xl border border-slate-200 p-6 shadow-sm space-y-3">
                <div class="w-11 h-11 rounded-xl bg-blue-50 text-blue-600 flex items-center justify-center text-lg">
                    <i class="fas fa-wrench"></i>
                </div>
                <h3 class="text-base font-bold text-slate-900">Mechanical &amp; Maintenance Competency</h3>
                <p class="text-xs text-slate-600 leading-relaxed">
                    Eccentric nut adjustment, GT2 belt tensioning, T8 lead screw lubrication, PTFE Bowden coupler seating, and hot-tightening MK8 brass nozzles at 235°C.
                </p>
                <a href="<?= Helper::url('hardware-anatomy') ?>" class="inline-block text-xs font-bold text-blue-600 hover:underline">
                    Open Hardware Anatomy &rarr;
                </a>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 p-6 shadow-sm space-y-3">
                <div class="w-11 h-11 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center text-lg">
                    <i class="fas fa-list-check"></i>
                </div>
                <h3 class="text-base font-bold text-slate-900">Operational &amp; Safety Competency</h3>
                <p class="text-xs text-slate-600 leading-relaxed">
                    Executing the 5-phase pre-flight checklist, verifying MeanWell 24V PSU safety, Marlin Thermal Runaway Protection, and safe part removal below 35°C.
                </p>
                <a href="<?= Helper::url('preflight-checklist') ?>" class="inline-block text-xs font-bold text-blue-600 hover:underline">
                    Open Pre-Flight Checklist &rarr;
                </a>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 p-6 shadow-sm space-y-3">
                <div class="w-11 h-11 rounded-xl bg-indigo-50 text-indigo-600 flex items-center justify-center text-lg">
                    <i class="fas fa-calculator"></i>
                </div>
                <h3 class="text-base font-bold text-slate-900">Slicing &amp; Cost Estimation Competency</h3>
                <p class="text-xs text-slate-600 leading-relaxed">
                    Selecting PLA, PLA+, PETG, ABS, or TPU parameters and estimating filament mass, build duration, and material cost before starting fabrication.
                </p>
                <a href="<?= Helper::url('slicing-simulator') ?>" class="inline-block text-xs font-bold text-blue-600 hover:underline">
                    Launch Slicing Simulator &rarr;
                </a>
            </div>
        </div>

    </div>
</section>
