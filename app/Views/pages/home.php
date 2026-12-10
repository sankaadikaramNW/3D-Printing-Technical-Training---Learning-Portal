<?php
use App\Core\Helper;
$heroCrestActive = $showHeroCrest ?? (setting('hero_crest_enabled', '1') === '1');
?>

<!-- ==============================================================================
     SECTION 1: PUBLIC HOMEPAGE (Provider.lk-Style Full-Width Hero & Defense Flow)
     ============================================================================== -->

<!-- Hero Section with Looping 3D Extrusion Vector/Video Animation -->
<section class="relative bg-[#0A2540] text-white overflow-hidden py-16 lg:py-24 border-b border-slate-800">
    <!-- 3D Printer Background Photo -->
    <img src="<?= Helper::asset('assets/img/hero-3d-printer.jpg') ?>"
         alt="FDM 3D Printer Background"
         class="absolute inset-0 w-full h-full object-cover object-center pointer-events-none select-none">
    <!-- Navy Readability Overlay & Subtle Grid -->
    <div class="absolute inset-0 bg-gradient-to-r from-[#0A2540]/85 via-[#0A2540]/70 to-[#0A2540]/80 pointer-events-none"></div>
    <div class="absolute inset-0 dark-tech-grid-pattern opacity-25 pointer-events-none"></div>

    <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 <?= $heroCrestActive ? 'xl:pr-40 2xl:pr-8' : '' ?>">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-12 items-center">
            
            <!-- Hero Left: Historic Milestone Proclamation & Value Callouts -->
            <div class="lg:col-span-7 space-y-6 text-center lg:text-left">
                
                <!-- Historic Milestone Golden Ribbon -->
                <div class="inline-flex items-center gap-2 px-4 py-2 rounded-full bg-blue-500/20 border border-blue-400/40 text-blue-200 text-xs font-bold tracking-wide backdrop-blur-md shadow-sm">
                    <span class="w-2 h-2 rounded-full bg-blue-400 animate-pulse"></span>
                    <span>Creality Ender-3 Pro &bull; Sri Lanka Air Force</span>
                </div>

                <!-- Primary Milestone Heading -->
                <div class="space-y-3">
                    <h1 class="text-3xl sm:text-4xl lg:text-5xl font-black font-heading tracking-tight leading-tight text-white">
                        Creality <span class="text-blue-400">Ender-3 Pro</span> <br class="hidden sm:inline">
                        FDM 3D Printer Technical Training Portal
                    </h1>
                    
                    <p class="text-xs sm:text-sm font-mono font-bold text-slate-300 uppercase tracking-wider">
                        220 × 220 × 250 mm Build Volume &bull; MeanWell 24V 350W PSU &bull; 32-Bit Silent Architecture
                    </p>
                </div>

                <!-- Action CTAs: Launch Web App & Explore Tracks -->
                <div class="pt-2 flex flex-col sm:flex-row sm:flex-wrap items-center justify-center lg:justify-start gap-3">
                    <a href="#interactive-suite" 
                       class="w-full sm:w-auto px-6 py-4 rounded-xl bg-blue-600 hover:bg-blue-700 text-white font-bold text-sm tracking-wide shadow-xl shadow-blue-600/30 transition-all flex items-center justify-center gap-2 cursor-pointer">
                        <i class="fas fa-laptop-code text-base"></i>
                        <span>Launch Web App Portal</span>
                        <i class="fas fa-arrow-right text-xs"></i>
                    </a>
                    <a href="#main-purpose" 
                       class="w-full sm:w-auto px-6 py-4 rounded-xl bg-slate-800 hover:bg-slate-700 text-slate-200 font-bold text-sm border border-slate-700 hover:border-slate-500 transition-all flex items-center justify-center gap-2 cursor-pointer">
                        <i class="fas fa-cube text-blue-400"></i>
                        <span>Purpose of 3D Printing</span>
                    </a>
                    <a href="<?= Helper::url('project-team') ?>" 
                       class="w-full sm:w-auto px-6 py-4 rounded-xl bg-slate-800 hover:bg-slate-700 text-slate-200 font-bold text-sm border border-slate-700 hover:border-slate-500 transition-all flex items-center justify-center gap-2 cursor-pointer">
                        <i class="fas fa-users text-cyan-400"></i>
                        <span>Project Team</span>
                    </a>
                </div>

                <!-- Live Key Readiness Indicators -->
                <div class="pt-6 grid grid-cols-2 sm:grid-cols-4 gap-4 border-t border-slate-800/80 text-left">
                    <div>
                        <div class="text-[11px] text-slate-400 font-semibold uppercase">Build Volume</div>
                        <div class="text-lg font-black text-white font-mono">220³ <span class="text-xs text-blue-400 font-sans">220×220×250mm</span></div>
                    </div>
                    <div>
                        <div class="text-[11px] text-slate-400 font-semibold uppercase">Power Supply</div>
                        <div class="text-lg font-black text-white font-mono">350W <span class="text-xs text-emerald-400 font-sans">MeanWell 24V</span></div>
                    </div>
                    <div>
                        <div class="text-[11px] text-slate-400 font-semibold uppercase">Bed Surface</div>
                        <div class="text-lg font-black text-white font-mono">C-MAG <span class="text-xs text-blue-400 font-sans">Magnetic Plate</span></div>
                    </div>
                    <div>
                        <div class="text-[11px] text-slate-400 font-semibold uppercase">Max Hotend Temp</div>
                        <div class="text-lg font-black text-white font-mono">255°C <span class="text-xs text-amber-400 font-sans">PLA / PETG / ABS</span></div>
                    </div>
                </div>

            </div>

            <!-- Hero Right: Real-Time Vector 3D Printer Extrusion Simulation -->
            <div class="lg:col-span-5">
                <div class="relative mx-auto max-w-md lg:max-w-none">
                    
                    <div class="relative rounded-3xl bg-slate-900 border border-slate-700/90 shadow-2xl p-6 overflow-hidden">
                        
                        <!-- Machine Status HUD -->
                        <div class="flex items-center justify-between pb-4 border-b border-slate-800">
                            <div class="flex items-center gap-2">
                                <span class="w-3 h-3 rounded-full bg-emerald-500 animate-ping"></span>
                                <span class="text-xs font-bold uppercase tracking-wider text-emerald-400 font-mono">EXTRUDING ACTIVE</span>
                            </div>
                            <span class="text-xs font-mono text-slate-400">ENDER-3 PRO (MK8)</span>
                        </div>

                        <!-- 3D Extrusion Vector Box -->
                        <div class="my-5 rounded-2xl bg-slate-950 p-6 border border-slate-800 relative overflow-hidden h-64 flex flex-col justify-between">
                            
                            <!-- Telemetry Overlays -->
                            <div class="flex items-center justify-between text-[11px] font-mono text-slate-400">
                                <span>HOTEND: <strong class="text-blue-400">205°C</strong></span>
                                <span>BED: <strong class="text-amber-400">60°C</strong></span>
                                <span>FEED: <strong class="text-emerald-400">PLA 1.75mm</strong></span>
                            </div>

                            <!-- Animated Layer Simulation -->
                            <div class="relative w-full h-36 flex items-center justify-center">
                                
                                <!-- Heated Bed Plate -->
                                <div class="absolute bottom-1 w-5/6 h-2 bg-slate-700 rounded-sm border-t border-slate-500"></div>

                                <!-- Building Aerospace Bracket Model -->
                                <div class="absolute bottom-3 w-3/5 bg-blue-900/70 border border-blue-500/50 rounded p-2 h-20 flex flex-col justify-end">
                                    <div class="w-full grid grid-cols-6 gap-1 opacity-70 mb-1">
                                        <div class="border-t-2 border-cyan-400 rounded-full h-3"></div>
                                        <div class="border-t-2 border-cyan-400 rounded-full h-3"></div>
                                        <div class="border-t-2 border-cyan-400 rounded-full h-3"></div>
                                        <div class="border-t-2 border-cyan-400 rounded-full h-3"></div>
                                        <div class="border-t-2 border-cyan-400 rounded-full h-3"></div>
                                        <div class="border-t-2 border-cyan-400 rounded-full h-3"></div>
                                    </div>
                                    <div class="w-full h-1 bg-blue-400 shadow-[0_0_10px_#38bdf8] rounded-full animate-pulse"></div>
                                </div>

                                <!-- Moving Nozzle Carriage -->
                                <div class="absolute z-20 animate-nozzle" style="top: 5px; left: 40%;">
                                    <svg width="36" height="46" viewBox="0 0 42 52" fill="none">
                                        <rect x="6" y="0" width="30" height="20" rx="3" fill="#64748B" stroke="#94A3B8"/>
                                        <path d="M11 20H31L26 38H16L11 20Z" fill="#F59E0B" stroke="#D97706"/>
                                        <circle cx="21" cy="46" r="2.5" fill="#0056D2"/>
                                    </svg>
                                </div>
                            </div>

                            <!-- Live Coordinate HUD -->
                            <div class="flex items-center justify-between text-[11px] font-mono text-cyan-400 border-t border-slate-900 pt-2">
                                <span>STATUS: LAYER 142 / 310</span>
                                <span>TOL: ±0.10mm</span>
                            </div>
                        </div>

                        <!-- Quick App Links -->
                        <div class="grid grid-cols-2 gap-2 pt-2">
                            <a href="<?= Helper::url('slicing-simulator') ?>" class="py-2.5 px-3 bg-blue-600 hover:bg-blue-700 text-white font-bold text-xs rounded-xl text-center transition">
                                <i class="fas fa-calculator mr-1"></i> Slicing Calculator
                            </a>
                            <a href="<?= Helper::url('hardware-anatomy') ?>" class="py-2.5 px-3 bg-slate-800 hover:bg-slate-700 text-slate-200 font-bold text-xs rounded-xl text-center transition border border-slate-700">
                                <i class="fas fa-cogs mr-1"></i> Hardware Anatomy
                            </a>
                        </div>

                    </div>
                </div>
            </div>

        </div>
    </div>

    <?php if ($heroCrestActive): ?>
    <!-- Static Transparent SLAF Crest Logo -->
    <div class="relative mt-6 flex justify-center xl:mt-0 xl:block xl:absolute xl:right-6 2xl:right-10 xl:top-10 xl:w-32 2xl:w-40 z-10 pointer-events-none select-none">
        <img id="hero-crest-logo"
             src="<?= Helper::asset('assets/img/slaf-crest.png') ?>"
             alt="Sri Lanka Air Force Crest"
             class="w-32 sm:w-36 xl:w-full h-auto object-contain drop-shadow-[0_12px_28px_rgba(15,23,42,0.55)]">
    </div>
    <?php endif; ?>
</section>

<!-- ==============================================================================
     CREALITY ENDER-3 PRO HARDWARE OVERVIEW & SPECIFICATIONS
     ============================================================================== -->
<section class="py-16 bg-slate-50 border-b border-slate-200">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-12">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-10 items-center">
            <div class="lg:col-span-5">
                <div class="bg-white rounded-3xl border border-slate-200 p-4 shadow-lg overflow-hidden">
                    <img src="<?= Helper::asset('assets/images/ender3-pro-full.jpg') ?>"
                         alt="Creality Ender-3 Pro FDM 3D Printer"
                         class="w-full h-72 sm:h-80 object-cover rounded-2xl">
                    <div class="pt-4 px-2 pb-1 flex items-center justify-between text-xs">
                        <span class="font-bold text-slate-900">Creality Ender-3 Pro (FDM)</span>
                        <span class="px-2.5 py-0.5 rounded-full bg-blue-50 text-blue-700 font-mono font-bold">220 × 220 × 250 mm</span>
                    </div>
                </div>
            </div>

            <div class="lg:col-span-7 space-y-5">
                <div>
                    <span class="px-3 py-1 rounded-full bg-blue-50 text-blue-700 text-xs font-bold uppercase tracking-wider border border-blue-100">
                        Reference Training Hardware
                    </span>
                    <h2 class="text-3xl font-black text-slate-900 tracking-tight mt-2">
                        Creality Ender-3 Pro Technical Specifications
                    </h2>
                    <p class="text-slate-600 text-sm mt-1">
                        Open-architecture Cartesian FDM platform upgraded with a 40×40 Y-axis extrusion, UL-certified MeanWell 24V 350W power supply, and removable magnetic C-MAG build plate.
                    </p>
                </div>

                <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                    <?php foreach (array_slice($highlightSpecs ?? [], 0, 8) as $spec): ?>
                        <div class="bg-white rounded-xl border border-slate-200 px-4 py-3 flex items-center justify-between gap-3 shadow-xs">
                            <span class="text-xs text-slate-500 font-medium"><?= htmlspecialchars((string)($spec['spec_name'] ?? '')) ?></span>
                            <span class="text-xs font-bold text-slate-900 font-mono text-right">
                                <?= htmlspecialchars((string)($spec['spec_value'] ?? '')) ?> <?= htmlspecialchars((string)($spec['unit'] ?? '')) ?>
                            </span>
                        </div>
                    <?php endforeach; ?>
                </div>

                <div class="flex flex-wrap gap-3 pt-1">
                    <a href="<?= Helper::url('printer-components') ?>" class="px-5 py-2.5 rounded-xl bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold transition shadow-sm">
                        Explore All Components &rarr;
                    </a>
                    <a href="<?= Helper::url('hardware-anatomy') ?>" class="px-5 py-2.5 rounded-xl bg-white hover:bg-slate-100 text-slate-800 border border-slate-200 text-xs font-bold transition">
                        Interactive Anatomy Viewer
                    </a>
                </div>
            </div>
        </div>

        <?php if (!empty($featuredComponents)): ?>
        <div class="space-y-6 pt-4">
            <div class="flex items-center justify-between">
                <h3 class="text-xl font-black text-slate-900 tracking-tight">Ender-3 Pro Core Subsystems</h3>
                <a href="<?= Helper::url('printer-components') ?>" class="text-xs font-bold text-blue-600 hover:underline">View All Subsystems &rarr;</a>
            </div>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
                <?php foreach (array_slice($featuredComponents, 0, 4) as $comp): ?>
                    <a href="<?= Helper::url('printer-components') ?>" class="bg-white rounded-2xl border border-slate-200 overflow-hidden shadow-sm hover:border-blue-500 hover:shadow-lg transition group">
                        <div class="h-40 bg-slate-900 overflow-hidden">
                            <img src="<?= Helper::asset($comp['image_url'] ?? 'assets/images/ender3-pro-full.jpg') ?>"
                                 alt="<?= htmlspecialchars((string)($comp['name'] ?? 'Ender-3 Pro Component')) ?>"
                                 class="w-full h-full object-cover group-hover:scale-105 transition duration-300">
                        </div>
                        <div class="p-4 space-y-1">
                            <span class="text-[10px] font-bold uppercase tracking-wider text-blue-600"><?= htmlspecialchars((string)($comp['category'] ?? '')) ?></span>
                            <h4 class="text-sm font-bold text-slate-900 line-clamp-1 group-hover:text-blue-600 transition"><?= htmlspecialchars((string)($comp['name'] ?? '')) ?></h4>
                            <p class="text-xs text-slate-500 line-clamp-2"><?= htmlspecialchars((string)($comp['subtitle'] ?? '')) ?></p>
                        </div>
                    </a>
                <?php endforeach; ?>
            </div>
        </div>
        <?php endif; ?>
    </div>
</section>

<!-- ==============================================================================
     THE MAIN PURPOSE OF A 3D PRINTER
     ============================================================================== -->
<section id="main-purpose" class="py-16 bg-white border-b border-slate-200">
    <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 space-y-8">
        
        <div class="text-center max-w-3xl mx-auto space-y-3">
            <span class="px-3 py-1 rounded-full bg-blue-50 text-blue-700 text-xs font-bold uppercase tracking-wider border border-blue-100">
                Core Concept
            </span>
            <h2 class="text-3xl font-black text-slate-900 tracking-tight">
                The main purpose of a 3D printer
            </h2>
        </div>

        <div class="bg-slate-50 rounded-3xl border border-slate-200 p-8 sm:p-10 shadow-sm">
            <ul class="space-y-4 text-slate-700 text-base sm:text-lg leading-relaxed">
                <li class="flex items-start gap-4">
                    <span class="w-8 h-8 rounded-xl bg-blue-600 text-white flex items-center justify-center text-sm shrink-0 mt-0.5 shadow-sm">
                        <i class="fas fa-cube"></i>
                    </span>
                    <span>
                        The main purpose of a 3D printer Module is to create a tangible 3D physical object based on a digital 3D model by adding material layer by layer. Unlike a normal printer that prints on paper, a 3D printer manufactures real components and items using materials such as plastic, resin, or metal.
                    </span>
                </li>
            </ul>
        </div>

    </div>
</section>

<!-- ==============================================================================
     PROJECT IMPLEMENTATION PLAN (6-Step Execution Roadmap)
     ============================================================================== -->
<section class="py-16 bg-slate-50 border-b border-slate-200">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-12">
        
        <div class="text-center max-w-3xl mx-auto space-y-3">
            <span class="px-3 py-1 rounded-full bg-blue-50 text-blue-700 text-xs font-bold uppercase tracking-wider border border-blue-100">
                Execution Roadmap
            </span>
            <h2 class="text-3xl font-black text-slate-900 tracking-tight">
                Project Implementation Plan
            </h2>
            <p class="text-slate-600 text-sm">
                Step-by-step assembly, wiring, firmware configuration, calibration, and validation workflow for the Creality Ender-3 Pro training unit.
            </p>
        </div>

        <!-- 6 Implementation Steps Grid -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <?php
            $implSteps = [
                ['num' => '01', 'title' => 'Parts Inspection', 'icon' => 'fa-clipboard-check', 'color' => 'bg-blue-600', 'desc' => 'Verify all delivered hardware, electronics, and tools against the bill of materials.'],
                ['num' => '02', 'title' => 'Mechanical Assembly', 'icon' => 'fa-wrench', 'color' => 'bg-emerald-600', 'desc' => 'Assemble the aluminum frame, mount linear rods, lead screws, and belt drives; ensure smooth axis movement.'],
                ['num' => '03', 'title' => 'Wiring & Power', 'icon' => 'fa-bolt', 'color' => 'bg-amber-600', 'desc' => 'Mount the mainboard and 24V power supply; wire motors, endstops, and heaters; run short-circuit checks.'],
                ['num' => '04', 'title' => 'Firmware Upload', 'icon' => 'fa-microchip', 'color' => 'bg-indigo-600', 'desc' => 'Configure Marlin firmware parameters (steps/mm, bed size) and flash it to the controller board.'],
                ['num' => '05', 'title' => 'Calibration', 'icon' => 'fa-sliders', 'color' => 'bg-sky-600', 'desc' => 'Level the print bed, test endstops, and run PID thermal tuning on the hotend and heated bed.'],
                ['num' => '06', 'title' => 'Testing & Handover', 'icon' => 'fa-cube', 'color' => 'bg-rose-600', 'desc' => 'Print a 20mm test cube, adjust slicer settings, and finalize the technical documentation.'],
            ];
            foreach ($implSteps as $st):
            ?>
            <div class="bg-white rounded-2xl border border-slate-200 p-6 shadow-sm hover:border-blue-500 hover:shadow-md transition space-y-4">
                <div class="flex items-center justify-between pb-3 border-b border-slate-100">
                    <div class="flex items-center gap-3">
                        <span class="w-9 h-9 rounded-xl <?= $st['color'] ?> text-white font-mono font-bold text-xs flex items-center justify-center shadow-sm">
                            <?= $st['num'] ?>
                        </span>
                        <h3 class="text-base font-bold text-slate-900"><?= htmlspecialchars($st['title']) ?></h3>
                    </div>
                    <i class="fas <?= $st['icon'] ?> text-slate-400"></i>
                </div>
                <p class="text-xs sm:text-sm text-slate-600 leading-relaxed">
                    <?= htmlspecialchars($st['desc']) ?>
                </p>
            </div>
            <?php endforeach; ?>
        </div>

    </div>
</section>

<!-- ==============================================================================
     SECTION 2: THE INTERACTIVE WEB APPLICATION (Trainee & Instructor Suite)
     ============================================================================== -->
<section id="interactive-suite" class="py-16 bg-white border-b border-slate-200">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-12">
        
        <div class="text-center max-w-3xl mx-auto space-y-3">
            <span class="px-3 py-1 rounded-full bg-blue-50 text-blue-700 text-xs font-bold uppercase tracking-wider border border-blue-100">
                Interactive Learning Web Applications
            </span>
            <h2 class="text-3xl font-black text-slate-900 tracking-tight">
                Trainee & Technician Interactive Tools
            </h2>
            <p class="text-slate-600 text-sm">
                Built-in air-gapped web applications providing real-time slicing calculation, subsystem anatomy diagnostics, and video tutorial archives.
            </p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
            
            <!-- Tool 1: Slicing Calculator -->
            <a href="<?= Helper::url('slicing-simulator') ?>" class="bg-slate-50 rounded-3xl border border-slate-200 p-7 flex flex-col justify-between space-y-6 hover:bg-white hover:border-blue-600 hover:shadow-xl transition-all duration-300 group">
                <div class="space-y-4">
                    <div class="w-12 h-12 rounded-2xl bg-blue-600 text-white flex items-center justify-center text-xl shadow-md shadow-blue-600/20 group-hover:scale-110 transition">
                        <i class="fas fa-calculator"></i>
                    </div>
                    <h3 class="text-lg font-bold text-slate-900 group-hover:text-blue-600 transition">
                        Slicing Simulator & Cost App
                    </h3>
                    <p class="text-xs text-slate-600 leading-relaxed">
                        Calculate part mass, print duration, and production costs based on live density ($\rho$) and volume ($V$).
                    </p>
                </div>
                <div class="text-xs font-bold text-blue-600 flex items-center gap-1">
                    Launch Simulator <i class="fas fa-arrow-right text-[10px]"></i>
                </div>
            </a>

            <!-- Tool 2: Hardware Anatomy Viewer -->
            <a href="<?= Helper::url('hardware-anatomy') ?>" class="bg-slate-50 rounded-3xl border border-slate-200 p-7 flex flex-col justify-between space-y-6 hover:bg-white hover:border-blue-600 hover:shadow-xl transition-all duration-300 group">
                <div class="space-y-4">
                    <div class="w-12 h-12 rounded-2xl bg-indigo-600 text-white flex items-center justify-center text-xl shadow-md shadow-indigo-600/20 group-hover:scale-110 transition">
                        <i class="fas fa-cogs"></i>
                    </div>
                    <h3 class="text-lg font-bold text-slate-900 group-hover:text-blue-600 transition">
                        Hardware Anatomy Viewer
                    </h3>
                    <p class="text-xs text-slate-600 leading-relaxed">
                        Subsystem inspection of hotend, extruder, heated bed, stepper rails, and 32-bit controller maintenance.
                    </p>
                </div>
                <div class="text-xs font-bold text-blue-600 flex items-center gap-1">
                    Inspect Subsystems <i class="fas fa-arrow-right text-[10px]"></i>
                </div>
            </a>

            <!-- Tool 4: Video Training Hub -->
            <a href="<?= Helper::url('videos') ?>" class="bg-slate-50 rounded-3xl border border-slate-200 p-7 flex flex-col justify-between space-y-6 hover:bg-white hover:border-blue-600 hover:shadow-xl transition-all duration-300 group">
                <div class="space-y-4">
                    <div class="w-12 h-12 rounded-2xl bg-rose-600 text-white flex items-center justify-center text-xl shadow-md shadow-rose-600/20 group-hover:scale-110 transition">
                        <i class="fas fa-video"></i>
                    </div>
                    <h3 class="text-lg font-bold text-slate-900 group-hover:text-blue-600 transition">
                        Video Lecture Library
                    </h3>
                    <p class="text-xs text-slate-600 leading-relaxed">
                        Searchable, filterable gallery of video tutorials classified by Directorate and technical trade.
                    </p>
                </div>
                <div class="text-xs font-bold text-blue-600 flex items-center gap-1">
                    Browse Lectures <i class="fas fa-arrow-right text-[10px]"></i>
                </div>
            </a>

        </div>

    </div>
</section>

<!-- ==============================================================================
     STRUCTURED 9-MODULE TRAINING CURRICULUM OVERVIEW
     ============================================================================== -->
<section class="py-16 bg-slate-50 border-b border-slate-200">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-10">
        
        <div class="flex flex-col md:flex-row md:items-end justify-between gap-4">
            <div>
                <span class="px-3 py-1 rounded-full bg-blue-50 text-blue-700 text-xs font-bold uppercase tracking-wider border border-blue-100">
                    Project &amp; Training Curriculum
                </span>
                <h2 class="text-3xl font-black text-slate-900 tracking-tight mt-2">
                    9-Module Ender-3 Pro Training &amp; Project Syllabus
                </h2>
                <p class="text-slate-600 text-sm mt-1">From project coordination and filament research to Marlin firmware, testing, user manual, and web hosting.</p>
            </div>
            <a href="<?= Helper::url('training') ?>" class="px-5 py-2.5 bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold rounded-xl transition shadow-sm shrink-0">
                View Full Curriculum &rarr;
            </a>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <?php foreach (array_slice($trainingModules ?? [], 0, 9) as $m): 
                $firstLesson = $m['lessons'][0] ?? null;
                $lessonUrl = $firstLesson
                    ? Helper::url('training/lesson/' . ($firstLesson['slug'] ?? $firstLesson['id']))
                    : Helper::url('training#module-' . (int)$m['module_number']);
            ?>
                <div class="bg-white rounded-2xl border border-slate-200 p-6 shadow-sm hover:border-blue-500 hover:shadow-md transition flex flex-col justify-between space-y-4">
                    <div class="space-y-2">
                        <div class="flex items-center justify-between text-xs">
                            <span class="font-mono font-bold text-blue-600 bg-blue-50 px-2 py-0.5 rounded">MOD 0<?= (int)$m['module_number'] ?></span>
                            <span class="text-slate-400 text-[11px]"><?= htmlspecialchars($m['estimated_hours'] ?? '2 Hours') ?></span>
                        </div>
                        <h3 class="text-sm font-bold text-slate-900 line-clamp-2"><?= htmlspecialchars($m['title']) ?></h3>
                        <p class="text-xs text-slate-500 line-clamp-2"><?= htmlspecialchars($m['description']) ?></p>
                    </div>
                    <a href="<?= $lessonUrl ?>" class="text-xs font-bold text-blue-600 hover:underline flex items-center gap-1">
                        Explore Lessons <i class="fas fa-chevron-right text-[9px]"></i>
                    </a>
                </div>
            <?php endforeach; ?>
        </div>

    </div>
</section>

<!-- ==============================================================================
     HOW TO SLICE AND SAVE G-CODE FILE TO THE SD CARD (STEP-BY-STEP)
     ============================================================================== -->
<section id="slice-save-sdcard" class="py-16 bg-slate-100/80 border-b border-slate-200">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-10">
        <div class="text-center max-w-3xl mx-auto space-y-3">
            <span class="px-3 py-1 rounded-full bg-blue-50 text-blue-700 text-xs font-bold uppercase tracking-wider border border-blue-100">
                Repetier-Host &amp; CuraEngine Guide
            </span>
            <h2 class="text-3xl font-black text-slate-900 tracking-tight">
                How to Slice and Save to G code file to the SD Card
            </h2>
            <p class="text-slate-600 text-sm">
                Step-by-step visual guide from loading your 3D model and slicing with CuraEngine to exporting the <code>.gcode</code> file for SD card printing (click any image to zoom).
            </p>
        </div>

        <?php
        $sliceSteps = [
            ['num' => '01', 'title' => 'Open the Slicer Tab', 'desc' => 'After loading your 3D STL model in Repetier-Host, click the Slicer tab on the top-right panel.', 'img' => 'assets/images/slicing-guide/step1-open-slicer.png'],
            ['num' => '02', 'title' => 'Click "Slice with CuraEngine"', 'desc' => 'Review Quality (0.2 mm), Infill (20%), and Speed settings, then click Slice with CuraEngine.', 'img' => 'assets/images/slicing-guide/step2-slice-curaengine.png'],
            ['num' => '03', 'title' => 'Click "Save for SD Print"', 'desc' => 'Inspect the Print Preview (layers, time, filament needed) and click Save for SD Print.', 'img' => 'assets/images/slicing-guide/step3-save-sd-print.jpg'],
            ['num' => '04', 'title' => 'Confirm "Save G-Code for Direct Print"', 'desc' => 'Ensure Start & End Code is checked so homing/heating commands run properly, then click Save.', 'img' => 'assets/images/slicing-guide/step4-confirm-save.jpg'],
            ['num' => '05', 'title' => 'Name & Save as G-Code File', 'desc' => 'Enter a file name (e.g., XYZ Cube), verify Save as type is G-Code, and save directly to your folder or SD card.', 'img' => 'assets/images/slicing-guide/step5-name-gcode-file.png'],
            ['num' => '06', 'title' => 'Verify Saved G-Code File for SD Card', 'desc' => 'Confirm the generated G-Code file is saved cleanly and copy it onto the printer microSD/TF card to start printing.', 'img' => 'assets/images/slicing-guide/step6-gcode-saved.png'],
        ];
        ?>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <?php foreach ($sliceSteps as $st): ?>
            <div class="bg-white rounded-2xl border border-slate-200 overflow-hidden shadow-sm hover:border-blue-500 hover:shadow-lg transition group cursor-pointer flex flex-col justify-between"
                 onclick="window.openLightbox('<?= Helper::asset($st['img']) ?>', 'Step <?= $st['num'] ?>: <?= addslashes($st['title']) ?>', '<?= addslashes($st['desc']) ?>')">
                <div>
                    <div class="aspect-video bg-slate-900 overflow-hidden relative border-b border-slate-200" style="aspect-ratio: 16 / 9;">
                        <img src="<?= Helper::asset($st['img']) ?>"
                             alt="Step <?= $st['num'] ?>: <?= htmlspecialchars($st['title'], ENT_QUOTES, 'UTF-8') ?>"
                             class="w-full h-full object-contain bg-slate-950 group-hover:scale-105 transition duration-300">
                        <div class="absolute inset-0 bg-slate-950/40 opacity-0 group-hover:opacity-100 transition-opacity flex items-center justify-center text-white">
                            <span class="w-11 h-11 rounded-full bg-blue-600 flex items-center justify-center text-base shadow-lg">
                                <i class="fas fa-search-plus"></i>
                            </span>
                        </div>
                        <span class="absolute top-3 left-3 px-2.5 py-0.5 rounded-full bg-[#0A2540]/90 text-[#FFD700] text-[10px] font-mono font-bold border border-slate-700">
                            STEP <?= $st['num'] ?>
                        </span>
                    </div>
                    <div class="p-5 space-y-1.5">
                        <h3 class="text-sm font-bold text-slate-900 group-hover:text-blue-600 transition">
                            <?= htmlspecialchars($st['title'], ENT_QUOTES, 'UTF-8') ?>
                        </h3>
                        <p class="text-xs text-slate-600 leading-relaxed">
                            <?= htmlspecialchars($st['desc'], ENT_QUOTES, 'UTF-8') ?>
                        </p>
                    </div>
                </div>
            </div>
            <?php endforeach; ?>
        </div>
    </div>
</section>

<!-- ==============================================================================
     PROJECT & TRAINING PHOTO GALLERY
     ============================================================================== -->
<section id="home-gallery" class="py-16 bg-white border-b border-slate-200">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-10">
        <div class="flex flex-col md:flex-row md:items-end justify-between gap-4">
            <div>
                <span class="px-3 py-1 rounded-full bg-cyan-50 text-cyan-700 text-xs font-bold uppercase tracking-wider border border-cyan-100">
                    Visual Documentation
                </span>
                <h2 class="text-3xl font-black text-slate-900 tracking-tight mt-2">
                    Project &amp; Training Photo Gallery
                </h2>
                <p class="text-slate-600 text-sm mt-1">
                    Ender-3 Pro mechanical assembly, wiring, calibration prints, and workshop training highlights.
                </p>
            </div>
            <a href="<?= Helper::url('gallery') ?>" class="px-5 py-2.5 bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold rounded-xl transition shadow-sm shrink-0">
                View Full Gallery &rarr;
            </a>
        </div>

        <?php if (!empty($galleryHighlights)): ?>
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
            <?php foreach (array_slice($galleryHighlights, 0, 6) as $img): ?>
                <div class="bg-slate-50 rounded-2xl border border-slate-200 overflow-hidden shadow-sm hover:bg-white hover:border-blue-500 hover:shadow-lg transition group cursor-pointer flex flex-col justify-between"
                     onclick="window.openLightbox('<?= Helper::asset($img['image_url'] ?? 'assets/images/ender3-pro-full.jpg') ?>', '<?= addslashes((string)($img['title'] ?? '')) ?>', '<?= addslashes((string)($img['description'] ?? '')) ?>')">
                    <div>
                        <div class="aspect-[4/3] bg-slate-950 overflow-hidden relative" style="aspect-ratio: 4 / 3;">
                            <img src="<?= Helper::asset($img['image_url'] ?? 'assets/images/ender3-pro-full.jpg') ?>"
                                 alt="<?= htmlspecialchars((string)($img['title'] ?? 'Ender-3 Pro Gallery Photo'), ENT_QUOTES, 'UTF-8') ?>"
                                 class="w-full h-full object-contain group-hover:scale-105 transition duration-300">
                            <div class="absolute inset-0 bg-slate-950/50 opacity-0 group-hover:opacity-100 transition-opacity flex items-center justify-center text-white">
                                <span class="w-11 h-11 rounded-full bg-blue-600 flex items-center justify-center text-base shadow-lg">
                                    <i class="fas fa-search-plus"></i>
                                </span>
                            </div>
                            <span class="absolute top-3 left-3 px-2.5 py-0.5 rounded-full bg-slate-950/80 text-cyan-300 text-[10px] font-bold">
                                <?= htmlspecialchars((string)($img['category'] ?? 'Gallery'), ENT_QUOTES, 'UTF-8') ?>
                            </span>
                            <?php if (!empty($img['stage_tag'])): ?>
                            <span class="absolute top-3 right-3 px-2 py-0.5 rounded bg-blue-900/90 text-white text-[10px] font-mono font-bold">
                                <?= htmlspecialchars((string)$img['stage_tag'], ENT_QUOTES, 'UTF-8') ?>
                            </span>
                            <?php endif; ?>
                        </div>
                        <div class="p-5 space-y-1.5">
                            <h3 class="text-sm font-bold text-slate-900 group-hover:text-blue-600 transition line-clamp-1">
                                <?= htmlspecialchars((string)($img['title'] ?? ''), ENT_QUOTES, 'UTF-8') ?>
                            </h3>
                            <p class="text-xs text-slate-600 line-clamp-2 leading-relaxed">
                                <?= htmlspecialchars((string)($img['description'] ?? ''), ENT_QUOTES, 'UTF-8') ?>
                            </p>
                        </div>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>
        <?php else: ?>
        <div class="rounded-2xl border border-dashed border-slate-300 bg-slate-50 p-10 text-center text-sm text-slate-500">
            No gallery photos uploaded yet. Instructors can upload photos from the Admin Panel.
        </div>
        <?php endif; ?>
    </div>
</section>
