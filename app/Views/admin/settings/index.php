<div class="max-w-4xl mx-auto space-y-8">
    <div class="flex items-center justify-between">
        <div>
            <h1 class="text-2xl font-extrabold text-brand-navy">Portal General Settings</h1>
            <p class="text-slate-500 text-xs">Configure site title, institutional contact details, and platform behavior.</p>
        </div>
        <a href="<?= base_url('admin/settings/printer-specs') ?>" class="px-4 py-2 bg-cyan-600 hover:bg-cyan-500 text-white font-bold rounded-xl text-xs flex items-center gap-2">
            <i class="fas fa-sliders-h"></i> FDM Printer Technical Specs
        </a>
    </div>

    <div class="bg-white rounded-2xl shadow-sm border border-slate-200 p-6 sm:p-8">
        <form action="<?= base_url('admin/settings/update') ?>" method="POST" class="space-y-6">
            <?= csrf_field() ?>

            <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200 flex items-center justify-between gap-4">
                <div>
                    <div class="text-sm font-bold text-slate-900">Home Page SLAF Crest Logo</div>
                    <p class="text-xs text-slate-500 mt-0.5">Show or hide the SLAF Crest logo on the Home Page Hero section.</p>
                </div>
                <label class="inline-flex items-center gap-2 cursor-pointer select-none">
                    <input type="checkbox" name="hero_crest_enabled" value="1" <?= setting('hero_crest_enabled', '1') === '1' ? 'checked' : '' ?> class="sr-only peer">
                    <span class="relative w-11 h-6 bg-slate-300 peer-focus:outline-none rounded-full peer peer-checked:bg-emerald-600 after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:rounded-full after:h-5 after:w-5 after:transition-all peer-checked:after:translate-x-5"></span>
                    <span class="text-xs font-bold text-slate-700"><?= setting('hero_crest_enabled', '1') === '1' ? 'ON' : 'OFF' ?></span>
                </label>
            </div>

            <div class="space-y-4">
                <h3 class="text-base font-bold text-brand-navy border-b border-slate-100 pb-2">Branding & Titles</h3>
                <div>
                    <label for="site_name" class="block text-xs font-bold text-slate-700 uppercase mb-2">Display Platform Name</label>
                    <input type="text" id="site_name" name="setting_site_name" value="<?= e(setting('site_name', 'Creality Ender-3 Pro FDM 3D Printer Training Portal')) ?>" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500">
                </div>
                <div>
                    <label for="site_subtitle" class="block text-xs font-bold text-slate-700 uppercase mb-2">Full Project Title</label>
                    <input type="text" id="site_subtitle" name="setting_site_subtitle" value="<?= e(setting('site_subtitle', 'CREALITY ENDER-3 PRO (FDM) 3D PRINTER TECHNICAL TRAINING & LEARNING MODULE')) ?>" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500">
                </div>
                <div>
                    <label for="site_tagline" class="block text-xs font-bold text-slate-700 uppercase mb-2">Tagline</label>
                    <input type="text" id="site_tagline" name="setting_site_tagline" value="<?= e(setting('site_tagline', 'Learn. Design. Print. Innovate.')) ?>" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500">
                </div>
            </div>

            <div class="space-y-4 pt-4">
                <h3 class="text-base font-bold text-brand-navy border-b border-slate-100 pb-2">Institutional Contact</h3>
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
                    <div>
                        <label for="contact_email" class="block text-xs font-bold text-slate-700 uppercase mb-2">Contact Email</label>
                        <input type="email" id="contact_email" name="setting_contact_email" value="<?= e(setting('contact_email', 'training.fdm@slaf.gov.lk')) ?>" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500">
                    </div>
                    <div>
                        <label for="contact_phone" class="block text-xs font-bold text-slate-700 uppercase mb-2">Telephone / Intercom</label>
                        <input type="text" id="contact_phone" name="setting_contact_phone" value="<?= e(setting('contact_phone', '+94 11 244 1044 (Ext. 3450)')) ?>" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-cyan-500">
                    </div>
                </div>
            </div>

            <div class="flex items-center justify-end gap-3 pt-6 border-t border-slate-100">
                <button type="submit" class="px-6 py-2.5 bg-brand-navy hover:bg-slate-800 text-white font-bold rounded-xl text-sm shadow-sm transition">Save Settings</button>
            </div>
        </form>
    </div>
</div>
