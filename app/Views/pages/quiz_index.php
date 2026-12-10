<?php
use App\Core\Helper;
?>

<!-- Header Hero -->
<div class="bg-[#0A2540] text-white py-16 border-b border-slate-800">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <span class="px-4 py-1.5 rounded-full bg-blue-500/20 text-blue-300 font-semibold text-xs tracking-wider uppercase inline-block mb-4 border border-blue-400/30">
            3D Printing Value &amp; Advantages
        </span>
        <h1 class="text-3xl sm:text-5xl font-black tracking-tight mb-4 text-white">
            Why Learn 3D Printing Technology?
        </h1>
        <p class="text-slate-200 max-w-3xl mx-auto text-base sm:text-lg leading-relaxed">
            Learning 3D printing technology is a valuable investment in today's technical landscape, offering several practical, creative, and professional advantages:
        </p>
    </div>
</div>

<!-- Advantages & Applications Grid -->
<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
    <div class="grid grid-cols-1 md:grid-cols-2 gap-8">

        <!-- 1. Rapid Prototyping -->
        <div class="bg-white rounded-3xl shadow-sm border border-slate-200 p-7 space-y-4 hover:border-blue-500 hover:shadow-lg transition">
            <div class="flex items-center gap-3 pb-3 border-b border-slate-100">
                <span class="w-10 h-10 rounded-xl bg-blue-600 text-white font-mono font-bold text-sm flex items-center justify-center shrink-0">1</span>
                <h2 class="text-xl font-black text-slate-900">Rapid Prototyping</h2>
            </div>
            <p class="text-sm text-slate-600 leading-relaxed">
                You can turn a concept into a physical object within hours by designing it in CAD software and printing it. If you spot a design flaw or need to adjust dimensions, you can modify the digital file and print a revised version immediately.
            </p>
        </div>

        <!-- 2. Custom and Spare Parts on Demand -->
        <div class="bg-white rounded-3xl shadow-sm border border-slate-200 p-7 space-y-4 hover:border-blue-500 hover:shadow-lg transition">
            <div class="flex items-center gap-3 pb-3 border-b border-slate-100">
                <span class="w-10 h-10 rounded-xl bg-emerald-600 text-white font-mono font-bold text-sm flex items-center justify-center shrink-0">2</span>
                <h2 class="text-xl font-black text-slate-900">Custom and Spare Parts on Demand</h2>
            </div>
            <div class="space-y-3 text-sm text-slate-600 leading-relaxed">
                <p>
                    <strong class="text-slate-900">Replacements:</strong> Manufacture hard-to-find or expensive small plastic components, gears, clips, and brackets yourself rather than waiting for replacements.
                </p>
                <p>
                    <strong class="text-slate-900">DIY &amp; Electronics:</strong> Design and print custom enclosures, sensor mounts, and cable organizers tailored to the exact measurements of your hardware projects.
                </p>
            </div>
        </div>

        <!-- 3. Cost-Effectiveness -->
        <div class="bg-white rounded-3xl shadow-sm border border-slate-200 p-7 space-y-4 hover:border-blue-500 hover:shadow-lg transition">
            <div class="flex items-center gap-3 pb-3 border-b border-slate-100">
                <span class="w-10 h-10 rounded-xl bg-indigo-600 text-white font-mono font-bold text-sm flex items-center justify-center shrink-0">3</span>
                <h2 class="text-xl font-black text-slate-900">Cost-Effectiveness</h2>
            </div>
            <p class="text-sm text-slate-600 leading-relaxed">
                Traditional plastic manufacturing requires expensive injection molds, making single items or small runs prohibitively costly. A 3D printer allows you to produce one-off items or small batches at a very low material cost.
            </p>
        </div>

        <!-- 4. Multidisciplinary Technical Skills -->
        <div class="bg-white rounded-3xl shadow-sm border border-slate-200 p-7 space-y-4 hover:border-blue-500 hover:shadow-lg transition">
            <div class="flex items-center gap-3 pb-3 border-b border-slate-100">
                <span class="w-10 h-10 rounded-xl bg-sky-600 text-white font-mono font-bold text-sm flex items-center justify-center shrink-0">4</span>
                <h2 class="text-xl font-black text-slate-900">Multidisciplinary Technical Skills</h2>
            </div>
            <p class="text-sm text-slate-600 leading-relaxed">
                Operating, calibrating, and maintaining a 3D printer builds practical, hands-on experience across several interconnected technical domains:
            </p>
            <div class="space-y-2.5 text-sm text-slate-600 leading-relaxed">
                <p>
                    <strong class="text-slate-900">3D Modeling:</strong> Creating digital designs using software such as SketchUp, Fusion 360, or Blender.
                </p>
                <p>
                    <strong class="text-slate-900">Slicing Software:</strong> Configuring print parameters—such as nozzle temperatures, print speeds, layer heights, and supports—in tools like UltiMaker Cura.
                </p>
                <p>
                    <strong class="text-slate-900">Hardware &amp; Electronics:</strong> Understanding how stepper motors, thermistors, power supplies, and control boards work together, while developing strong mechanical troubleshooting skills.
                </p>
            </div>
        </div>

        <!-- 5. Career and Business Opportunities -->
        <div class="bg-white rounded-3xl shadow-sm border border-slate-200 p-7 space-y-4 hover:border-blue-500 hover:shadow-lg transition">
            <div class="flex items-center gap-3 pb-3 border-b border-slate-100">
                <span class="w-10 h-10 rounded-xl bg-amber-600 text-white font-mono font-bold text-sm flex items-center justify-center shrink-0">5</span>
                <h2 class="text-xl font-black text-slate-900">Career and Business Opportunities</h2>
            </div>
            <div class="space-y-3 text-sm text-slate-600 leading-relaxed">
                <p>
                    <strong class="text-slate-900">Career Value:</strong> Practical knowledge of additive manufacturing is an asset in engineering, product design, architecture, medical modeling, and technical instruction.
                </p>
                <p>
                    <strong class="text-slate-900">Entrepreneurship:</strong> You can generate extra income by offering on-demand 3D printing services to local clients or selling custom-made items such as keychains, scale models, tools, and replacement parts.
                </p>
            </div>
        </div>

        <!-- 6. Effective Teaching and Visual Demonstration -->
        <div class="bg-white rounded-3xl shadow-sm border border-slate-200 p-7 space-y-4 hover:border-blue-500 hover:shadow-lg transition">
            <div class="flex items-center gap-3 pb-3 border-b border-slate-100">
                <span class="w-10 h-10 rounded-xl bg-rose-600 text-white font-mono font-bold text-sm flex items-center justify-center shrink-0">6</span>
                <h2 class="text-xl font-black text-slate-900">Effective Teaching and Visual Demonstration</h2>
            </div>
            <p class="text-sm text-slate-600 leading-relaxed">
                When explaining complex mechanical, structural, or scientific concepts to students or trainees, handing them a physical 3D-printed model makes the lesson far clearer and easier to grasp than relying solely on 2D drawings or slides.
            </p>
        </div>

    </div>
</div>
