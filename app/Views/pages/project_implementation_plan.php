<?php
use App\Core\Helper;
?>

<!-- Page Header Hero -->
<section class="py-16 bg-[#0A2540] text-white relative dark-tech-grid-pattern border-b border-slate-800">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="max-w-3xl space-y-3">
            <span class="inline-flex items-center px-3 py-1 rounded-full bg-blue-900/60 text-cyan-400 text-xs font-bold uppercase tracking-wider border border-blue-700/60">
                Introduction &bull; Implementation Roadmap
            </span>
            <h1 class="text-3xl sm:text-5xl font-black font-heading tracking-tight leading-tight">
                Project Implementation Plan
            </h1>
            <p class="text-slate-300 text-sm sm:text-base font-medium">
                Project planning and implementation for practical training.
            </p>
        </div>
    </div>
</section>

<!-- Implementation Phases -->
<section class="py-16 bg-slate-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-12">

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            <div class="bg-white rounded-2xl border border-slate-200 p-6 shadow-sm space-y-3">
                <span class="px-2.5 py-1 rounded-lg bg-blue-50 text-blue-700 font-mono text-xs font-bold">PHASE 01</span>
                <h3 class="text-lg font-bold text-slate-900">Hardware Procurement &amp; Inspection</h3>
                <p class="text-xs text-slate-600 leading-relaxed">
                    Verify Creality Ender-3 Pro kit components: 40×40 Y-axis rail, MeanWell LRS-350-24 PSU, V4.2.2 32-bit board, MK8 extruder, and C-MAG bed.
                </p>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 p-6 shadow-sm space-y-3">
                <span class="px-2.5 py-1 rounded-lg bg-emerald-50 text-emerald-700 font-mono text-xs font-bold">PHASE 02</span>
                <h3 class="text-lg font-bold text-slate-900">Mechanical Assembly &amp; Calibration</h3>
                <p class="text-xs text-slate-600 leading-relaxed">
                    Square gantry frame, tune V-wheel eccentric nuts, tension GT2 belts, verify 230V PSU setting, and perform 4-corner hot bed leveling.
                </p>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 p-6 shadow-sm space-y-3">
                <span class="px-2.5 py-1 rounded-lg bg-indigo-50 text-indigo-700 font-mono text-xs font-bold">PHASE 03</span>
                <h3 class="text-lg font-bold text-slate-900">Curriculum &amp; Practical Training</h3>
                <p class="text-xs text-slate-600 leading-relaxed">
                    Conduct trainee workshops across CAD modeling, UltiMaker Cura slicing, filament loading, first-layer inspection, and safety SOPs.
                </p>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 p-6 shadow-sm space-y-3">
                <span class="px-2.5 py-1 rounded-lg bg-sky-50 text-sky-700 font-mono text-xs font-bold">PHASE 04</span>
                <h3 class="text-lg font-bold text-slate-900">Portal Deployment &amp; Assessment</h3>
                <p class="text-xs text-slate-600 leading-relaxed">
                    Launch air-gapped digital training portal with interactive slicing simulator, troubleshooting matrix, and competency assessments.
                </p>
            </div>
        </div>

        <?php if (!empty($stages)): ?>
        <div class="bg-white rounded-3xl border border-slate-200 p-8 shadow-sm space-y-6">
            <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-slate-100 pb-4">
                <div>
                    <h2 class="text-xl font-black text-slate-900">Detailed 13-Stage Implementation Milestones</h2>
                    <p class="text-xs text-slate-500 mt-1">Chronological engineering execution stages for the Ender-3 Pro training unit.</p>
                </div>
                <a href="<?= Helper::url('project-development') ?>" class="px-4 py-2 rounded-xl bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold transition shrink-0">
                    View Full 13-Stage Chronicle &rarr;
                </a>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                <?php foreach (array_slice($stages, 0, 6) as $st): ?>
                <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200 space-y-2">
                    <div class="flex items-center justify-between text-xs">
                        <span class="font-mono font-bold text-blue-700">Stage <?= sprintf('%02d', (int)$st['stage_number']) ?></span>
                        <span class="text-[11px] text-slate-500"><?= htmlspecialchars((string)$st['phase_name']) ?></span>
                    </div>
                    <h4 class="font-bold text-slate-900 text-sm"><?= htmlspecialchars((string)$st['title']) ?></h4>
                    <p class="text-xs text-slate-600 line-clamp-2"><?= htmlspecialchars((string)$st['summary']) ?></p>
                </div>
                <?php endforeach; ?>
            </div>
        </div>
        <?php endif; ?>

    </div>
</section>
