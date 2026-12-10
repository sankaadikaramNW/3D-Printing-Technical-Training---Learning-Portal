<?php
use App\Core\Helper;
?>

<!-- Hero Header -->
<section class="py-16 bg-[#0A2540] text-white relative dark-tech-grid-pattern border-b border-slate-800">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="max-w-3xl space-y-3">
            <span class="inline-flex items-center px-3 py-1 rounded-full bg-blue-900/60 text-cyan-400 text-xs font-bold uppercase tracking-wider border border-blue-700/60">
                App Tools &bull; Digital Design &amp; CAD
            </span>
            <h1 class="text-3xl sm:text-5xl font-black font-heading tracking-tight leading-tight">
                3D Modeling Software
            </h1>
            <p class="text-slate-300 text-sm sm:text-base leading-relaxed">
                Workspace interfaces and core panel layouts for the leading 3D modeling and digital sculpting platforms used prior to slicing for the Creality Ender-3 Pro.
            </p>
        </div>
    </div>
</section>

<!-- Software Guides -->
<section class="py-16 bg-slate-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-10">

        <?php
        $softwareList = [
            [
                'num' => '1',
                'name' => 'Blender',
                'badge' => 'Open-Source 3D Suite',
                'img' => 'assets/images/software/blender-interface.jpg',
                'points' => [
                    ['label' => '3D Viewport', 'text' => 'This is the large central area where 3D models are created and inspected.'],
                    ['label' => 'Workspace Tabs', 'text' => 'Located at the very top, these tabs (such as Layout, Modeling, Sculpting, UV Editing, Shading, and Animation) allow you to switch the interface to suit each specific task.'],
                    ['label' => 'Outliner and Properties', 'text' => 'On the top right, you can find the Outliner, which displays all objects in the scene, while below it is the Properties panel for adjusting dimensions, materials, and render settings.'],
                    ['label' => 'Toolbar and Timeline', 'text' => 'The Toolbar containing basic tools is located on the left, and the Timeline for animation is positioned at the bottom.'],
                ]
            ],
            [
                'num' => '2',
                'name' => 'Autodesk 3ds Max',
                'badge' => 'Precision Polygon & Industrial Modeling',
                'img' => 'assets/images/software/3dsmax-interface.jpg',
                'points' => [
                    ['label' => 'Four Viewports', 'text' => 'The central area is divided into four sections: Top, Left, Front, and Perspective. This allows you to view and accurately create the same 3D model from multiple angles simultaneously.'],
                    ['label' => 'Scene Explorer', 'text' => 'Located on the left, this panel manages all objects, lights, and cameras in the project as a list.'],
                    ['label' => 'Command Panel', 'text' => 'This is the main panel on the right side, where you create new 3D shapes (Create) and alter their forms (Modify).'],
                    ['label' => 'Main Toolbar and Ribbon', 'text' => 'Located at the top, these bars allow you to quickly select modeling tools and modifiers.'],
                ]
            ],
            [
                'num' => '3',
                'name' => 'ZBrush',
                'badge' => 'Digital Sculpting & High-Detail Mesh',
                'img' => 'assets/images/software/zbrush-interface.jpg',
                'points' => [
                    ['label' => 'Canvas', 'text' => 'The large central workspace is known as the Canvas; this is where digital sculpting (creating detailed 3D figures similar to clay modeling) takes place.'],
                    ['label' => 'Brush Palette (Left)', 'text' => 'From the panel on the left, you can select the Brush types, Strokes, and Alphas required for sculpting.'],
                    ['label' => 'Tool Palette (Right)', 'text' => 'The Tool panel on the right controls 3D meshes, SubTool components, and Geometry settings.'],
                    ['label' => 'LightBox', 'text' => 'Through the LightBox bar at the bottom, you can quickly open preset 3D models, brushes, and textures.'],
                ]
            ],
            [
                'num' => '4',
                'name' => 'SketchUp',
                'badge' => 'Fast CAD & Architectural Drafting',
                'img' => 'assets/images/software/sketchup-interface.jpg',
                'points' => [
                    ['label' => 'Drawing Area', 'text' => 'Featuring a much simpler appearance than other software, the central area allows you to easily draw 3D shapes along the red, green, and blue axes.'],
                    ['label' => 'Top Toolbar', 'text' => 'The bar at the top contains primary tools such as Line, Rectangle, Push/Pull (the tool that turns 2D shapes into 3D), Move, and Orbit.'],
                    ['label' => 'Default Tray', 'text' => 'Located on the right, this panel contains sections such as Entity Info, Tags, Materials, and Styles.'],
                    ['label' => 'Measurements Box', 'text' => 'Located in the bottom-right corner, the Measurements box allows you to type in exact dimensions for any shape you draw.'],
                ]
            ],
        ];
        foreach ($softwareList as $sw):
        ?>
        <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
            <div class="bg-[#0A2540] text-white px-6 py-4 flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                <h2 class="text-lg sm:text-xl font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">
                    <?= htmlspecialchars($sw['num'] . '. ' . $sw['name'], ENT_QUOTES, 'UTF-8') ?>
                </h2>
                <span class="text-xs font-mono text-cyan-300 bg-slate-900/70 px-3 py-1 rounded-full border border-slate-700 w-fit">
                    <?= htmlspecialchars($sw['badge'], ENT_QUOTES, 'UTF-8') ?>
                </span>
            </div>

            <div class="p-6 sm:p-8 grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
                <div class="lg:col-span-6 space-y-3">
                    <div class="rounded-2xl overflow-hidden border border-slate-200 bg-slate-950 shadow-sm cursor-pointer group relative"
                         onclick="window.openLightbox('<?= Helper::asset($sw['img']) ?>', '<?= addslashes($sw['num'] . '. ' . $sw['name']) ?>', '<?= addslashes($sw['badge']) ?>')">
                        <img src="<?= Helper::asset($sw['img']) ?>"
                             alt="<?= htmlspecialchars($sw['name'] . ' Interface', ENT_QUOTES, 'UTF-8') ?>"
                             class="w-full h-auto object-contain group-hover:scale-[1.02] transition duration-300">
                        <div class="absolute inset-0 bg-slate-950/35 opacity-0 group-hover:opacity-100 transition-opacity flex items-center justify-center text-white">
                            <span class="px-3.5 py-2 rounded-xl bg-blue-600 text-xs font-bold shadow-lg flex items-center gap-1.5">
                                <i class="fas fa-search-plus"></i> Enlarge Screenshot
                            </span>
                        </div>
                    </div>
                </div>

                <div class="lg:col-span-6 space-y-4">
                    <?php foreach ($sw['points'] as $pt): ?>
                    <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200/80 space-y-1">
                        <div class="text-sm font-bold text-slate-900"><?= htmlspecialchars($pt['label'], ENT_QUOTES, 'UTF-8') ?>:</div>
                        <p class="text-sm text-slate-700 leading-relaxed"><?= htmlspecialchars($pt['text'], ENT_QUOTES, 'UTF-8') ?></p>
                    </div>
                    <?php endforeach; ?>
                </div>
            </div>
        </div>
        <?php endforeach; ?>

    </div>
</section>
