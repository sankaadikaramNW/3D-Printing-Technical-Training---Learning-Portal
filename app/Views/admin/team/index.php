<div class="space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
            <h1 class="text-2xl font-extrabold text-brand-navy">Project Team Member Photos</h1>
            <p class="text-slate-500 text-xs mt-1">
                Upload or replace portrait photos for all 09 project team members. Displayed in <span class="font-mono font-bold text-slate-700">4.5 H &times; 4.3 W</span> format on the Project Team page.
            </p>
        </div>
        <a href="<?= base_url('project-team') ?>" target="_blank" class="px-4 py-2.5 bg-white hover:bg-slate-50 text-slate-700 border border-slate-200 font-bold rounded-xl text-xs shadow-xs flex items-center gap-2 shrink-0">
            <i class="fas fa-external-link-alt text-blue-600"></i> View Team Roster Page
        </a>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-6">
        <?php foreach (($members ?? []) as $m):
            $sno = $m['sno'];
            $hasPhoto = !empty($m['photo']);
        ?>
        <div class="bg-white rounded-2xl border border-slate-200 shadow-xs p-5 flex flex-col justify-between space-y-4">
            <div class="flex items-start gap-4">
                <!-- 4.5 H x 4.3 W Portrait Frame -->
                <div class="rounded-xl border border-slate-200 bg-slate-100 overflow-hidden shrink-0 flex items-center justify-center relative"
                     style="width: 4.3cm; height: 4.5cm; aspect-ratio: 4.3 / 4.5;">
                    <?php if ($hasPhoto): ?>
                        <img src="<?= asset($m['photo']) ?>"
                             alt="<?= e($m['rank'] . ' ' . $m['name']) ?>"
                             class="w-full h-full object-cover object-top">
                    <?php else: ?>
                        <div class="text-center p-2 text-slate-400 space-y-1">
                            <i class="fas fa-user text-3xl"></i>
                            <div class="text-[10px] font-mono font-bold">4.3W &times; 4.5H</div>
                            <div class="text-[9px]">No Photo</div>
                        </div>
                    <?php endif; ?>
                </div>

                <div class="min-w-0 flex-1 space-y-1.5">
                    <div class="flex items-center gap-2">
                        <span class="px-2 py-0.5 rounded bg-blue-50 text-blue-700 font-mono font-bold text-[11px]">#<?= e($sno) ?></span>
                        <span class="px-2 py-0.5 rounded-full bg-slate-100 text-slate-700 font-mono font-bold text-[11px]"><?= e($m['rank']) ?></span>
                    </div>
                    <h3 class="font-bold text-slate-900 text-sm leading-snug"><?= e($m['name']) ?></h3>
                    <div class="text-xs font-mono font-semibold text-blue-700"><?= e($m['svc']) ?></div>
                </div>
            </div>

            <div class="pt-3 border-t border-slate-100 space-y-2.5">
                <form action="<?= base_url('admin/team/upload/' . $sno) ?>" method="POST" enctype="multipart/form-data" class="space-y-2">
                    <?= csrf_field() ?>
                    <input type="file"
                           name="photo_file"
                           accept="image/jpeg,image/png,image/webp,image/gif"
                           required
                           class="w-full text-[11px] text-slate-600 file:mr-2 file:py-1.5 file:px-3 file:rounded-lg file:border-0 file:text-[11px] file:font-bold file:bg-blue-50 file:text-blue-700 hover:file:bg-blue-100 border border-slate-200 rounded-xl p-1 bg-slate-50">
                    <div class="flex items-center gap-2">
                        <button type="submit" class="flex-1 py-2 px-3 bg-blue-600 hover:bg-blue-700 text-white font-bold text-xs rounded-xl transition cursor-pointer">
                            <i class="fas fa-upload mr-1"></i> <?= $hasPhoto ? 'Replace Photo' : 'Upload Photo' ?>
                        </button>
                    </div>
                </form>

                <?php if ($hasPhoto): ?>
                <form action="<?= base_url('admin/team/delete/' . $sno) ?>" method="POST" onsubmit="return confirm('Remove this team member photo?');">
                    <?= csrf_field() ?>
                    <button type="submit" class="w-full py-1.5 px-3 bg-rose-50 hover:bg-rose-100 text-rose-700 border border-rose-200 font-bold text-xs rounded-xl transition cursor-pointer">
                        <i class="fas fa-trash-alt mr-1"></i> Remove Photo
                    </button>
                </form>
                <?php endif; ?>
            </div>
        </div>
        <?php endforeach; ?>
    </div>
</div>
