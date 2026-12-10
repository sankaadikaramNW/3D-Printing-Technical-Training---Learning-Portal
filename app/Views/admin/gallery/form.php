<?php
$catOptions = $categories ?? [
    'Project Development',
    'Printer Fabrication',
    'Components',
    'Assembly & Wiring',
    'Printing Process',
    'Printed Objects',
    'Training Sessions'
];
$selectedCat = $image['category'] ?? 'Training Sessions';
?>
<div class="max-w-2xl mx-auto space-y-6">
    <div>
        <a href="<?= base_url('admin/gallery') ?>" class="text-xs text-cyan-600 hover:underline flex items-center gap-1 mb-1">
            <i class="fas fa-arrow-left text-[10px]"></i> Back to Gallery
        </a>
        <h1 class="text-2xl font-extrabold text-brand-navy"><?= isset($image) ? 'Edit Gallery Photo' : 'Add New Gallery Photo' ?></h1>
        <p class="text-xs text-slate-500 mt-1">Uploaded photos appear automatically on the Home Page Gallery and the full Photo Gallery page.</p>
    </div>

    <div class="bg-white rounded-2xl shadow-sm border border-slate-200 p-6 sm:p-8">
        <form action="<?= base_url(isset($image) ? 'admin/gallery/update/' . ($image['id'] ?? 0) : 'admin/gallery/store') ?>"
              method="POST"
              enctype="multipart/form-data"
              class="space-y-6">
            <?= csrf_field() ?>

            <div>
                <label for="title" class="block text-xs font-bold text-slate-700 uppercase mb-2">Photo Title *</label>
                <input type="text"
                       id="title"
                       name="title"
                       required
                       placeholder="e.g., Ender-3 Pro First Layer Calibration Test"
                       value="<?= e($image['title'] ?? '') ?>"
                       class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500">
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                <div class="sm:col-span-2">
                    <label for="category" class="block text-xs font-bold text-slate-700 uppercase mb-2">Category *</label>
                    <select id="category" name="category" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500">
                        <?php foreach ($catOptions as $cat): ?>
                            <option value="<?= e($cat) ?>" <?= ($selectedCat === $cat) ? 'selected' : '' ?>><?= e($cat) ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div>
                    <label for="sort_order" class="block text-xs font-bold text-slate-700 uppercase mb-2">Sort Order</label>
                    <input type="number"
                           id="sort_order"
                           name="sort_order"
                           value="<?= (int)($image['sort_order'] ?? 0) ?>"
                           class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500">
                </div>
            </div>

            <div>
                <label for="stage_tag" class="block text-xs font-bold text-slate-700 uppercase mb-2">Stage Tag (Optional)</label>
                <input type="text"
                       id="stage_tag"
                       name="stage_tag"
                       placeholder="e.g., Stage 06, Calibration, Lab Session"
                       value="<?= e($image['stage_tag'] ?? '') ?>"
                       class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500">
            </div>

            <div class="space-y-3">
                <label for="image_file" class="block text-xs font-bold text-slate-700 uppercase">
                    Upload Image File <?= isset($image) ? '(Leave empty to keep current photo)' : '*' ?>
                </label>
                <input type="file"
                       id="image_file"
                       name="image_file"
                       accept="image/jpeg,image/png,image/webp,image/gif"
                       class="w-full text-sm text-slate-600 file:mr-4 file:py-2.5 file:px-4 file:rounded-xl file:border-0 file:text-xs file:font-bold file:bg-blue-50 file:text-blue-700 hover:file:bg-blue-100 border border-slate-200 rounded-xl p-1.5 bg-slate-50">

                <div id="gallery-preview-wrap" class="<?= empty($image['image_url']) ? 'hidden' : '' ?> mt-3 p-3 rounded-xl bg-slate-50 border border-slate-200">
                    <div class="text-[11px] font-bold text-slate-500 uppercase mb-2">Preview</div>
                    <img id="gallery-preview-img"
                         src="<?= !empty($image['image_url']) ? asset($image['image_url']) : '' ?>"
                         alt="Gallery Preview"
                         class="max-h-52 rounded-xl object-contain border border-slate-200 bg-white">
                </div>

                <div>
                    <label for="image_url" class="block text-[11px] font-semibold text-slate-500 mt-2 mb-1">Or Existing Asset Path / URL (Optional if uploading file above)</label>
                    <input type="text"
                           id="image_url"
                           name="image_url"
                           placeholder="assets/images/gallery/..."
                           value="<?= e($image['image_url'] ?? '') ?>"
                           class="w-full px-4 py-2 bg-slate-50 border border-slate-200 rounded-xl text-xs font-mono text-slate-700 focus:outline-none focus:ring-2 focus:ring-cyan-500">
                </div>
            </div>

            <div>
                <label for="description" class="block text-xs font-bold text-slate-700 uppercase mb-2">Description / Caption</label>
                <textarea id="description" name="description" rows="3" placeholder="Brief technical description of what this photo shows..." class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500"><?= e($image['description'] ?? $image['caption'] ?? '') ?></textarea>
            </div>

            <div class="flex items-center justify-end gap-3 pt-6 border-t border-slate-100">
                <a href="<?= base_url('admin/gallery') ?>" class="px-5 py-2.5 bg-slate-100 hover:bg-slate-200 text-slate-700 font-semibold rounded-xl text-sm transition">Cancel</a>
                <button type="submit" class="px-6 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-bold rounded-xl text-sm shadow-sm transition">Save Photo</button>
            </div>
        </form>
    </div>
</div>

<script>
document.getElementById('image_file')?.addEventListener('change', function (e) {
    const file = e.target.files?.[0];
    const wrap = document.getElementById('gallery-preview-wrap');
    const img = document.getElementById('gallery-preview-img');
    if (file && wrap && img) {
        const reader = new FileReader();
        reader.onload = function (ev) {
            img.src = ev.target.result;
            wrap.classList.remove('hidden');
        };
        reader.readAsDataURL(file);
    }
});
</script>
