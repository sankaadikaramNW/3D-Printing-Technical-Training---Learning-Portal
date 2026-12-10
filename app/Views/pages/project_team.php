<?php
use App\Core\Helper;
?>

<!-- Page Header Hero -->
<section class="py-16 bg-[#0A2540] text-white relative dark-tech-grid-pattern border-b border-slate-800">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="max-w-3xl space-y-3">
            <span class="inline-flex items-center px-3 py-1 rounded-full bg-blue-900/60 text-cyan-400 text-xs font-bold uppercase tracking-wider border border-blue-700/60">
                Introduction &bull; Project Organization
            </span>
            <h1 class="text-3xl sm:text-5xl font-black font-heading tracking-tight leading-tight uppercase">
                ENDER 3 3D PRINTER PROJECT TEAM
            </h1>
            <p class="text-slate-300 text-sm sm:text-base">
                Multidisciplinary engineering team responsible for assembling, calibrating, documenting, and deploying the Creality Ender-3 Pro FDM 3D Printer technical training module.
            </p>
        </div>
    </div>
</section>

<!-- Project Team Content -->
<section class="py-16 bg-slate-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-12">

        <!-- Banner Card with Printer Image -->
        <div class="bg-white rounded-3xl border border-slate-200 shadow-sm p-6 sm:p-10 grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
            <div class="lg:col-span-5">
                <img src="<?= Helper::asset('assets/images/ender3-pro-full.jpg') ?>"
                     alt="Creality Ender-3 Pro Training Platform"
                     class="w-full h-64 object-cover rounded-2xl border border-slate-200 shadow-sm">
            </div>
            <div class="lg:col-span-7 space-y-4">
                <span class="px-3 py-1 rounded-full bg-blue-50 text-blue-700 text-xs font-bold uppercase tracking-wider border border-blue-100">
                    Collaborative Engineering Unit
                </span>
                <h2 class="text-2xl sm:text-3xl font-black text-slate-900 font-heading">
                    Technical Training &amp; Additive Manufacturing Team
                </h2>
                <p class="text-sm text-slate-600 leading-relaxed">
                    The Ender 3 3D Printer Project Team brings together mechanical assembly, electronics &amp; power integration, CAD &amp; slicing engineering, and digital training portal development to deliver a complete hands-on FDM learning system.
                </p>
                <div class="flex flex-wrap gap-3 pt-1">
                    <a href="<?= Helper::url('project-report') ?>" class="px-5 py-2.5 rounded-xl bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold transition shadow-sm">
                        View Project Report &rarr;
                    </a>
                    <a href="<?= Helper::url('project-implementation-plan') ?>" class="px-5 py-2.5 rounded-xl bg-slate-100 hover:bg-slate-200 text-slate-800 text-xs font-bold transition">
                        Project Implementation Plan
                    </a>
                </div>
            </div>
        </div>

        <!-- Project Team Members Roster -->
        <div class="bg-white rounded-3xl border border-slate-200 p-8 shadow-sm space-y-6">
            <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-slate-100 pb-4">
                <div>
                    <span class="px-3 py-1 rounded-full bg-blue-50 text-blue-700 text-xs font-bold uppercase tracking-wider border border-blue-100">
                        Team Roster
                    </span>
                    <h2 class="text-xl font-black text-slate-900 mt-2">ENDER 3 3D PRINTER PROJECT TEAM MEMBERS</h2>
                    <p class="text-xs text-slate-500 mt-1">Official project team members for the Creality Ender-3 Pro training initiative.</p>
                </div>
                <span class="px-3 py-1.5 rounded-xl bg-slate-100 text-slate-700 text-xs font-mono font-bold shrink-0">
                    Total Members: 09
                </span>
            </div>

            <div class="overflow-x-auto rounded-2xl border border-slate-200">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-[#0A2540] text-white text-xs uppercase tracking-wider">
                            <th class="py-3.5 px-4 font-bold">Photo (4.5H &times; 4.3W)</th>
                            <th class="py-3.5 px-4 font-bold">S/No</th>
                            <th class="py-3.5 px-4 font-bold">Svc No</th>
                            <th class="py-3.5 px-4 font-bold">Rank</th>
                            <th class="py-3.5 px-4 font-bold">Name</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-200 text-sm text-slate-800 bg-white">
                        <?php
                        $roster = $teamMembers ?? \App\Models\ProjectTeam::getMembersWithPhotos();
                        foreach ($roster as $member):
                            $hasPhoto = !empty($member['photo']);
                        ?>
                        <tr class="hover:bg-blue-50/50 transition-colors">
                            <td class="py-3 px-4">
                                <div class="rounded-xl border border-slate-200 bg-slate-100 overflow-hidden shadow-xs flex items-center justify-center <?= $hasPhoto ? 'cursor-pointer hover:ring-2 hover:ring-blue-500 transition' : '' ?>"
                                     style="width: 4.3cm; height: 4.5cm; aspect-ratio: 4.3 / 4.5;"
                                     <?php if ($hasPhoto): ?>
                                     onclick="window.openLightbox('<?= Helper::asset($member['photo']) ?>', '<?= addslashes($member['rank'] . ' ' . $member['name']) ?>', 'Svc No: <?= addslashes($member['svc']) ?>')"
                                     <?php endif; ?>>
                                    <?php if ($hasPhoto): ?>
                                        <img src="<?= Helper::asset($member['photo']) ?>"
                                             alt="<?= htmlspecialchars($member['rank'] . ' ' . $member['name'], ENT_QUOTES, 'UTF-8') ?>"
                                             class="w-full h-full object-cover object-top">
                                    <?php else: ?>
                                        <div class="text-center p-2 text-slate-400 space-y-1">
                                            <i class="fas fa-user text-3xl"></i>
                                            <div class="text-[10px] font-mono font-bold">4.3W &times; 4.5H</div>
                                        </div>
                                    <?php endif; ?>
                                </div>
                            </td>
                            <td class="py-3 px-4 font-mono font-bold text-slate-600"><?= htmlspecialchars($member['sno']) ?></td>
                            <td class="py-3 px-4 font-mono font-semibold text-blue-700"><?= htmlspecialchars($member['svc']) ?></td>
                            <td class="py-3 px-4">
                                <span class="px-2.5 py-0.5 rounded-full bg-slate-100 text-slate-800 text-xs font-bold font-mono">
                                    <?= htmlspecialchars($member['rank']) ?>
                                </span>
                            </td>
                            <td class="py-3 px-4 font-semibold text-slate-900"><?= htmlspecialchars($member['name']) ?></td>
                        </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</section>
