<?php
use App\Core\Helper;
use App\Core\Auth;

$uri = $currentUri ?? '/';
if (!function_exists('isActive')) {
    function isActive($path, $current) {
        if ($path === '/' && $current === '/') {
            return 'bg-blue-50 text-blue-700 font-bold';
        }
        if ($path !== '/' && strpos($current, $path) === 0) {
            return 'bg-blue-50 text-blue-700 font-bold';
        }
        return 'text-slate-700 hover:text-blue-700 hover:bg-slate-50 font-medium';
    }
}
?>

<!-- Main Sticky Header (Provider.lk-Style Unified Navigation) -->
<header class="sticky top-0 z-40 bg-white/95 backdrop-blur-md border-b border-slate-200/90 shadow-xs transition-all" x-data="{ mobileMenu: false, searchOpen: false }">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between h-20 gap-2 xl:gap-3">
            
            <!-- Brand Logo & Identity -->
            <a href="<?= Helper::url() ?>" class="flex items-center space-x-2.5 group shrink-0">
                <div class="w-10 h-10 xl:w-11 xl:h-11 rounded-xl bg-white border border-slate-200 flex items-center justify-center p-1 shadow-md shadow-slate-900/5 group-hover:scale-105 transition-transform shrink-0 overflow-hidden">
                    <img src="<?= Helper::asset('assets/img/ender-logo.png') ?>" alt="Ender 3 Pro Logo" class="w-full h-full object-contain">
                </div>
                <div class="flex flex-col max-w-[180px] 2xl:max-w-none">
                    <span class="text-[10px] font-black uppercase tracking-wider text-blue-600 leading-tight">Sri Lanka Air Force</span>
                    <span class="text-sm xl:text-[15px] 2xl:text-lg font-black text-slate-900 font-heading tracking-tight group-hover:text-blue-600 transition-colors leading-tight truncate">ENDER 3 PRO Manufacturing Portal</span>
                </div>
            </a>

            <!-- Desktop Navigation Menu -->
            <nav class="hidden xl:flex items-center space-x-0.5 text-xs font-medium">
                <a href="<?= Helper::url() ?>" class="px-2 py-1.5 rounded-xl transition-all whitespace-nowrap <?= isActive('/', $uri) ?>">
                    Home
                </a>

                <!-- Introduction Dropdown -->
                <div class="relative" x-data="{ open: false }" @mouseenter="open = true" @mouseleave="open = false">
                    <button class="flex items-center space-x-1 px-2 py-1.5 rounded-xl text-slate-700 hover:text-blue-700 hover:bg-slate-50 transition-all whitespace-nowrap <?= (strpos($uri, '/project-team') === 0 || strpos($uri, '/project-report') === 0 || strpos($uri, '/project-implementation-plan') === 0 || strpos($uri, '/competency-project-role') === 0) ? 'bg-blue-50 text-blue-700 font-bold' : '' ?>">
                        <span>Introduction</span>
                        <i class="fas fa-chevron-down text-[10px] ml-0.5 transition-transform duration-200" :class="open ? 'rotate-180' : ''"></i>
                    </button>
                    <div x-show="open" 
                         x-transition:enter="transition ease-out duration-150"
                         x-transition:enter-start="opacity-0 translate-y-2"
                         x-transition:enter-end="opacity-100 translate-y-0"
                         x-transition:leave="transition ease-in duration-100"
                         x-transition:leave-start="opacity-100 translate-y-0"
                         x-transition:leave-end="opacity-0 translate-y-2"
                         class="absolute top-full left-0 w-80 bg-white rounded-2xl shadow-xl border border-slate-200 p-2 z-50 mt-1">
                        <a href="<?= Helper::url('project-team') ?>" class="flex items-start space-x-3 p-2.5 rounded-xl hover:bg-slate-50 transition-colors">
                            <i class="fas fa-users text-emerald-600 mt-1"></i>
                            <div>
                                <div class="font-bold text-slate-900 text-xs">PROJECT TEAM</div>
                                <div class="text-[11px] text-slate-500">Ender 3 3D Printer Project Team</div>
                            </div>
                        </a>
                        <a href="<?= Helper::url('project-report') ?>" class="flex items-start space-x-3 p-2.5 rounded-xl hover:bg-slate-50 transition-colors">
                            <i class="fas fa-file-lines text-blue-600 mt-1"></i>
                            <div>
                                <div class="font-bold text-slate-900 text-xs">PROJECT REPORT</div>
                                <div class="text-[11px] text-slate-500">Complete Ender-3 Pro engineering report</div>
                            </div>
                        </a>
                        <a href="<?= Helper::url('project-implementation-plan') ?>" class="flex items-start space-x-3 p-2.5 rounded-xl hover:bg-slate-50 transition-colors">
                            <i class="fas fa-diagram-project text-indigo-600 mt-1"></i>
                            <div>
                                <div class="font-bold text-slate-900 text-xs">Project Implementation Plan</div>
                                <div class="text-[11px] text-slate-500">Project planning and implementation for practical training</div>
                            </div>
                        </a>
                        <a href="<?= Helper::url('competency-project-role') ?>" class="flex items-start space-x-3 p-2.5 rounded-xl hover:bg-slate-50 transition-colors">
                            <i class="fas fa-gears text-sky-600 mt-1"></i>
                            <div>
                                <div class="font-bold text-slate-900 text-xs">Competency Part of the project Role</div>
                                <div class="text-[11px] text-slate-500">Capability &amp; Workflow</div>
                            </div>
                        </a>
                    </div>
                </div>

                <!-- Interactive App Tools Dropdown -->
                <div class="relative" x-data="{ open: false }" @mouseenter="open = true" @mouseleave="open = false">
                    <button class="flex items-center space-x-1 px-2 py-1.5 rounded-xl text-slate-700 hover:text-blue-700 hover:bg-slate-50 transition-all whitespace-nowrap <?= (strpos($uri, '/slicing-simulator') === 0 || strpos($uri, '/hardware-anatomy') === 0 || strpos($uri, '/3d-modeling-software') === 0) ? 'bg-blue-50 text-blue-700 font-bold' : '' ?>">
                        <span class="font-bold text-blue-700">App Tools</span>
                        <i class="fas fa-chevron-down text-[10px] ml-0.5 transition-transform duration-200" :class="open ? 'rotate-180' : ''"></i>
                    </button>
                    <div x-show="open" 
                         x-transition:enter="transition ease-out duration-150"
                         x-transition:enter-start="opacity-0 translate-y-2"
                         x-transition:enter-end="opacity-100 translate-y-0"
                         x-transition:leave="transition ease-in duration-100"
                         x-transition:leave-start="opacity-100 translate-y-0"
                         x-transition:leave-end="opacity-0 translate-y-2"
                         class="absolute top-full left-0 w-72 bg-white rounded-2xl shadow-xl border border-slate-200 p-2 z-50 mt-1">
                        <a href="<?= Helper::url('slicing-simulator') ?>" class="flex items-start space-x-3 p-2.5 rounded-xl hover:bg-slate-50 transition-colors">
                            <i class="fas fa-calculator text-blue-600 mt-1"></i>
                            <div>
                                <div class="font-bold text-slate-900 text-xs">Slicing Calculator & Simulator</div>
                                <div class="text-[11px] text-slate-500">Live mass, time & cost estimation</div>
                            </div>
                        </a>
                        <a href="<?= Helper::url('hardware-anatomy') ?>" class="flex items-start space-x-3 p-2.5 rounded-xl hover:bg-slate-50 transition-colors">
                            <i class="fas fa-cogs text-indigo-600 mt-1"></i>
                            <div>
                                <div class="font-bold text-slate-900 text-xs">Hardware Subsystems Viewer</div>
                                <div class="text-[11px] text-slate-500">Component specs & airbase checklists</div>
                            </div>
                        </a>
                        <a href="<?= Helper::url('3d-modeling-software') ?>" class="flex items-start space-x-3 p-2.5 rounded-xl hover:bg-slate-50 transition-colors">
                            <i class="fas fa-cubes text-emerald-600 mt-1"></i>
                            <div>
                                <div class="font-bold text-slate-900 text-xs">3D Modeling Software</div>
                                <div class="text-[11px] text-slate-500">Blender, 3ds Max, ZBrush &amp; SketchUp</div>
                            </div>
                        </a>
                    </div>
                </div>

                <!-- Learning & Curriculum -->
                <a href="<?= Helper::url('training') ?>" class="px-2 py-1.5 rounded-xl transition-all whitespace-nowrap <?= isActive('/training', $uri) ?>">Training</a>
                <a href="<?= Helper::url('materials') ?>" class="px-2 py-1.5 rounded-xl transition-all whitespace-nowrap <?= isActive('/materials', $uri) ?>">Materials</a>
                <a href="<?= Helper::url('videos') ?>" class="px-2 py-1.5 rounded-xl transition-all whitespace-nowrap <?= isActive('/videos', $uri) ?>">Video Hub</a>
                <a href="<?= Helper::url('gallery') ?>" class="px-2 py-1.5 rounded-xl transition-all whitespace-nowrap <?= isActive('/gallery', $uri) ?>">Gallery</a>
                <a href="<?= Helper::url('troubleshooting') ?>" class="px-2 py-1.5 rounded-xl transition-all whitespace-nowrap <?= isActive('/troubleshooting', $uri) ?>">Troubleshooting</a>
                <a href="<?= Helper::url('quiz') ?>" class="px-2 py-1.5 rounded-xl transition-all whitespace-nowrap <?= isActive('/quiz', $uri) ?>">Why Learn</a>
            </nav>

            <!-- Actions & Instructor Admin Login Button -->
            <div class="hidden sm:flex items-center space-x-2 shrink-0">
                <button @click="searchOpen = true; $nextTick(() => document.getElementById('search-query-input')?.focus())" 
                        title="Search (Ctrl+K)"
                        class="flex items-center space-x-1.5 px-2.5 py-2 rounded-xl bg-slate-100 hover:bg-slate-200/80 text-slate-600 text-xs font-medium transition-all border border-slate-200/80 cursor-pointer">
                    <i class="fas fa-search text-slate-500"></i>
                    <span class="hidden 2xl:inline">Search...</span>
                    <kbd class="hidden 2xl:inline px-1.5 py-0.5 bg-white rounded border border-slate-300 text-[10px] text-slate-500 font-mono">Ctrl K</kbd>
                </button>

                <!-- Language Switcher Dropdown (English / Sinhala) -->
                <div class="notranslate relative flex items-center bg-slate-100 hover:bg-slate-200/80 border border-slate-200/90 rounded-xl px-2 py-1.5 transition-all">
                    <i class="fas fa-globe text-blue-600 text-xs mr-1.5 shrink-0"></i>
                    <select data-lang-select
                            aria-label="Select Language"
                            class="bg-transparent text-slate-800 text-xs font-bold focus:outline-none cursor-pointer">
                        <option value="en">English</option>
                        <option value="si">සිංහල</option>
                    </select>
                </div>

                <!-- Prominent Instructor Admin Login Button -->
                <a href="<?= Helper::url('admin/login') ?>" 
                   class="px-3 py-2 rounded-xl bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold tracking-wide shadow-md shadow-blue-600/20 transition-all flex items-center space-x-1.5 cursor-pointer">
                    <i class="fas fa-user-shield text-xs"></i>
                    <span class="whitespace-nowrap hidden 2xl:inline">Instructor Admin Login</span>
                    <span class="whitespace-nowrap 2xl:hidden">Admin Login</span>
                </a>
            </div>

            <!-- Mobile Hamburger Toggle -->
            <div class="xl:hidden flex items-center space-x-2">
                <div class="notranslate sm:hidden flex items-center bg-slate-100 border border-slate-200 rounded-xl px-2 py-1.5">
                    <i class="fas fa-globe text-blue-600 text-xs mr-1"></i>
                    <select data-lang-select
                            aria-label="Select Language"
                            class="bg-transparent text-slate-800 text-xs font-bold focus:outline-none cursor-pointer">
                        <option value="en">EN</option>
                        <option value="si">සිංහල</option>
                    </select>
                </div>
                <button @click="searchOpen = true" class="p-2.5 rounded-xl bg-slate-100 text-slate-700 hover:bg-slate-200">
                    <i class="fas fa-search"></i>
                </button>
                <button @click="mobileMenu = !mobileMenu" class="p-2.5 rounded-xl bg-slate-100 text-slate-800 hover:bg-slate-200">
                    <i class="fas" :class="mobileMenu ? 'fa-times' : 'fa-bars'"></i>
                </button>
            </div>
        </div>
    </div>

    <!-- Mobile Drawer Menu -->
    <div x-show="mobileMenu" 
         x-transition:enter="transition ease-out duration-200"
         x-transition:enter-start="opacity-0 -translate-y-4"
         x-transition:enter-end="opacity-100 translate-y-0"
         x-transition:leave="transition ease-in duration-150"
         x-transition:leave-start="opacity-100 translate-y-0"
         x-transition:leave-end="opacity-0 -translate-y-4"
         class="xl:hidden bg-white border-b border-slate-200 px-4 pt-2 pb-6 space-y-2 max-h-[80vh] overflow-y-auto shadow-2xl">
        <div class="text-xs font-bold text-slate-400 uppercase tracking-wider px-2 pt-2">Introduction</div>
        <a href="<?= Helper::url('project-team') ?>" class="block px-3 py-2 rounded-lg text-slate-800 font-medium hover:bg-blue-50">PROJECT TEAM</a>
        <a href="<?= Helper::url('project-report') ?>" class="block px-3 py-2 rounded-lg text-slate-800 font-medium hover:bg-blue-50">PROJECT REPORT</a>
        <a href="<?= Helper::url('project-implementation-plan') ?>" class="block px-3 py-2 rounded-lg text-slate-800 font-medium hover:bg-blue-50">Project Implementation Plan</a>
        <a href="<?= Helper::url('competency-project-role') ?>" class="block px-3 py-2 rounded-lg text-slate-800 font-medium hover:bg-blue-50">Competency Part of the project Role</a>

        <div class="text-xs font-bold text-slate-400 uppercase tracking-wider px-2 pt-3 border-t border-slate-100">Interactive App Tools</div>
        <a href="<?= Helper::url('slicing-simulator') ?>" class="block px-3 py-2 rounded-lg text-blue-700 font-bold hover:bg-blue-50">Slicing Simulator & Cost App</a>
        <a href="<?= Helper::url('hardware-anatomy') ?>" class="block px-3 py-2 rounded-lg text-blue-700 font-bold hover:bg-blue-50">Hardware Anatomy Viewer</a>
        <a href="<?= Helper::url('3d-modeling-software') ?>" class="block px-3 py-2 rounded-lg text-blue-700 font-bold hover:bg-blue-50">3D Modeling Software</a>

        <div class="text-xs font-bold text-slate-400 uppercase tracking-wider px-2 pt-3 border-t border-slate-100">Curriculum & Media</div>
        <a href="<?= Helper::url('training') ?>" class="block px-3 py-2 rounded-lg text-slate-700 hover:bg-slate-50">9-Module Training Syllabus</a>
        <a href="<?= Helper::url('videos') ?>" class="block px-3 py-2 rounded-lg text-slate-700 hover:bg-slate-50">Video Demonstration Hub</a>
        <a href="<?= Helper::url('gallery') ?>" class="block px-3 py-2 rounded-lg text-slate-700 hover:bg-slate-50">Project &amp; Training Gallery</a>
        <a href="<?= Helper::url('troubleshooting') ?>" class="block px-3 py-2 rounded-lg text-slate-700 hover:bg-slate-50">Troubleshooting Matrix</a>
        <a href="<?= Helper::url('quiz') ?>" class="block px-3 py-2 rounded-lg text-slate-700 hover:bg-slate-50">Why Learn</a>

        <div class="pt-3 border-t border-slate-100">
            <a href="<?= Helper::url('admin/login') ?>" class="block text-center py-3 bg-blue-600 text-white rounded-xl font-bold text-xs">
                <i class="fas fa-lock mr-1"></i> Instructor Admin Login
            </a>
        </div>
    </div>

    <!-- Live Global Search Modal -->
    <div x-show="searchOpen" 
         x-transition:enter="transition ease-out duration-200"
         x-transition:enter-start="opacity-0"
         x-transition:enter-end="opacity-100"
         x-transition:leave="transition ease-in duration-150"
         x-transition:leave-start="opacity-100"
         x-transition:leave-end="opacity-0"
         @keydown.escape.window="searchOpen = false"
         class="fixed inset-0 z-50 flex items-start justify-center pt-20 px-4 bg-slate-900/80 backdrop-blur-sm"
         style="display: none;">
        <div @click.away="searchOpen = false" class="bg-white rounded-2xl shadow-2xl max-w-2xl w-full border border-slate-200 overflow-hidden">
            <form action="<?= Helper::url('search') ?>" method="GET" class="relative flex items-center p-4 border-b border-slate-100">
                <i class="fas fa-search text-slate-400 text-lg ml-2"></i>
                <input type="text" 
                       name="q" 
                       id="search-query-input"
                       placeholder="Search SLAF 3D printing topics, components, issues, G-code..." 
                       class="w-full px-4 py-2 bg-transparent text-slate-900 text-base focus:outline-none placeholder-slate-400">
                <button type="submit" class="px-3 py-1.5 rounded-lg bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold cursor-pointer">Search</button>
            </form>
            <div class="p-4 bg-slate-50 text-xs text-slate-500 flex justify-between items-center">
                <span>Quick links: <a href="<?= Helper::url('slicing-simulator') ?>" class="text-blue-600 underline ml-1">Slicing Tool</a>, <a href="<?= Helper::url('materials') ?>" class="text-blue-600 underline ml-1">Ender-3 Pro Materials</a>, <a href="<?= Helper::url('hardware-anatomy') ?>" class="text-blue-600 underline ml-1">MK8 Hotend</a></span>
                <span class="text-slate-400">Press ESC to exit</span>
            </div>
        </div>
    </div>
</header>
