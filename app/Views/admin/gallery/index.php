<div class="space-y-6">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
            <h1 class="text-2xl font-extrabold text-brand-navy">Project &amp; Training Gallery Manager</h1>
            <p class="text-slate-500 text-xs">Upload, edit, or remove photos displayed on the Home Page Gallery and public Gallery page.</p>
        </div>
        <div class="flex items-center gap-2.5">
            <a href="<?= base_url('gallery') ?>" target="_blank" class="px-4 py-2.5 bg-white hover:bg-slate-50 text-slate-700 border border-slate-200 font-bold rounded-xl text-xs shadow-xs flex items-center gap-2">
                <i class="fas fa-external-link-alt text-blue-600"></i> View Public Gallery
            </a>
            <a href="<?= base_url('admin/gallery/create') ?>" class="px-5 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-bold rounded-xl text-sm shadow-sm flex items-center gap-2">
                <i class="fas fa-plus"></i> Upload Photo
            </a>
        </div>
    </div>

    <?php if (empty($images)): ?>
        <div class="bg-white rounded-2xl border border-dashed border-slate-300 p-12 text-center space-y-3">
            <div class="w-12 h-12 mx-auto rounded-2xl bg-blue-50 text-blue-600 flex items-center justify-center text-xl">
                <i class="fas fa-images"></i>
            </div>
            <p class="text-sm font-semibold text-slate-700">No photos in the gallery yet.</p>
            <a href="<?= base_url('admin/gallery/create') ?>" class="inline-flex items-center gap-2 px-5 py-2.5 bg-blue-600 text-white rounded-xl text-xs font-bold">
                <i class="fas fa-plus"></i> Upload First Photo
            </a>
        </div>
    <?php else: ?>
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
        <?php foreach ($images as $img): ?>
            <div class="bg-white rounded-2xl border border-slate-200 overflow-hidden shadow-sm flex flex-col justify-between group">
                <div>
                    <div class="relative h-44 overflow-hidden bg-slate-900">
                        <img src="<?= asset($img['image_url'] ?? $img['image_path'] ?? '') ?>" alt="<?= e($img['title'] ?? 'Gallery Photo') ?>" class="w-full h-full object-cover group-hover:scale-105 transition duration-300">
                        <?php if (!empty($img['stage_tag'])): ?>
                        <span class="absolute top-2.5 right-2.5 px-2 py-0.5 rounded bg-slate-950/80 text-cyan-300 text-[10px] font-mono font-bold">
                            <?= e($img['stage_tag']) ?>
                        </span>
                        <?php endif; ?>
                    </div>
                    <div class="p-4 space-y-1">
                        <div class="text-[11px] font-bold text-blue-600"><?= e($img['category'] ?? 'Training Sessions') ?></div>
                        <h4 class="font-bold text-slate-800 text-sm line-clamp-1"><?= e($img['title'] ?? 'Gallery Photo') ?></h4>
                        <p class="text-xs text-slate-500 line-clamp-2"><?= e($img['description'] ?? '') ?></p>
                    </div>
                </div>
                <div class="p-3 bg-slate-50 border-t border-slate-100 flex items-center justify-between text-xs">
                    <span class="text-[11px] font-mono text-slate-400">Order: <?= (int)($img['sort_order'] ?? 0) ?></span>
                    <div class="flex items-center gap-3">
                        <a href="<?= base_url('admin/gallery/edit/' . ($img['id'] ?? 0)) ?>" class="text-blue-600 hover:text-blue-800 font-bold">Edit</a>
                        <a href="<?= base_url('admin/gallery/delete/' . ($img['id'] ?? 0)) ?>" onclick="return confirm('Delete this photo from the gallery?');" class="text-rose-600 hover:text-rose-800 font-bold">Delete</a>
                    </div>
                </div>
            </div>
        <?php endforeach; ?>
    </div>
    <?php endif; ?>
</div>
