-- ==============================================================================
-- FDM 3D PRINTER TECHNICAL TRAINING & LEARNING PORTAL
-- Seed Data (Production-Grade Technical Content)
-- ==============================================================================

SET FOREIGN_KEY_CHECKS = 0;

-- 1. Roles & Permissions
INSERT INTO roles (id, name, slug, description) VALUES
(1, 'Super Administrator', 'super-admin', 'Full system access, user management, and portal configuration'),
(2, 'Content Administrator', 'content-admin', 'Management of articles, projects, media, and galleries'),
(3, 'Training Content Administrator', 'training-admin', 'Management of training modules, lessons, quizzes, glossary, and FAQs'),
(4, 'Technical Editor', 'editor', 'Review, draft, and edit technical documentation and learning materials');

INSERT INTO permissions (id, name, slug, module, description) VALUES
(1, 'Manage System Settings', 'manage-settings', 'settings', 'Configure portal and printer technical parameters'),
(2, 'Manage Admin Users', 'manage-users', 'users', 'Create and manage administrative accounts and roles'),
(3, 'Manage Articles', 'manage-articles', 'articles', 'Create, edit, and publish technical articles'),
(4, 'Manage Training Modules', 'manage-training', 'training', 'Create and organize training curriculum and lessons'),
(5, 'Manage Components', 'manage-components', 'components', 'Manage printer component technical database'),
(6, 'Manage Materials', 'manage-materials', 'materials', 'Manage 3D printing material specifications'),
(7, 'Manage Troubleshooting', 'manage-troubleshooting', 'troubleshooting', 'Manage diagnostic matrix and solutions'),
(8, 'Manage Media & Gallery', 'manage-media', 'media', 'Upload and organize media and gallery images'),
(9, 'Manage Videos', 'manage-videos', 'videos', 'Manage video training library'),
(10, 'Manage Projects', 'manage-projects', 'projects', 'Publish practical project showcases and case studies'),
(11, 'Manage Quizzes', 'manage-quizzes', 'quizzes', 'Create quizzes, questions, and scoring criteria'),
(12, 'Manage Glossary & FAQs', 'manage-glossary-faqs', 'glossary', 'Manage technical glossary and FAQ repository'),
(13, 'View Audit Logs', 'view-audit-logs', 'audit', 'Inspect administrative action and security logs');

-- Super Admin gets all permissions
INSERT INTO role_permissions (role_id, permission_id) VALUES
(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),
(2,3),(2,5),(2,6),(2,8),(2,9),(2,10),
(3,4),(3,7),(3,11),(3,12),
(4,3),(4,12);

-- 2. Default Administrator Account (Password: admin@123)
-- Hash generated using password_hash('admin@123', PASSWORD_BCRYPT)
INSERT INTO admins (id, role_id, username, email, password_hash, full_name, designation, is_active) VALUES
(1, 1, 'admin', 'admin@3dtraining.slaf.gov.lk', '$2y$10$gRJnxkZtXfLnxWKGJrhmXemGFSzKBF3zzVn96m3byT5ac6vRx40Na', 'Lead Technical Training Officer', 'Chief Project Engineer & Lead Instructor', 1);

-- 3. Site Settings & Printer Module Specifications
INSERT INTO site_settings (setting_key, setting_value, setting_group, field_type, label, description) VALUES
('site_name', 'Creality Ender-3 Pro FDM 3D Printer Training Portal', 'general', 'text', 'Portal Title', 'Official title of the training platform'),
('site_subtitle', 'CREALITY ENDER-3 PRO (FDM) 3D PRINTER TECHNICAL TRAINING & LEARNING MODULE', 'general', 'textarea', 'Project Full Title', 'Full engineering project research title'),
('site_tagline', 'Learn. Design. Print. Innovate.', 'general', 'text', 'Portal Tagline', 'Motivational technical tagline'),
('project_org', 'Technical Training Wing / Aeronautical Engineering Support', 'general', 'text', 'Organization / Department', 'Host institutional entity'),
('contact_email', 'training.fdm@slaf.gov.lk', 'contact', 'email', 'Official Support Email', 'Inquiries and trainee support'),
('contact_phone', '+94 11 244 1044 (Ext. 3450)', 'contact', 'text', 'Contact Phone Number', 'Technical workshop extension'),
('contact_location', 'Aeronautical Engineering & Technical Training Center, Sri Lanka Air Force Base Katunayake', 'contact', 'text', 'Workshop Location', 'Physical fabrication and testing facility'),
('hero_announcement', 'Creality Ender-3 Pro Interactive Training Module & Knowledge Portal is Now Live', 'general', 'text', 'Hero Banner Alert', 'Top announcement banner text'),
('hero_crest_enabled', '1', 'general', 'boolean', 'Hero SLAF Crest Logo Video', 'Show or hide the animated SLAF Crest logo video on the Home page'),
('enable_registration', '0', 'general', 'boolean', 'Public Trainee Registration', 'Enable or disable open public registration'),
('maintenance_mode', '0', 'general', 'boolean', 'Maintenance Mode', 'Put platform into maintenance mode');

INSERT INTO printer_specifications (id, spec_name, spec_key, spec_value, unit, category, is_highlight, sort_order) VALUES
(1, 'Printer Model & Technology', 'tech_type', 'Creality Ender-3 Pro (FDM / FFF)', '', 'Core', 1, 1),
(2, 'Build Volume (X × Y × Z)', 'build_volume', '220 × 220 × 250', 'mm', 'Mechanical', 1, 2),
(3, 'Layer Height Resolution', 'layer_height', '0.10 – 0.40 (±0.1mm)', 'mm', 'Performance', 1, 3),
(4, 'Nozzle Diameter (MK8)', 'nozzle_diameter', '0.4 (Interchangeable 0.2–0.8)', 'mm', 'Extrusion', 1, 4),
(5, 'Maximum Hotend Temperature', 'max_hotend_temp', '255', '°C', 'Thermal', 1, 5),
(6, 'Maximum Heated Bed Temperature', 'max_bed_temp', '110', '°C', 'Thermal', 1, 6),
(7, 'Filament Diameter', 'filament_diameter', '1.75', 'mm', 'Material', 1, 7),
(8, 'Supported Printing Materials', 'supported_materials', 'PLA, PLA+, PETG, ABS (Enclosed), TPU', '', 'Material', 1, 8),
(9, 'Motion System Architecture', 'motion_system', 'Cartesian XZ-Head / 40×40 Y-Bed', '', 'Mechanical', 0, 9),
(10, 'Frame Structure', 'frame_structure', '40×40 Y-Rail & 20×40 V-Slot Aluminum', '', 'Mechanical', 0, 10),
(11, 'Stepper Motor Drive', 'stepper_motors', '4× NEMA 17 (42-34 X/Y/Z, 42-40 Extruder)', '', 'Electronics', 0, 11),
(12, 'Extruder System', 'extruder_type', 'MK8 Bowden Extruder + PTFE Tube', '', 'Extrusion', 1, 12),
(13, 'Mainboard / Microcontroller', 'controller_board', 'Creality V4.2.2 32-Bit ARM (STM32F103)', '', 'Electronics', 1, 13),
(14, 'Control Firmware', 'firmware', 'Marlin 2.0.x / 2.1.x with Thermal Runaway Protection', '', 'Software', 1, 14),
(15, 'Build Plate & Leveling', 'leveling_system', 'Magnetic C-MAG Plate + 4-Point Manual Leveling', '', 'Operation', 1, 15),
(16, 'Power Supply Unit', 'power_supply', 'MeanWell LRS-350-24 (24V DC / 350W)', '', 'Electrical', 1, 16),
(17, 'Maximum Travel Speed', 'max_travel_speed', '180', 'mm/s', 'Performance', 0, 17),
(18, 'Recommended Print Speed', 'recommended_speed', '50 – 80', 'mm/s', 'Performance', 0, 18),
(19, 'Slicing Software Compatibility', 'slicer_compat', 'Creality Slicer, UltiMaker Cura, PrusaSlicer', '', 'Software', 0, 19),
(20, 'Display & File Input', 'interfaces', '12864 Monochrome LCD, MicroSD Card, Mini-USB', '', 'Connectivity', 0, 20);

-- 4. Article Categories & High-Impact Technical Articles
INSERT INTO article_categories (id, name, slug, description, sort_order) VALUES
(1, '3D Printing Fundamentals', 'fundamentals', 'Foundational principles of additive manufacturing and engineering concepts', 1),
(2, 'FDM Technology & Mechanics', 'fdm-technology', 'Deep technical dive into Fused Deposition Modeling principles and mechanics', 2),
(3, 'CAD & Slicing Engineering', 'cad-slicing', 'Computer Aided Design modeling, mesh generation, slicing parameters, and G-code', 3),
(4, 'Materials & Polymer Science', 'materials-science', 'Filament properties, thermal glass transition, tensile strength, and storage', 4),
(5, 'Operational SOPs & Safety', 'safety-sops', 'Standard operating procedures, electrical/thermal hazard control, and PPE', 5),
(6, 'Maintenance & Diagnostics', 'maintenance-diagnostics', 'Preventative maintenance schedules, calibration, PID tuning, and failure recovery', 6);

INSERT INTO articles (id, category_id, title, slug, summary, content, featured_image, reading_time_mins, difficulty_level, is_featured, is_published, views_count, created_by) VALUES
(1, 1, 'Introduction to 3D Printing & Additive Manufacturing', 'introduction-to-3d-printing', 'Discover how additive manufacturing transforms digital CAD designs into physical engineering components layer by layer, revolutionizing modern technical workflows.', 
'<h2>The Additive Manufacturing Paradigm</h2>
<p>Additive Manufacturing (AM), popularly recognized as 3D printing, represents a transformative industrial manufacturing paradigm. Unlike traditional subtractive methods (milling, turning, grinding) where material is progressively cut away from a raw billet, additive manufacturing builds parts from the ground up, adding material layer by successive layer until the complete geometry is realized.</p>

<h3>Core Principles of Additive Manufacturing</h3>
<ul>
    <li><strong>Digital-to-Physical Workflow:</strong> Begins with a 3D CAD model converted to triangular mesh format (STL/3MF), which is digitally sliced into discrete horizontal planar cross-sections.</li>
    <li><strong>Geometric Freedom:</strong> Eliminates tooling constraints, allowing complex internal channels, organic lattice structures, and topological optimization that are impossible to machine traditionally.</li>
    <li><strong>Zero Tooling Overhead:</strong> No specialized fixtures, jigs, or custom tooling dies are required before producing the first prototype, drastically reducing development lead times from months to hours.</li>
    <li><strong>Material Efficiency:</strong> Raw material is only deposited where the part geometry requires it, yielding significant scrap reduction compared to subtractive machining.</li>
</ul>

<h3>Comparison: Additive vs. Subtractive vs. Formative Manufacturing</h3>
<table class="w-full text-left border-collapse my-4">
    <thead>
        <tr class="border-b border-slate-700 bg-slate-800/60 text-slate-200">
            <th class="p-3">Characteristic</th>
            <th class="p-3">Additive (3D Printing)</th>
            <th class="p-3">Subtractive (CNC Machining)</th>
            <th class="p-3">Formative (Injection Molding)</th>
        </tr>
    </thead>
    <tbody class="divide-y divide-slate-800 text-slate-300">
        <tr>
            <td class="p-3 font-semibold">Material Usage</td>
            <td class="p-3">High efficiency (minimal waste)</td>
            <td class="p-3">High scrap rate (up to 80% waste)</td>
            <td class="p-3">High efficiency in mass production</td>
        </tr>
        <tr>
            <td class="p-3 font-semibold">Setup / Tooling Cost</td>
            <td class="p-3">Virtually Zero ($0 tooling)</td>
            <td class="p-3">Moderate (fixtures, end mills)</td>
            <td class="p-3">Very High ($5,000–$50,000+ for dies)</td>
        </tr>
        <tr>
            <td class="p-3 font-semibold">Lead Time for 1 Unit</td>
            <td class="p-3">1 to 24 Hours</td>
            <td class="p-3">1 to 7 Days</td>
            <td class="p-3">Weeks to Months</td>
        </tr>
        <tr>
            <td class="p-3 font-semibold">Geometric Complexity</td>
            <td class="p-3">Infinite (undercuts, lattices)</td>
            <td class="p-3">Restricted by tool access</td>
            <td class="p-3">Restricted by draft angles & split lines</td>
        </tr>
    </tbody>
</table>

<h3>Significance in Modern Engineering & Technical Training</h3>
<p>For technical personnel and engineering trainees, understanding additive manufacturing bridges the gap between conceptual CAD design and physical verification. It fosters an intuitive comprehension of mechanical tolerances, dimensional accuracy, structural stress paths, and rapid iterative problem solving.</p>',
'assets/images/articles/fundamentals-hero.jpg', 6, 'Beginner', 1, 1, 142, 1),

(2, 2, 'How Fused Deposition Modeling (FDM) Printers Work: The Thermal & Mechanical Cycle', 'how-fdm-printers-work', 'An engineering examination of thermoplastic extrusion, melt-zone thermodynamics, volumetric flow rate, and inter-layer bonding mechanisms in FDM systems.',
'<h2>The Physics and Mechanics of FDM Technology</h2>
<p>Fused Deposition Modeling (FDM)—also termed Fused Filament Fabrication (FFF)—operates on the principle of thermal extrusion of thermoplastic filaments through a heated orifice, depositing continuous viscous tracks onto a build surface along computer-guided toolpaths.</p>

<h3>The 8-Stage Thermal & Mechanical Cycle</h3>
<ol>
    <li><strong>Mechanical Filament Drive:</strong> A stepper motor drives a knurled hobbed gear against an idler bearing, exerting axial mechanical thrust on the 1.75mm solid filament.</li>
    <li><strong>Cold Zone Heat Sink Isolation:</strong> The filament travels through a PTFE-lined or all-metal heat sink kept cool by continuous fan airflow. This prevents "heat creep," where filament softens prematurely before reaching the melt chamber.</li>
    <li><strong>Heat Break Thermal Transition:</strong> A thin-walled throat with low thermal conductivity isolates the high-temperature heater block from the upper cold zone.</li>
    <li><strong>Melt Zone Phase Transition:</strong> Inside the brass or hardened steel heater block, the cartridge heater raises polymer temperatures above its glass transition ($T_g$) and melt temperature ($T_m$), converting the solid filament into a non-Newtonian viscous fluid.</li>
    <li><strong>Nozzle Constriction & Extrusion:</strong> The solid filament entering the top acts as a hydraulic piston, forcing molten plastic through the calibrated 0.4mm nozzle orifice.</li>
    <li><strong>Substrate & Layer Deposition:</strong> The X, Y, and Z Cartesian axes coordinate motion to place the molten bead at exact coordinates ($X, Y, Z$) on the build plate.</li>
    <li><strong>Polymer Chain Interdiffusion & Bonding:</strong> Thermal energy from the freshly deposited bead partially remelts the previous solid layer beneath it. Polymer chains diffuse across the interface, forming molecular bonds upon cooling.</li>
    <li><strong>Forced Convection Cooling:</strong> A dedicated part cooling fan rapidly directs laminar airflow at the newly deposited bead, solidifying the geometry before gravitational sag or thermal deformation occurs.</li>
</ol>

<div class="my-6 p-4 rounded-xl bg-blue-950/40 border border-blue-800/60">
    <h4 class="text-blue-400 font-semibold mb-2">Key Engineering Metric: Volumetric Flow Rate ($Q$)</h4>
    <p class="text-slate-300 text-sm">Volumetric flow rate represents how much molten plastic the hotend can melt and extrude per second:</p>
    <p class="font-mono text-cyan-400 my-2 text-center text-base">Q = Layer Height (mm) × Extrusion Width (mm) × Print Speed (mm/s)</p>
    <p class="text-slate-400 text-xs">Standard V6 hotends comfortably achieve 10–12 mm³/s. Exceeding this limit causes under-extrusion, stepper motor skipping, and severe delamination.</p>
</div>',
'assets/images/articles/fdm-mechanics.jpg', 8, 'Intermediate', 1, 1, 218, 1),

(3, 3, 'Mastering Slicing Parameters: Layer Height, Infill Geometry, and Wall Thickness', 'mastering-slicing-parameters', 'In-depth guide to slicer configuration: optimizing anisotropic tensile strength, surface finish, structural infill patterns, and print duration.',
'<h2>The Bridge Between CAD and Hardware: Slicing Software</h2>
<p>A 3D slicer converts geometric triangular polygon meshes (STL/3MF) into numerical machine instructions known as G-code. Mastering key slicing parameters is essential to producing dimensionally accurate, robust engineering parts.</p>

<h3>1. Layer Height Resolution</h3>
<p>Layer height determines vertical Z-axis resolution and surface smoothness versus total fabrication time.</p>
<ul>
    <li><strong>0.12 mm (Fine Detail):</strong> Exceptional surface finish, minimal "stair-stepping" on shallow slopes. Ideal for precision mating threads, gauges, and aesthetic visual models. Print time is ~2.5x longer.</li>
    <li><strong>0.20 mm (Standard Engineering):</strong> Optimal balance between structural layer adhesion, dimensional tolerance, and production speed. Suitable for 85% of technical fixtures.</li>
    <li><strong>0.28 mm (Draft / Rapid Prototyping):</strong> High volumetric efficiency. Ideal for rapid dimensional validation fit checks and bulky non-structural mockups.</li>
</ul>

<h3>2. Shells, Perimeters & Wall Thickness</h3>
<p>In FDM 3D printing, <strong>walls provide over 75% of overall tensile and flexural strength</strong>, far more than infill density alone. For load-bearing mechanical parts, always increase wall count (perimeters) to 4–6 shells (1.6mm–2.4mm wall thickness) before increasing infill.</p>

<h3>3. Structural Infill Patterns & Density</h3>
<ul>
    <li><strong>Gyroid:</strong> Provides isotropic strength in all 3 axes (X, Y, Z), eliminates internal directional shear planes, and facilitates fluid drainage for technical enclosures. Highly recommended.</li>
    <li><strong>Honeycomb:</strong> Excellent compressive strength perpendicular to the build plane.</li>
    <li><strong>Grid / Rectilinear:</strong> Fastest print times, suitable for simple spacers and non-critical cosmetic parts.</li>
</ul>',
'assets/images/articles/slicing-guide.jpg', 7, 'Intermediate', 0, 1, 95, 1),

(4, 4, 'Comprehensive Filament Guide: PLA, PETG, ABS, and TPU Engineering Properties', 'comprehensive-filament-guide', 'Compare mechanical properties, glass transition temperatures, chemical resistance, shrinkage rates, and print guidelines for the 4 core FDM thermoplastics.',
'<h2>Polymer Selection for Additive Engineering</h2>
<p>Selecting the appropriate thermoplastic filament is a decisive engineering step based on environmental temperature, mechanical load, impact exposure, UV radiation, and chemical contact.</p>

<h3>Detailed Material Comparison</h3>
<table class="w-full text-left border-collapse my-4">
    <thead>
        <tr class="border-b border-slate-700 bg-slate-800/60 text-slate-200">
            <th class="p-3">Property</th>
            <th class="p-3">PLA (Polylactic Acid)</th>
            <th class="p-3">PETG (Polyethylene Glycol)</th>
            <th class="p-3">ABS (Acrylonitrile Butadiene)</th>
            <th class="p-3">TPU (Thermoplastic Polyurethane)</th>
        </tr>
    </thead>
    <tbody class="divide-y divide-slate-800 text-slate-300">
        <tr>
            <td class="p-3 font-semibold">Nozzle Temperature</td>
            <td class="p-3">190 – 215 °C</td>
            <td class="p-3">230 – 250 °C</td>
            <td class="p-3">235 – 255 °C</td>
            <td class="p-3">210 – 230 °C</td>
        </tr>
        <tr>
            <td class="p-3 font-semibold">Bed Temperature</td>
            <td class="p-3">50 – 60 °C (or unheated)</td>
            <td class="p-3">70 – 85 °C</td>
            <td class="p-3">90 – 105 °C</td>
            <td class="p-3">40 – 60 °C</td>
        </tr>
        <tr>
            <td class="p-3 font-semibold">Glass Transition ($T_g$)</td>
            <td class="p-3">~55 – 60 °C (Low)</td>
            <td class="p-3">~75 – 80 °C (Medium)</td>
            <td class="p-3">~105 °C (High)</td>
            <td class="p-3">-20 to 50 °C (Flexible)</td>
        </tr>
        <tr>
            <td class="p-3 font-semibold">Tensile Strength</td>
            <td class="p-3">High (~50-60 MPa)</td>
            <td class="p-3">Moderate-High (~45 MPa)</td>
            <td class="p-3">Moderate (~40 MPa)</td>
            <td class="p-3">High Elongation (>450%)</td>
        </tr>
        <tr>
            <td class="p-3 font-semibold">Impact Resistance</td>
            <td class="p-3">Brittle (Low)</td>
            <td class="p-3">High Ductility</td>
            <td class="p-3">Very High Impact</td>
            <td class="p-3">Extremely High Shock Absorber</td>
        </tr>
        <tr>
            <td class="p-3 font-semibold">Enclosure Requirement</td>
            <td class="p-3">Not Needed (Open frame)</td>
            <td class="p-3">Recommended, not mandatory</td>
            <td class="p-3">Mandatory (Prevents warp)</td>
            <td class="p-3">Not Needed</td>
        </tr>
    </tbody>
</table>',
'assets/images/articles/materials-hero.jpg', 9, 'Intermediate', 1, 1, 184, 1),

(5, 5, '3D Printing Laboratory Safety Protocols & Risk Mitigation', 'laboratory-safety-protocols', 'Standard institutional safety procedures: mitigating hot-end burn hazards, electrical runaway risks, mechanical pinch points, and ultrafine particle (UFP) emissions.',
'<h2>Institutional Health and Safety Guidelines</h2>
<p>While desktop FDM 3D printers are safe when operated under standard protocols, their combined high temperatures (up to 260°C), active 24V/15A electrical circuits, moving axes, and molten polymer emissions demand disciplined adherence to safety standards.</p>

<h3>1. Thermal Hazard Management</h3>
<ul>
    <li><strong>Hotend Surface Temperature (200°C–260°C):</strong> Can cause severe third-degree contact burns within milliseconds. Never touch the nozzle, heater block, or heat break during or immediately following operation.</li>
    <li><strong>Heated Bed Surface (60°C–100°C):</strong> Allow the build platform to cool below 35°C before attempting part removal. This also prevents part deformation during release.</li>
    <li><strong>Thermal Runaway Protection (TRP):</strong> Always verify that firmware firmware-level Thermal Runaway Protection is active in Marlin/Klipper. TRP shuts down power to heater cartridges if thermistor feedback decouples from expected temperature rises.</li>
</ul>

<h3>2. Electrical and Fire Prevention</h3>
<ul>
    <li>Ensure all high-current connections (heated bed, hotend MOSFETs) use ferrules instead of tinned bare copper wires in terminal blocks to prevent creeping resistance and thermal meltdowns.</li>
    <li>Ensure a dedicated Class C/ABC fire extinguisher is accessible in the workshop facility.</li>
    <li>Never leave prototype or high-temperature ABS prints unattended during initial layer deposition without active smoke detection and power interlocks.</li>
</ul>

<h3>3. Airborne Emissions & Ventilation</h3>
<p>Melting thermoplastics emit volatile organic compounds (VOCs) and ultrafine particles (UFPs). When printing Styrenics (ABS, ASA), active fume extraction or HEPA/activated-carbon filtration must be engaged.</p>',
'assets/images/articles/safety-protocols.jpg', 5, 'Beginner', 0, 1, 87, 1),

(6, 1, 'Why 3D Printing is Critical in Modern Technical & Engineering Training', 'importance-in-technical-training', 'Explore how hands-on additive manufacturing bridges the gap between mechanical engineering, electronics, computer science, and practical prototyping.',
'<h2>Connecting Theoretical Engineering to Practical Reality</h2>
<p>Traditional technical training often isolates subjects: mechanical mechanisms in one classroom, electrical circuits in a lab, and CAD software in a computer room. Developing and operating a modular FDM 3D printer creates a uniquely comprehensive multidisciplinary capstone platform.</p>

<h3>1. Mechanical Engineering Competencies</h3>
<ul>
    <li><strong>Kinematics & Motion Systems:</strong> Trainees study Cartesian coordinate kinematics, lead-screw pitch transmission ($T8 \times 8$), timing belt tensioning, and linear rail preload mechanics.</li>
    <li><strong>Tolerancing and Metrology:</strong> Learners use vernier calipers and micrometer gauges to measure dimensional accuracy ($X, Y, Z$) and calculate shrinkage factors.</li>
</ul>

<h3>2. Electrical & Electronics Mastery</h3>
<ul>
    <li><strong>Stepper Motor Drivers & PWM Control:</strong> Understanding microstepping resolution ($1/16$, $1/32$), VREF voltage tuning on TMC drivers, Pulse-Width Modulation for PID temperature regulation, and NTC 100K thermistor resistance curves.</li>
    <li><strong>Power Distribution & Safety:</strong> Sizing switching power supplies, wire gauges ($AWG 14$ for beds, $AWG 20$ for heaters), and implementing endstop optical/mechanical interrupt logic.</li>
</ul>

<h3>3. Software & Embedded Automation</h3>
<ul>
    <li><strong>G-Code Compilation:</strong> Understanding machine coordinate frames ($G90/G91$), tool motion commands ($G0/G1$), homing routines ($G28$), and firmware parameter tuning via EEPROM ($M500$).</li>
</ul>',
'assets/images/articles/technical-training.jpg', 6, 'Beginner', 1, 1, 310, 1);

-- 5. Structured Training Curriculum Modules & Lessons
INSERT INTO training_modules (id, module_number, title, slug, description, estimated_hours, difficulty_level, icon, sort_order) VALUES
(1, 1, 'Module 01: Project Coordination, Requirement Analysis & Frame Planning', 'module-01-project-coordination-planning', 'Overall project coordination, requirement analysis, structural frame planning, and final report compilation.', '2.5 Hours', 'Beginner', 'fa-clipboard-list', 1),
(2, 2, 'Module 02: Researching About Types of Filaments', 'module-02-types-of-filaments', 'Researching about Types of Filaments including PLA, PLA+, PETG, ABS, and TPU, thermal properties, storage, and material selection.', '2.5 Hours', 'Beginner', 'fa-flask', 2),
(3, 3, 'Module 03: Mechanical Frame Assembly & Axis Alignment', 'module-03-mechanical-frame-assembly', 'Mechanical frame assembly, linear motion setup, V-slot roller tuning, and X/Y/Z axis alignment.', '3.5 Hours', 'Beginner', 'fa-cogs', 3),
(4, 4, 'Module 04: Firmware Configuration & Steps/mm Calculation', 'module-04-firmware-marlin-steps', 'Firmware configuration (Marlin setup), controller board flashing, and motor steps/mm calculation.', '3.5 Hours', 'Intermediate', 'fa-microchip', 4),
(5, 5, 'Module 05: Electronics Integration & 24V Power Supply Wiring', 'module-05-electronics-wiring-testing', 'Electronics integration, 24V power supply wiring, component soldering, and electrical continuity testing.', '3.0 Hours', 'Intermediate', 'fa-bolt', 5),
(6, 6, 'Module 06: Project Documentation & Safety Compliance Checks', 'module-06-documentation-safety-compliance', 'Project documentation management, technical data recording, and workshop safety compliance checks.', '2.0 Hours', 'Beginner', 'fa-shield-alt', 6),
(7, 7, 'Module 07: Test Printing Monitoring & Quality Inspection Reporting', 'module-07-test-printing-quality-inspection', 'Test printing monitoring, first-layer inspection, dimensional accuracy checks, and quality inspection reporting.', '3.0 Hours', 'Intermediate', 'fa-check-double', 7),
(8, 8, 'Module 08: Creating the User Manual', 'module-08-creating-user-manual', 'Creating the User Manual covering Ender-3 Pro setup, 4-corner bed leveling, slicing profiles, and maintenance SOPs.', '2.5 Hours', 'Intermediate', 'fa-book', 8),
(9, 9, 'Module 09: Developing and Hosting the Project Related Web Site', 'module-09-developing-hosting-website', 'Developing and Hosting the Project Related Web site with interactive calculators, hardware anatomy guides, and training CMS.', '4.0 Hours', 'Advanced', 'fa-globe', 9);

INSERT INTO training_lessons (id, module_id, lesson_number, title, slug, summary, content, duration_mins, sort_order) VALUES
(1, 1, 1, 'Requirement Analysis & Structural Frame Planning', 'requirement-analysis-frame-planning', 'Defining Ender-3 Pro project requirements, BOM planning, and final report structure.', 
'<div class="space-y-8 not-prose">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 p-5 rounded-2xl bg-[#0A2540] text-white border border-slate-800">
        <div>
            <div class="text-xs font-mono text-amber-400 uppercase tracking-wider">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            <div class="text-lg font-black tracking-tight mt-0.5">ENDER 3 3D PRINTER PROJECT — Complete Reference Slides (04/13 – 12/13)</div>
        </div>
    </div>

    <!-- Slide 1 (04 / 13) -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <div>
                <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">ENDER 3 3D PRINTER PROJECT</h2>
                <div class="text-[11px] text-amber-400 font-semibold">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            </div>
            <span class="text-xs font-mono text-slate-300">04 / 13</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6 space-y-4">
                <h3 class="text-xl font-black text-[#0A2540] leading-snug">Project planning and implementation for practical training.</h3>
                <div>
                    <h4 class="font-bold text-[#0A2540] text-sm mb-2">Equipment Specifications</h4>
                    <ul class="list-disc pl-5 space-y-1.5 text-sm text-slate-700">
                        <li><strong>Platform:</strong> Ender-3 Pro base.</li>
                        <li><strong>Print Material:</strong> eSUN precision filament.</li>
                        <li><strong>Control Interface:</strong> Integrated LCD command unit.</li>
                    </ul>
                </div>
                <div>
                    <h4 class="font-bold text-[#0A2540] text-sm mb-2">Training Application</h4>
                    <ul class="list-disc pl-5 space-y-1.5 text-sm text-slate-700">
                        <li>Component fabrication and rapid prototyping.</li>
                        <li>Practical understanding of axis drive motors.</li>
                        <li>Hands-on maintenance of print bed surfaces.</li>
                    </ul>
                </div>
            </div>
            <div class="lg:col-span-6 space-y-2">
                <div class="text-xs font-black text-slate-800 uppercase tracking-wider">PROJECT OVERVIEW</div>
                <img src="assets/images/lessons/module-01/page1_img2_1107x944.jpg" alt="Ender 3 3D Printer Project Overview Diagram" class="w-full rounded-2xl border border-slate-200 shadow-sm bg-white">
            </div>
        </div>
    </div>

    <!-- Slide 2 (05 / 13) -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <div>
                <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">PROJECT COORDINATION</h2>
                <div class="text-[11px] text-amber-400 font-semibold">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            </div>
            <span class="text-xs font-mono text-slate-300">05 / 13</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7 bg-white rounded-2xl border border-slate-200 p-6 space-y-4">
                <h3 class="text-xs font-black uppercase tracking-wider text-blue-900">PLANNING &amp; PREPARATION</h3>
                <ul class="list-disc pl-5 space-y-3 text-sm text-slate-700">
                    <li>Arrange delivery of the printer and required spare parts.</li>
                    <li>Schedule assembly activities and allocate time for test prints.</li>
                    <li>Organize training sessions and prepare materials, tools, and SD cards.</li>
                </ul>
            </div>
            <div class="lg:col-span-5">
                <img src="assets/images/lessons/module-01/page2_img9_680x1119.jpg" alt="Project Coordination Ender-3 Pro" class="w-full max-h-96 object-cover rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 3 (06 / 13) -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <div>
                <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">REQUIREMENTS AT A GLANCE</h2>
                <div class="text-[11px] text-amber-400 font-semibold">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            </div>
            <span class="text-xs font-mono text-slate-300">06 / 13</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6 space-y-4">
                <h3 class="text-xs font-black uppercase tracking-wider text-blue-900">CAPABILITY &amp; WORKFLOW</h3>
                <ul class="list-disc pl-5 space-y-2.5 text-sm text-slate-700">
                    <li>The Ender 3 build volume is 220 × 220 × 250 mm, with a suitable computer and reliable 24V power supply.</li>
                    <li>Using software - 3Ds Max, Blending, 3DMax Maya</li>
                    <li>Create models in 3ds Max and save them as STL or OBJ files.</li>
                    <li>Slice models for Repetier Host or Ultimaker Cura G-code printing.</li>
                    <li>Materials - 1.75 mm PLA filament for printing.</li>
                </ul>
                <div class="pt-2">
                    <img src="assets/images/lessons/module-01/page3_img9_300x296.jpg" alt="1.75 mm PLA Filament Spool" class="w-28 h-28 object-cover rounded-2xl border border-slate-200 shadow-sm">
                </div>
            </div>
            <div class="lg:col-span-6 space-y-4">
                <img src="assets/images/lessons/module-01/page3_img11_1067x528.jpg" alt="3ds Max Calibration Cube Modeling" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                <img src="assets/images/lessons/module-01/page3_img13_1067x551.jpg" alt="Ultimaker Cura Slicing Preview" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 4 (07 / 13) -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <div>
                <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">PLA STARTING SETTINGS</h2>
                <div class="text-[11px] text-amber-400 font-semibold">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            </div>
            <span class="text-xs font-mono text-slate-300">07 / 13</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6 space-y-4">
                <h3 class="text-xs font-black uppercase tracking-wider text-blue-900">INITIAL PRINT PARAMETERS</h3>
                <ul class="list-disc pl-5 space-y-3 text-sm text-slate-700">
                    <li>200°C - 210°C Recommended hotend temperature.</li>
                    <li>50°C - 60°C - Recommended heated bed temperature.</li>
                    <li>Check filament-maker guidance; exact settings may vary.</li>
                </ul>
            </div>
            <div class="lg:col-span-6 space-y-4">
                <img src="assets/images/lessons/module-01/page4_img6_1179x527.jpg" alt="PLA Printing on Ender-3 Pro" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                <img src="assets/images/lessons/module-01/page4_img7_1179x527.jpg" alt="1.75mm PLA Filament Spool" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 5 (08 / 13) -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <div>
                <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">FRAME ALIGNMENT</h2>
                <div class="text-[11px] text-amber-400 font-semibold">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            </div>
            <span class="text-xs font-mono text-slate-300">08 / 13</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6 space-y-4">
                <h3 class="text-xs font-black uppercase tracking-wider text-blue-900">SQUARE &amp; STABLE ASSEMBLY</h3>
                <ul class="list-disc pl-5 space-y-3 text-sm text-slate-700">
                    <li>Align the base and Z-axis pillars at accurate 90° degree angles.</li>
                    <li>Check for distortion that could skew printed objects.</li>
                    <li>Verify the frame before moving on to calibration.</li>
                </ul>
            </div>
            <div class="lg:col-span-6 space-y-4">
                <img src="assets/images/lessons/module-01/page5_img6_1179x527.jpg" alt="Checking 90 Degree Frame Alignment" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                <img src="assets/images/lessons/module-01/page5_img7_1179x527.jpg" alt="Ender-3 Pro X-Axis Gantry Alignment" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 6 (09 / 13) -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <div>
                <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">TUNE THE MOTION SYSTEM</h2>
                <div class="text-[11px] text-amber-400 font-semibold">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            </div>
            <span class="text-xs font-mono text-slate-300">09 / 13</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6 space-y-4">
                <h3 class="text-xs font-black uppercase tracking-wider text-blue-900">SMOOTH, ACCURATE MOVEMENT</h3>
                <ul class="list-disc pl-5 space-y-3 text-sm text-slate-700">
                    <li>Adjust the X, Y, and Z V-slot wheels with eccentric nuts.</li>
                    <li>Tighten wheels to the correct level, avoiding excessive tightness or looseness.</li>
                    <li>Set proper timing-belt tension for smooth, accurate movement.</li>
                </ul>
            </div>
            <div class="lg:col-span-6 space-y-4">
                <img src="assets/images/lessons/module-01/page6_img6_1179x527.jpg" alt="Adjusting V-Slot Eccentric Nuts" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                <img src="assets/images/lessons/module-01/page6_img7_1179x527.jpg" alt="Checking Motion Frame Alignment" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 7 (10 / 13) -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <div>
                <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">LEAD SCREW &amp; FILAMENT PATH</h2>
                <div class="text-[11px] text-amber-400 font-semibold">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            </div>
            <span class="text-xs font-mono text-slate-300">10 / 13</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6 space-y-4">
                <h3 class="text-xs font-black uppercase tracking-wider text-blue-900">FEED PATH &amp; Z-AXIS</h3>
                <ul class="list-disc pl-5 space-y-3 text-sm text-slate-700">
                    <li>Install the Z-axis lead screw parallel to the frame.</li>
                    <li>Secure the Bowden tube at the hotend and extruder.</li>
                    <li>Check connections to help prevent filament-feeding problems.</li>
                </ul>
            </div>
            <div class="lg:col-span-6 space-y-4">
                <img src="assets/images/lessons/module-01/page7_img6_1179x527.jpg" alt="Bowden Tube Coupler at Extruder" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                <img src="assets/images/lessons/module-01/page7_img7_1179x527.jpg" alt="Bowden Tube Coupler at Hotend" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 8 (11 / 13) -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <div>
                <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">COMPILE THE FINAL REPORT</h2>
                <div class="text-[11px] text-amber-400 font-semibold">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            </div>
            <span class="text-xs font-mono text-slate-300">11 / 13</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6 space-y-4">
                <h3 class="text-xs font-black uppercase tracking-wider text-blue-900">DOCUMENTATION &amp; QUALITY</h3>
                <ul class="list-disc pl-5 space-y-3 text-sm text-slate-700">
                    <li><strong>ASSEMBLY</strong> — Record the setup steps and bed-leveling procedure.</li>
                    <li><strong>TESTING</strong> — Document calibration and first test-print results, such as an XYZ Calibration Cube or 3DBenchy.</li>
                    <li><strong>TROUBLESHOOTING</strong> — Include solutions for clogs, adhesion, leveling, feeding, and print-quality issues.</li>
                </ul>
            </div>
            <div class="lg:col-span-6 grid grid-cols-2 gap-4 items-stretch">
                <img src="assets/images/lessons/module-01/page8_img6_567x1087.jpg" alt="Assembly Setup Inspection" class="w-full h-full object-cover rounded-2xl border border-slate-200 shadow-sm">
                <div class="space-y-4">
                    <img src="assets/images/lessons/module-01/page8_img8_579x527.jpg" alt="3DBenchy Test Print" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                    <img src="assets/images/lessons/module-01/page8_img9_579x527.jpg" alt="Print Quality Troubleshooting Example" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                </div>
            </div>
        </div>
    </div>

    <!-- Slide 9 (12 / 13) -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <div>
                <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">READY FOR PRACTICAL 3D PRINTING</h2>
                <div class="text-[11px] text-amber-400 font-semibold">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            </div>
            <span class="text-xs font-mono text-slate-300">12 / 13</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 space-y-3">
                <p class="text-base font-bold text-[#0A2540]">Regular cleaning, inspections, and maintenance help support reliable operation.</p>
                <img src="assets/images/lessons/module-01/page9_img2_1227x915.jpg" alt="SLAF Technician Cleaning and Inspecting Ender-3 Pro" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
            <div class="lg:col-span-6 space-y-3">
                <div class="text-xs font-black uppercase tracking-wider text-blue-900">MAINTAIN &bull; CALIBRATE &bull; CREATE</div>
                <img src="assets/images/lessons/module-01/page9_img9_1179x521.jpg" alt="Ender-3 Pro Ready on Workbench" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>
</div>', 20, 1),

(2, 2, 1, 'Types of 3D Printing Filaments & Material Selection', 'types-of-filaments-research', 'Comparing PLA, PLA+, PETG, TPU, ABS/ASA, abrasive composites, and high-temp filaments on the Creality Ender-3 Pro.', 
'<div class="space-y-8 not-prose text-slate-700">
    <div class="p-6 rounded-2xl bg-slate-50 border border-slate-200 leading-relaxed text-sm sm:text-base">
        The <strong>Creality Ender 3 Pro</strong> uses <strong>1.75 mm</strong> filament and ships with a Bowden extruder, a PTFE-lined MK8 hotend, a brass 0.4 mm nozzle, and a heated bed with a removable magnetic build surface. Because of these stock components, compatible filaments fall into three categories: <strong>ready out of the box</strong>, <strong>printable with minor precautions</strong>, and <strong>upgrade-dependent</strong>.
    </div>

    <!-- Quick Reference Comparison Table -->
    <div class="space-y-4">
        <h2 class="text-xl font-black text-slate-900">Quick Reference Comparison</h2>
        <div class="overflow-x-auto rounded-2xl border border-slate-200 shadow-sm">
            <table class="w-full text-left border-collapse text-xs sm:text-sm">
                <thead>
                    <tr class="bg-[#0A2540] text-white uppercase tracking-wider text-xs">
                        <th class="py-3.5 px-4 font-bold">Filament</th>
                        <th class="py-3.5 px-4 font-bold">Stock Ender 3 Pro Ready?</th>
                        <th class="py-3.5 px-4 font-bold">Nozzle Temp</th>
                        <th class="py-3.5 px-4 font-bold">Bed Temp</th>
                        <th class="py-3.5 px-4 font-bold">Part Cooling Fan</th>
                        <th class="py-3.5 px-4 font-bold">Key Notes</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-200 bg-white">
                    <tr class="hover:bg-slate-50">
                        <td class="py-3 px-4 font-bold text-slate-900">PLA / PLA+</td>
                        <td class="py-3 px-4"><span class="px-2 py-0.5 rounded-full bg-emerald-50 text-emerald-700 font-bold text-xs">Yes (Ideal)</span></td>
                        <td class="py-3 px-4 font-mono">190–220°C</td>
                        <td class="py-3 px-4 font-mono">50–60°C</td>
                        <td class="py-3 px-4">100% (after layer 2)</td>
                        <td class="py-3 px-4">Easiest to print; low warping.</td>
                    </tr>
                    <tr class="hover:bg-slate-50">
                        <td class="py-3 px-4 font-bold text-slate-900">Silk / Matte PLA</td>
                        <td class="py-3 px-4"><span class="px-2 py-0.5 rounded-full bg-emerald-50 text-emerald-700 font-bold text-xs">Yes</span></td>
                        <td class="py-3 px-4 font-mono">200–220°C</td>
                        <td class="py-3 px-4 font-mono">50–60°C</td>
                        <td class="py-3 px-4">100%</td>
                        <td class="py-3 px-4">Print slightly slower (40–50 mm/s) for best surface finish.</td>
                    </tr>
                    <tr class="hover:bg-slate-50">
                        <td class="py-3 px-4 font-bold text-slate-900">PETG</td>
                        <td class="py-3 px-4"><span class="px-2 py-0.5 rounded-full bg-emerald-50 text-emerald-700 font-bold text-xs">Yes</span></td>
                        <td class="py-3 px-4 font-mono">225–245°C</td>
                        <td class="py-3 px-4 font-mono">70–85°C</td>
                        <td class="py-3 px-4">30–50%</td>
                        <td class="py-3 px-4">Strong and heat-resistant; prone to stringing; use glue stick on glass beds.</td>
                    </tr>
                    <tr class="hover:bg-slate-50">
                        <td class="py-3 px-4 font-bold text-slate-900">TPU (95A)</td>
                        <td class="py-3 px-4"><span class="px-2 py-0.5 rounded-full bg-blue-50 text-blue-700 font-bold text-xs">Yes (With tuning)</span></td>
                        <td class="py-3 px-4 font-mono">210–230°C</td>
                        <td class="py-3 px-4 font-mono">40–60°C</td>
                        <td class="py-3 px-4">50–100%</td>
                        <td class="py-3 px-4">Print slowly (15–25 mm/s); reduce or disable retraction.</td>
                    </tr>
                    <tr class="hover:bg-slate-50">
                        <td class="py-3 px-4 font-bold text-slate-900">ABS / ASA</td>
                        <td class="py-3 px-4"><span class="px-2 py-0.5 rounded-full bg-amber-50 text-amber-700 font-bold text-xs">Partial (Needs setup)</span></td>
                        <td class="py-3 px-4 font-mono">235–250°C</td>
                        <td class="py-3 px-4 font-mono">90–110°C</td>
                        <td class="py-3 px-4">0%</td>
                        <td class="py-3 px-4">Requires an enclosure and a non-magnetic bed (glass or PEI).</td>
                    </tr>
                    <tr class="hover:bg-slate-50">
                        <td class="py-3 px-4 font-bold text-slate-900">Wood / Glow / CF-PLA</td>
                        <td class="py-3 px-4"><span class="px-2 py-0.5 rounded-full bg-amber-50 text-amber-700 font-bold text-xs">Nozzle swap needed</span></td>
                        <td class="py-3 px-4 font-mono">195–220°C</td>
                        <td class="py-3 px-4 font-mono">50–60°C</td>
                        <td class="py-3 px-4">100%</td>
                        <td class="py-3 px-4">Abrasive; requires a hardened steel nozzle (0.4 mm or 0.6 mm).</td>
                    </tr>
                    <tr class="hover:bg-slate-50">
                        <td class="py-3 px-4 font-bold text-slate-900">Nylon / Polycarbonate</td>
                        <td class="py-3 px-4"><span class="px-2 py-0.5 rounded-full bg-rose-50 text-rose-700 font-bold text-xs">No (Upgrades needed)</span></td>
                        <td class="py-3 px-4 font-mono">260–300°C</td>
                        <td class="py-3 px-4 font-mono">80–110°C</td>
                        <td class="py-3 px-4">0%</td>
                        <td class="py-3 px-4">Requires an all-metal hotend, enclosure, and filament dryer.</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <!-- 1. Out-of-the-Box Compatible -->
    <div class="rounded-3xl border border-emerald-200 bg-emerald-50/40 p-6 sm:p-8 space-y-6">
        <h2 class="text-xl font-black text-slate-900 flex items-center gap-3">
            <span class="px-2.5 py-1 rounded-lg bg-emerald-600 text-white font-mono text-xs">1</span>
            <span>Out-of-the-Box Compatible (Stock Hardware)</span>
        </h2>

        <div class="space-y-4">
            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-2">
                <h3 class="text-base font-bold text-slate-900">PLA &amp; PLA+ (Polylactic Acid)</h3>
                <p class="text-sm"><strong>Best for:</strong> Prototypes, visual models, brackets, and everyday prints.</p>
                <p class="text-sm leading-relaxed"><strong>Behavior:</strong> Prints cleanly at 50–60 mm/s with minimal warping and a standard ~5 mm Bowden retraction distance. PLA+ (or Tough PLA) offers noticeably better impact resistance and layer adhesion than standard PLA while printing at roughly 5–10°C higher.</p>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-2">
                <h3 class="text-base font-bold text-slate-900">PETG (Polyethylene Terephthalate Glycol)</h3>
                <p class="text-sm"><strong>Best for:</strong> Functional mechanical parts, outdoor items, and water-resistant containers.</p>
                <p class="text-sm leading-relaxed"><strong>Behavior:</strong> Bridges the gap between PLA''s ease of printing and ABS''s durability. Keep part cooling low (30–50%) to maintain strong layer bonding.</p>
                <div class="p-3 rounded-xl bg-blue-50 border border-blue-200 text-xs sm:text-sm text-blue-950">
                    <strong>Ender 3 Pro Tip:</strong> Do not squish the first layer as tightly as PLA, or PETG will glob onto the nozzle. If using a glass bed, always apply a release layer (such as a glue stick) so the PETG does not fuse to and chip the glass.
                </div>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-2">
                <h3 class="text-base font-bold text-slate-900">TPU (Shore 95A Hardness)</h3>
                <p class="text-sm"><strong>Best for:</strong> Gaskets, vibration dampers, phone cases, and flexible hinges.</p>
                <p class="text-sm leading-relaxed"><strong>Behavior:</strong> Because the Ender 3 Pro uses a long Bowden tube, soft flexibles can buckle inside the feed path. Stiffer 95A TPU prints reliably if you drop print speeds to 15–25 mm/s and lower or turn off retraction.</p>
            </div>
        </div>
    </div>

    <!-- 2. Printable with Minor Precautions or Low-Cost Swaps -->
    <div class="rounded-3xl border border-amber-200 bg-amber-50/40 p-6 sm:p-8 space-y-6">
        <h2 class="text-xl font-black text-slate-900 flex items-center gap-3">
            <span class="px-2.5 py-1 rounded-lg bg-amber-600 text-white font-mono text-xs">2</span>
            <span>Printable with Minor Precautions or Low-Cost Swaps</span>
        </h2>

        <div class="space-y-4">
            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-2">
                <h3 class="text-base font-bold text-slate-900">Abrasive Composites (Glow-in-the-Dark, Wood-fill, Metal-fill, Carbon-Fiber PLA/PETG)</h3>
                <p class="text-sm leading-relaxed"><strong>What happens on stock hardware:</strong> The particles inside these filaments act like sandpaper and will bore out a soft stock brass nozzle within a single spool, ruining dimensional accuracy.</p>
                <p class="text-sm leading-relaxed"><strong>Required adjustment:</strong> Swap to a hardened steel (or tungsten carbide/ruby-tipped) nozzle. A 0.6 mm nozzle is recommended over 0.4 mm for wood or chopped-fiber filaments to prevent clogs.</p>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-3">
                <h3 class="text-base font-bold text-slate-900">ABS &amp; ASA</h3>
                <p class="text-sm leading-relaxed"><strong>What happens on stock hardware:</strong> Both materials shrink as they cool, causing corners to lift and layers to split in an open-frame room. They also emit styrene fumes while printing.</p>
                <div class="space-y-2 text-sm">
                    <div class="font-bold text-slate-900">Required adjustments:</div>
                    <ul class="list-disc pl-5 space-y-1.5">
                        <li><strong>Enclosure:</strong> Needed to trap ambient heat and block drafts.</li>
                        <li><strong>Build Plate:</strong> The stock Ender 3 Pro magnetic bed mat begins to permanently lose its magnetism above ~80°C. Because ABS/ASA require a 90–110°C bed, switch to a borosilicate glass bed or a high-temp PEI spring-steel sheet before printing them.</li>
                        <li><strong>Hotend Check:</strong> Printing near 245–250°C pushes the limits of the stock white PTFE liner; upgrading to a dark-blue Capricorn PTFE tube provides better thermal tolerance up to ~250°C.</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <!-- 3. Requires Hardware Upgrades -->
    <div class="rounded-3xl border border-rose-200 bg-rose-50/40 p-6 sm:p-8 space-y-6">
        <h2 class="text-xl font-black text-slate-900 flex items-center gap-3">
            <span class="px-2.5 py-1 rounded-lg bg-rose-600 text-white font-mono text-xs">3</span>
            <span>Requires Hardware Upgrades</span>
        </h2>

        <div class="space-y-4">
            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-2">
                <h3 class="text-base font-bold text-slate-900">Ultra-Soft Flexibles (TPU 85A / TPE)</h3>
                <p class="text-sm leading-relaxed"><strong>Upgrade needed:</strong> A Direct Drive extruder conversion (which mounts the extruder motor directly above the hotend). This eliminates the Bowden gap where soft filaments kink.</p>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-3">
                <h3 class="text-base font-bold text-slate-900">Engineering High-Temp Filaments (Nylon/PA, Polycarbonate/PC, PA-CF)</h3>
                <div class="space-y-2 text-sm">
                    <div class="font-bold text-slate-900">Upgrades needed:</div>
                    <ul class="list-disc pl-5 space-y-1.5">
                        <li><strong>All-Metal Hotend:</strong> Replaces the PTFE-lined heatbreak so the nozzle can safely reach 260–300°C+ without melting the Bowden tube or releasing toxic fumes.</li>
                        <li><strong>Firmware Update:</strong> Stock Ender 3 Pro firmware caps hotend temperatures around 260°C (with thermal runaway protection triggering near 275°C) and must be recompiled for higher limits.</li>
                        <li><strong>Active Filament Dryer:</strong> Nylon and PC absorb atmospheric moisture within hours, causing popping, steam bubbles, and weak parts unless fed directly from a dry box.</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>', 25, 1),

(3, 3, 1, 'Mechanical Frame Assembly & Linear Motion Setup', 'mechanical-frame-assembly-motion', 'Squaring V-slot aluminum extrusions, tuning POM V-wheels, and aligning X, Y, and Z axes.', 
'<div class="space-y-8 not-prose">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 p-5 rounded-2xl bg-[#0A2540] text-white border border-slate-800">
        <div>
            <div class="text-xs font-mono text-amber-400 uppercase tracking-wider">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            <div class="text-lg font-black tracking-tight mt-0.5">Ender 3D Printer — Mechanical Frame Assembly, Linear Motion Setup &amp; Axis Alignment (Slides 1 – 10)</div>
        </div>
    </div>

    <!-- Slide 1 -->
    <div class="rounded-3xl border border-slate-200 bg-[#0D213F] text-white overflow-hidden shadow-sm">
        <div class="p-8 sm:p-10 grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
            <div class="lg:col-span-7 space-y-4">
                <span class="text-xs font-mono text-cyan-400 uppercase tracking-wider">Slide 01 / 10</span>
                <h2 class="text-3xl sm:text-4xl font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Ender 3D Printer</h2>
                <p class="text-slate-200 text-base sm:text-lg leading-relaxed">
                    Mechanical Frame Assembly<br>
                    Linear Motion Setup &amp; Axis Alignment
                </p>
            </div>
            <div class="lg:col-span-5 flex justify-center">
                <svg viewBox="0 0 260 220" class="w-64 h-52" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <rect x="20" y="180" width="220" height="22" fill="#475569"/>
                    <rect x="42" y="24" width="16" height="160" fill="#475569"/>
                    <rect x="202" y="24" width="16" height="160" fill="#475569"/>
                    <rect x="42" y="20" width="176" height="16" fill="#475569"/>
                    <rect x="30" y="68" width="194" height="18" fill="#2563EB"/>
                    <rect x="122" y="76" width="26" height="44" fill="#F59E0B"/>
                    <rect x="66" y="138" width="136" height="14" fill="#06B6D4"/>
                    <rect x="210" y="34" width="8" height="150" fill="#F59E0B"/>
                </svg>
            </div>
        </div>
    </div>

    <!-- Slide 2 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">01 | Introduction</h2>
            <span class="text-xs font-mono text-slate-300">2 / 10</span>
        </div>
        <div class="p-6 space-y-6">
            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
                <div class="lg:col-span-6 space-y-4">
                    <h3 class="text-xl font-black text-blue-700">What is 3D Printing?</h3>
                    <ul class="list-disc pl-5 space-y-2.5 text-sm text-slate-700">
                        <li>3D printing creates a physical object from a digital design, layer by layer.</li>
                        <li>Ender 3 is an FDM (Fused Deposition Modeling) 3D printer.</li>
                        <li>Thermoplastic filament, such as PLA, is melted and deposited through a nozzle.</li>
                        <li>Correct mechanical setup is essential for reliable movement and print quality.</li>
                    </ul>
                </div>
                <div class="lg:col-span-6">
                    <img src="assets/images/lessons/module-03/page2_img8_1536x1024.jpg" alt="3D Printing Overview Illustration" class="w-full rounded-2xl border border-slate-200 shadow-sm bg-white">
                </div>
            </div>
            <div class="bg-white rounded-2xl border-l-4 border-cyan-500 border border-slate-200 p-4 shadow-xs">
                <div class="text-sm font-bold text-cyan-700">Project Role Objective</div>
                <p class="text-sm text-slate-700 mt-1">Build a stable frame, set up smooth motion, and align the X, Y, and Z axes accurately.</p>
            </div>
        </div>
    </div>

    <!-- Slide 3 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">02 | Mechanical Frame Assembly</h2>
            <span class="text-xs font-mono text-slate-300">3 / 10</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-5 space-y-4">
                <h3 class="text-xl font-black text-blue-700">Purpose of the Frame</h3>
                <ul class="list-disc pl-5 space-y-2.5 text-sm text-slate-700">
                    <li>Provides a stable foundation for all mechanical components.</li>
                    <li>Reduces vibration and unwanted movement (wobble).</li>
                    <li>Supports the X-axis gantry, print bed, and Z-axis components.</li>
                    <li>A rigid and square frame helps maintain dimensional accuracy.</li>
                </ul>
            </div>
            <div class="lg:col-span-7">
                <img src="assets/images/lessons/module-03/page3_img12_1105x960.jpg" alt="Ender 3 Labeled Mechanical Components Diagram" class="w-full rounded-2xl border border-slate-200 shadow-sm bg-white">
            </div>
        </div>
    </div>

    <!-- Slide 4 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">03 | Main Mechanical Components</h2>
            <span class="text-xs font-mono text-slate-300">4 / 10</span>
        </div>
        <div class="p-6 grid grid-cols-1 md:grid-cols-3 gap-4">
            <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-blue-600 p-5 space-y-1.5 shadow-xs">
                <h4 class="font-bold text-blue-700 text-base">Aluminium Extrusions</h4>
                <p class="text-xs sm:text-sm text-slate-600">Main frame rails; strong and lightweight structure.</p>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-cyan-600 p-5 space-y-1.5 shadow-xs">
                <h4 class="font-bold text-cyan-700 text-base">Bolts &amp; T-nuts</h4>
                <p class="text-xs sm:text-sm text-slate-600">Secure components inside extrusion slots.</p>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-amber-500 p-5 space-y-1.5 shadow-xs">
                <h4 class="font-bold text-amber-600 text-base">V-slot Wheels</h4>
                <p class="text-xs sm:text-sm text-slate-600">Allow the gantry and bed to roll smoothly.</p>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-emerald-600 p-5 space-y-1.5 shadow-xs">
                <h4 class="font-bold text-emerald-700 text-base">Timing Belt &amp; Pulley</h4>
                <p class="text-xs sm:text-sm text-slate-600">Transfer motor rotation into linear movement.</p>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-blue-600 p-5 space-y-1.5 shadow-xs">
                <h4 class="font-bold text-blue-700 text-base">Stepper Motors</h4>
                <p class="text-xs sm:text-sm text-slate-600">Provide controlled movement along the axes.</p>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-amber-500 p-5 space-y-1.5 shadow-xs">
                <h4 class="font-bold text-amber-600 text-base">Lead Screw &amp; Coupler</h4>
                <p class="text-xs sm:text-sm text-slate-600">Move the Z-axis vertically.</p>
            </div>
        </div>
    </div>

    <!-- Slide 5 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">04 | Frame Assembly Process</h2>
            <span class="text-xs font-mono text-slate-300">5 / 10</span>
        </div>
        <div class="p-6 space-y-3">
            <div class="bg-white rounded-2xl border border-slate-200 p-4 flex flex-col sm:flex-row sm:items-center gap-3">
                <span class="w-8 h-8 rounded-full bg-blue-600 text-white font-bold text-xs flex items-center justify-center shrink-0">1</span>
                <span class="font-bold text-blue-700 text-sm sm:w-52 shrink-0">Prepare the base frame</span>
                <span class="text-sm text-slate-700">Join the lower extrusion pieces and check that they are square.</span>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 p-4 flex flex-col sm:flex-row sm:items-center gap-3">
                <span class="w-8 h-8 rounded-full bg-blue-600 text-white font-bold text-xs flex items-center justify-center shrink-0">2</span>
                <span class="font-bold text-blue-700 text-sm sm:w-52 shrink-0">Install vertical members</span>
                <span class="text-sm text-slate-700">Attach the two vertical extrusions to the base and check 90° alignment.</span>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 p-4 flex flex-col sm:flex-row sm:items-center gap-3">
                <span class="w-8 h-8 rounded-full bg-blue-600 text-white font-bold text-xs flex items-center justify-center shrink-0">3</span>
                <span class="font-bold text-blue-700 text-sm sm:w-52 shrink-0">Attach the top frame</span>
                <span class="text-sm text-slate-700">Install the upper crossbar to make the frame rigid.</span>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 p-4 flex flex-col sm:flex-row sm:items-center gap-3">
                <span class="w-8 h-8 rounded-full bg-blue-600 text-white font-bold text-xs flex items-center justify-center shrink-0">4</span>
                <span class="font-bold text-blue-700 text-sm sm:w-52 shrink-0">Install the gantry and brackets</span>
                <span class="text-sm text-slate-700">Attach the X-axis gantry and relevant brackets.</span>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 p-4 flex flex-col sm:flex-row sm:items-center gap-3">
                <span class="w-8 h-8 rounded-full bg-blue-600 text-white font-bold text-xs flex items-center justify-center shrink-0">5</span>
                <span class="font-bold text-blue-700 text-sm sm:w-52 shrink-0">Check fasteners and stability</span>
                <span class="text-sm text-slate-700">Tighten bolts appropriately and check for frame wobble.</span>
            </div>
        </div>
    </div>

    <!-- Slide 6 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">05 | Linear Motion Setup</h2>
            <span class="text-xs font-mono text-slate-300">6 / 10</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
            <div class="lg:col-span-5 space-y-4">
                <h3 class="text-xl font-black text-blue-700">What is Linear Motion?</h3>
                <p class="text-sm text-slate-700 leading-relaxed">
                    Linear motion converts a motor''s rotational movement into straight-line movement of the print head or bed.
                </p>
                <ul class="list-disc pl-5 space-y-2 text-sm text-slate-700">
                    <li>Timing belts and pulleys are used for X and Y movement.</li>
                    <li>V-slot wheels roll along the frame rails.</li>
                    <li>A lead screw and nut mechanism are used for the Z-axis.</li>
                    <li>The motion system should move smoothly with minimal backlash.</li>
                </ul>
            </div>
            <div class="lg:col-span-7 grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-blue-600 p-4 space-y-3">
                    <div>
                        <h4 class="font-bold text-blue-700 text-base">Timing Belt</h4>
                        <p class="text-xs text-slate-600">Transfers movement along the X and Y axes.</p>
                    </div>
                    <img src="assets/images/lessons/module-03/page6_img8_467x311.jpg" alt="Timing Belt Diagram" class="w-full rounded-xl border border-slate-200">
                </div>
                <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-amber-500 p-4 space-y-3">
                    <div>
                        <h4 class="font-bold text-amber-600 text-base">Lead Screw</h4>
                        <p class="text-xs text-slate-600">Moves the Z-axis up and down.</p>
                    </div>
                    <img src="assets/images/lessons/module-03/page6_img9_462x308.jpg" alt="Lead Screw Diagram" class="w-full rounded-xl border border-slate-200">
                </div>
            </div>
        </div>
    </div>

    <!-- Slide 7 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">06 | X, Y and Z Axis Movement</h2>
            <span class="text-xs font-mono text-slate-300">7 / 10</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-5 flex flex-col items-center bg-white rounded-2xl border border-slate-200 p-6">
                <svg viewBox="0 0 220 190" class="w-56 h-48" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <line x1="40" y1="150" x2="40" y2="25" stroke="#2563EB" stroke-width="3"/>
                    <line x1="40" y1="150" x2="185" y2="150" stroke="#2563EB" stroke-width="3"/>
                    <line x1="40" y1="150" x2="125" y2="55" stroke="#2563EB" stroke-width="3"/>
                    <text x="30" y="18" fill="#F59E0B" font-size="14" font-weight="bold">Z</text>
                    <text x="128" y="50" fill="#16A34A" font-size="14" font-weight="bold">Y</text>
                    <text x="190" y="155" fill="#2563EB" font-size="14" font-weight="bold">X</text>
                </svg>
                <div class="text-xs font-mono text-slate-600 mt-2">X = Left/Right | Y = Front/Back | Z = Up/Down</div>
            </div>
            <div class="lg:col-span-7 space-y-4">
                <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-blue-600 p-4">
                    <h4 class="font-bold text-blue-700 text-base">X-axis</h4>
                    <p class="text-sm text-slate-600">The print head / gantry moves left and right.</p>
                </div>
                <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-emerald-600 p-4">
                    <h4 class="font-bold text-emerald-700 text-base">Y-axis</h4>
                    <p class="text-sm text-slate-600">The print bed moves forward and backward.</p>
                </div>
                <div class="bg-white rounded-2xl border border-slate-200 border-l-4 border-l-amber-500 p-4">
                    <h4 class="font-bold text-amber-600 text-base">Z-axis</h4>
                    <p class="text-sm text-slate-600">The print head moves vertically between layers.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Slide 8 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">07 | Axis Alignment</h2>
            <span class="text-xs font-mono text-slate-300">8 / 10</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 space-y-4">
                <h3 class="text-xl font-black text-blue-700">What is Axis Alignment?</h3>
                <p class="text-sm text-slate-700 leading-relaxed">
                    Axis alignment means positioning the frame and axes straight, square, and at the correct angles to each other.
                </p>
                <ul class="list-disc pl-5 space-y-2 text-sm text-slate-700">
                    <li>Frame squareness: use an engineer''s square to check 90° angles.</li>
                    <li>X gantry: check that both sides are at equal height.</li>
                    <li>Y bed: ensure it moves without wobbling.</li>
                    <li>Z lead screw: check that it is vertical and does not bind.</li>
                </ul>
            </div>
            <div class="lg:col-span-6 space-y-4 flex flex-col items-center">
                <svg viewBox="0 0 260 200" class="w-64 h-48" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <rect x="20" y="168" width="220" height="20" fill="#475569"/>
                    <rect x="42" y="20" width="16" height="150" fill="#475569"/>
                    <rect x="202" y="20" width="16" height="150" fill="#475569"/>
                    <rect x="42" y="18" width="176" height="16" fill="#475569"/>
                    <rect x="30" y="64" width="194" height="18" fill="#2563EB"/>
                    <rect x="122" y="72" width="26" height="40" fill="#F59E0B"/>
                    <rect x="66" y="130" width="136" height="14" fill="#06B6D4"/>
                    <rect x="210" y="30" width="8" height="140" fill="#F59E0B"/>
                </svg>
                <div class="w-full bg-white rounded-2xl border border-slate-200 border-l-4 border-l-cyan-500 p-4">
                    <div class="text-sm font-bold text-cyan-700">Alignment Tools</div>
                    <div class="text-xs text-slate-600 mt-1">Engineer’s square | Ruler | Spirit level | Allen keys</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Slide 9 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">08 | Testing &amp; Troubleshooting</h2>
            <span class="text-xs font-mono text-slate-300">9 / 10</span>
        </div>
        <div class="p-6">
            <div class="overflow-x-auto rounded-2xl border border-slate-200">
                <table class="w-full text-left border-collapse text-xs sm:text-sm">
                    <thead>
                        <tr class="bg-blue-700 text-white">
                            <th class="py-3 px-4 font-bold">Problem</th>
                            <th class="py-3 px-4 font-bold">Possible Cause</th>
                            <th class="py-3 px-4 font-bold">Solution</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-200 bg-white text-slate-700">
                        <tr>
                            <td class="py-3 px-4 font-semibold">Axis movement is rough</td>
                            <td class="py-3 px-4">V-slot wheels are too tight</td>
                            <td class="py-3 px-4">Adjust the eccentric nuts slightly.</td>
                        </tr>
                        <tr class="bg-slate-50">
                            <td class="py-3 px-4 font-semibold">Belt is loose</td>
                            <td class="py-3 px-4">Insufficient belt tension</td>
                            <td class="py-3 px-4">Adjust the belt tension.</td>
                        </tr>
                        <tr>
                            <td class="py-3 px-4 font-semibold">Gantry is tilted</td>
                            <td class="py-3 px-4">Frame or wheel alignment issue</td>
                            <td class="py-3 px-4">Check frame squareness and gantry level.</td>
                        </tr>
                        <tr class="bg-slate-50">
                            <td class="py-3 px-4 font-semibold">Z-axis binds</td>
                            <td class="py-3 px-4">Lead screw misalignment or coupler issue</td>
                            <td class="py-3 px-4">Check lead screw straightness and coupler alignment.</td>
                        </tr>
                        <tr>
                            <td class="py-3 px-4 font-semibold">Print layer shift</td>
                            <td class="py-3 px-4">Loose belt/pulley or vibration</td>
                            <td class="py-3 px-4">Check pulley grub screws, belt and frame stability.</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Slide 10 -->
    <div class="rounded-3xl border border-slate-200 bg-[#0D213F] text-white overflow-hidden shadow-sm">
        <div class="p-8 sm:p-10 grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
            <div class="lg:col-span-7 space-y-4">
                <span class="text-xs font-mono text-slate-300 uppercase tracking-wider">Slide 10 / 10</span>
                <h2 class="text-2xl sm:text-3xl font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Conclusion &amp; My Competency</h2>
                <p class="text-cyan-400 font-bold text-base">Skills and knowledge gained through my project role</p>
                <ul class="list-disc pl-5 space-y-2 text-sm text-slate-200">
                    <li>Practical experience in assembling a mechanical frame.</li>
                    <li>Ability to install and adjust linear motion components.</li>
                    <li>Understanding of X, Y and Z axis alignment and mechanical accuracy.</li>
                    <li>Skills in troubleshooting, precision measurement and teamwork.</li>
                    <li>Understanding how frame rigidity and smooth motion affect print quality.</li>
                </ul>
            </div>
            <div class="lg:col-span-5 flex justify-center">
                <svg viewBox="0 0 260 220" class="w-60 h-48" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <rect x="20" y="180" width="220" height="22" fill="#475569"/>
                    <rect x="42" y="24" width="16" height="160" fill="#475569"/>
                    <rect x="202" y="24" width="16" height="160" fill="#475569"/>
                    <rect x="42" y="20" width="176" height="16" fill="#475569"/>
                    <rect x="30" y="68" width="194" height="18" fill="#2563EB"/>
                    <rect x="122" y="76" width="26" height="44" fill="#F59E0B"/>
                    <rect x="66" y="138" width="136" height="14" fill="#06B6D4"/>
                    <rect x="210" y="34" width="8" height="150" fill="#F59E0B"/>
                </svg>
            </div>
        </div>
    </div>
</div>', 30, 1),

(4, 4, 1, 'Marlin Firmware Setup, Flashing & Motor Steps/mm', 'marlin-firmware-steps-calculation', 'Configuring Marlin parameters, flashing the V4.2.2 32-bit board, and calculating X/Y/Z/E steps/mm.', 
'<div class="space-y-8 not-prose">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 p-5 rounded-2xl bg-[#0A2540] text-white border border-slate-800">
        <div>
            <div class="text-xs font-mono text-amber-400 uppercase tracking-wider">EXTRUDER &amp; AXIS MOTORS REFERENCE</div>
            <div class="text-lg font-black tracking-tight mt-0.5">Extruder, Extruder Motor &amp; Axis Motors — Complete Slides (1 – 12)</div>
        </div>
    </div>

    <!-- Slide 1 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">What is an Extruder?</h2>
            <span class="text-xs font-mono text-slate-300">Slide 01 / 12</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7 bg-white rounded-2xl border border-slate-200 p-6 space-y-3 text-sm text-slate-700">
                <ul class="list-disc pl-5 space-y-2.5">
                    <li><strong>The "Glue Gun" of 3D Printing:</strong> Just like a hot glue gun melts a glue stick and pushes it out, a 3D printer extruder melts plastic filament and pushes it onto the print bed.</li>
                    <li><strong>Core Purpose:</strong> It controls exactly how much plastic comes out and where it goes.</li>
                    <li><strong>Two Main Parts:</strong>
                        <ul class="list-disc pl-5 mt-1.5 space-y-1">
                            <li><strong>The Cold End:</strong> Grips and pushes the solid plastic.</li>
                            <li><strong>The Hot End:</strong> Melts the plastic so it can be shaped.</li>
                        </ul>
                    </li>
                </ul>
            </div>
            <div class="lg:col-span-5">
                <img src="assets/images/lessons/module-04/page1_img1_651x610.jpg" alt="Extruder and Stepper Motor" class="w-full rounded-2xl border border-slate-200 shadow-sm bg-white">
            </div>
        </div>
    </div>

    <!-- Slide 2 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">How the Extruder works?</h2>
            <span class="text-xs font-mono text-slate-300">Slide 02 / 12</span>
        </div>
        <div class="p-6">
            <ol class="bg-white rounded-2xl border border-slate-200 p-6 list-decimal pl-9 space-y-3 text-sm text-slate-700">
                <li><strong>Feeding:</strong> A spool of solid plastic thread (filament) enters the extruder.</li>
                <li><strong>Gripping:</strong> Small toothed gears grab the plastic tightly so it doesn''t slip.</li>
                <li><strong>Pushing:</strong> The gears push the solid plastic downward into a heated tube.</li>
                <li><strong>Melting &amp; Printing:</strong> The plastic melts into a thick liquid and squeezes out of a tiny metal tip (nozzle) layer by layer.</li>
            </ol>
        </div>
    </div>

    <!-- Slide 3 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Inside the Extruder</h2>
            <span class="text-xs font-mono text-slate-300">Slide 03 / 12</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm text-slate-700">
                <li><strong>Drive Gear:</strong> A small metal wheel with sharp teeth that bites into the filament to push it.</li>
                <li><strong>Idler Bearing:</strong> A smooth wheel that presses the filament tightly against the drive gear.</li>
                <li><strong>Heater Block &amp; Nozzle:</strong> The metal parts at the bottom that get very hot (usually 200°C+) to melt the plastic.</li>
                <li><strong>Cooling Fan:</strong> Keeps the upper part cool so the plastic doesn''t melt too early and cause a jam.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 4 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">What is the Extruder motor?</h2>
            <span class="text-xs font-mono text-slate-300">Slide 04 / 12</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm text-slate-700">
                <li><strong>The Muscle Behind the Extruder:</strong> The extruder cannot push plastic on its own; it needs an electric motor to turn the gears.</li>
                <li><strong>Stepper Motors:</strong> 3D printers use special motors called <strong>stepper motors</strong>.</li>
                <li><strong>Why Stepper Motors?</strong> Unlike a normal fan motor that just spins continuously, a stepper motor moves in tiny, exact "steps." This lets the printer push out microscopic, precise amounts of plastic.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 5 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Extruder Gear Mechanism Diagram</h2>
            <span class="text-xs font-mono text-slate-300">Slide 05 / 12</span>
        </div>
        <div class="p-6 flex justify-center bg-white">
            <img src="assets/images/lessons/module-04/page5_img1_624x624.jpg" alt="Extruder Gear Reduction and Drive Gear Diagram" class="max-w-md w-full rounded-2xl border border-slate-200 shadow-sm">
        </div>
    </div>

    <!-- Slide 6 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Inside the Extruder</h2>
            <span class="text-xs font-mono text-slate-300">Slide 06 / 12</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm text-slate-700">
                <li><strong>Drive Gear:</strong> A small metal wheel with sharp teeth that bites into the filament to push it.</li>
                <li><strong>Idler Bearing:</strong> A smooth wheel that presses the filament tightly against the drive gear.</li>
                <li><strong>Heater Block &amp; Nozzle:</strong> The metal parts at the bottom that get very hot (usually 200°C+) to melt the plastic.</li>
                <li><strong>Cooling Fan:</strong> Keeps the upper part cool so the plastic doesn''t melt too early and cause a jam.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 7 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Type of extruders: Direct Drive Extruder</h2>
            <span class="text-xs font-mono text-slate-300">Slide 07 / 12</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm text-slate-700">
                <li><strong>How it’s built:</strong> The motor is mounted directly on top of the hot nozzle.</li>
                <li><strong>Pros:</strong>
                    <ul class="list-disc pl-5 mt-1.5 space-y-1">
                        <li>Very quick and accurate control over the plastic.</li>
                        <li>Great for printing soft, flexible, rubber-like plastics.</li>
                    </ul>
                </li>
                <li><strong>Cons:</strong>
                    <ul class="list-disc pl-5 mt-1.5 space-y-1">
                        <li>Makes the moving print head heavier, which can slow down printing speeds.</li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>

    <!-- Slide 8 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Type of extruders: Bowden extruder</h2>
            <span class="text-xs font-mono text-slate-300">Slide 08 / 12</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm text-slate-700">
                <li><strong>How it’s built:</strong> The motor is mounted on the stationary frame of the printer, away from the moving nozzle. A long plastic tube guides the filament from the motor to the nozzle.</li>
                <li><strong>Pros:</strong>
                    <ul class="list-disc pl-5 mt-1.5 space-y-1">
                        <li>The moving print head is very light, allowing the printer to move much faster.</li>
                    </ul>
                </li>
                <li><strong>Cons:</strong>
                    <ul class="list-disc pl-5 mt-1.5 space-y-1">
                        <li>Harder to print flexible materials (like pushing a wet noodle through a straw).</li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>

    <!-- Slide 9 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Introduction to Axis motors</h2>
            <span class="text-xs font-mono text-slate-300">Slide 09 / 12</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm text-slate-700">
                <li>While the extruder handles the plastic, <strong>Axis Motors</strong> move the print head and print bed in 3D space.</li>
                <li>They use special <strong>Stepper Motors</strong> that move in tiny, exact clicks rather than spinning freely like a fan.</li>
                <li>This precision ensures every layer lines up perfectly.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 10 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">The three axes explained (X, Y, and Z)</h2>
            <span class="text-xs font-mono text-slate-300">Slide 10 / 12</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm text-slate-700">
                <li><strong>X-Axis Motor:</strong> Moves the print head <strong>left and right</strong>.</li>
                <li><strong>Y-Axis Motor:</strong> Moves the print bed (or print head) <strong>front and back</strong>.</li>
                <li><strong>Z-Axis Motor:</strong> Moves the print head <strong>up and down</strong> to start each new layer.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 11 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">How they all work together)?</h2>
            <span class="text-xs font-mono text-slate-300">Slide 11 / 12</span>
        </div>
        <div class="p-6">
            <div class="bg-white rounded-2xl border border-slate-200 p-6 space-y-3 text-sm text-slate-700">
                <p><strong>Step 1:</strong> The <strong>X and Y motors</strong> move the nozzle to draw the shape of the first layer.</p>
                <p><strong>Step 2:</strong> At the exact same time, the <strong>Extruder motor</strong> pushes melted plastic out of the <strong>Extruder</strong>.</p>
                <p><strong>Step 3:</strong> Once the layer is done, the <strong>Z motor</strong> lifts the nozzle slightly, and the process repeats until the object is finished.</p>
            </div>
        </div>
    </div>

    <!-- Slide 12 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Summary &amp; key takeaways</h2>
            <span class="text-xs font-mono text-slate-300">Slide 12 / 12</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm text-slate-700">
                <li><strong>Extruder:</strong> Melts and shapes the plastic (the hot glue gun).</li>
                <li><strong>Extruder Motor:</strong> Controls the flow of plastic (pushing and pulling).</li>
                <li><strong>Axis Motors (X, Y, Z):</strong> Move the printer in 3D space with extreme accuracy.</li>
                <li><strong>Together:</strong> They turn a roll of plastic string into a solid 3D object!</li>
            </ul>
        </div>
    </div>
</div>', 35, 1),

(5, 5, 1, '24V Power Supply Wiring, Soldering & Continuity Testing', 'electronics-24v-wiring-continuity', 'Integrating MeanWell 24V PSU, wiring heaters/endstops, soldering, and verifying electrical continuity.', 
'<div class="space-y-8 not-prose">
    <div class="p-5 rounded-2xl bg-[#0A2540] text-white border border-slate-800">
        <div class="text-xs font-mono text-amber-400 uppercase tracking-wider">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
        <div class="text-lg font-black tracking-tight mt-0.5">ELECTRONICS INTEGRATION, POWER SUPPLY WIRING, COMPONENT SOLDERING, HEATING AND ELECTRICAL CONTINUITY TESTING (Slides 1 – 12)</div>
    </div>

    <!-- Slide 1 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">ELECTRONICS INTEGRATION, POWER SUPPLY WIRING, COMPONENT SOLDERING, HEATING AND ELECTRICAL CONTINUITY TESTING</h2>
            <span class="text-xs font-mono text-slate-300 shrink-0 ml-3">Slide 01 / 12</span>
        </div>
        <div class="p-6 flex justify-center bg-white">
            <img src="assets/images/lessons/module-06/page1_img6_1024x1024.jpg" alt="Creality Ender-3 Pro Overview" class="max-w-md w-full rounded-2xl border border-slate-200 shadow-sm">
        </div>
    </div>

    <!-- Slide 2 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">ELECTRONICS INTEGRATION (MAIN MOTHERBOARD)</h2>
            <span class="text-xs font-mono text-slate-300">Slide 02 / 12</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6 space-y-4 text-sm text-slate-700">
                <div>
                    <h3 class="font-bold text-slate-900 mb-1.5">Ports on the top edge (from left to right):</h3>
                    <ul class="list-disc pl-5 space-y-1">
                        <li>X: X-axis Motor Port</li>
                        <li>Y: Y-axis Motor Port</li>
                        <li>Z: Z-axis Motor Port</li>
                        <li>E: Extruder Motor Port</li>
                    </ul>
                </div>
                <div>
                    <h3 class="font-bold text-slate-900 mb-1.5">Ports on the right side:</h3>
                    <ul class="list-disc pl-5 space-y-1">
                        <li>A (marked in blue): Micro SD Card Slot</li>
                        <li>Below the Micro SD: Micro USB Port (for connecting to a computer)</li>
                        <li>Large black port: 10-pin Display Cable Connector (for connecting the LCD screen)</li>
                    </ul>
                </div>
                <div>
                    <h3 class="font-bold text-slate-900 mb-1.5">Ports on the bottom edge (from left to right):</h3>
                    <ul class="list-disc pl-5 space-y-1">
                        <li>Green Screw Terminals: Power Supply (Heated Bed, and Hot end Heater)</li>
                        <li>5 small white connectors (in order from left to right):
                            <ul class="list-disc pl-5 mt-1 space-y-1">
                                <li>Always-on / Hot end Fan Port</li>
                                <li>Part Cooling Fan Port</li>
                                <li>X-axis Limit Switch Port (End stop)</li>
                                <li>Y-axis Limit Switch Port (End stop)</li>
                                <li>Z-axis Limit Switch Port (End stop)</li>
                            </ul>
                        </li>
                    </ul>
                </div>
            </div>
            <div class="lg:col-span-6">
                <img src="assets/images/lessons/module-06/page2_img1_904x651.jpg" alt="Creality V4.2.2 Main Motherboard Ports" class="w-full rounded-2xl border border-slate-200 shadow-sm bg-white">
            </div>
        </div>
    </div>

    <!-- Slide 3 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">24V POWER SETUP SYSTEM</h2>
            <span class="text-xs font-mono text-slate-300">Slide 03 / 12</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7 bg-white rounded-2xl border border-slate-200 p-6 space-y-4 text-sm text-slate-700">
                <p class="font-medium text-slate-900">
                    The Ender 3 Pro 3D printer primarily operates on a 24V DC system, while 5V DC is used for sensors and control components.
                </p>
                <ul class="list-disc pl-5 space-y-1.5">
                    <li><strong>Power Supply (PSU) Output:</strong> 24V DC (This provides the main power to the Mainboard)</li>
                    <li><strong>Hot end Heater Cartridge:</strong> 24V DC</li>
                    <li><strong>Heated Bed:</strong> 24V DC</li>
                    <li><strong>Cooling Fans (Hot end, Part Cooling, and Mainboard fans):</strong> 24V DC</li>
                    <li><strong>Stepper Motors (X, Y, Z, and Extruder):</strong> 24V DC</li>
                    <li><strong>Thermistors (Temperature sensors):</strong> 5V DC</li>
                    <li><strong>End stop Switches (Limit switches):</strong> 5V DC</li>
                    <li><strong>LCD Display Screen:</strong> 5V DC</li>
                </ul>
            </div>
            <div class="lg:col-span-5">
                <img src="assets/images/lessons/module-06/page3_img1_615x280.jpg" alt="24V Power Supply Unit" class="w-full rounded-2xl border border-slate-200 shadow-sm bg-white">
            </div>
        </div>
    </div>

    <!-- Slide 4 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">ELECTRONICS INTEGRATION — MOTHERBOARD WIRING</h2>
            <span class="text-xs font-mono text-slate-300">Slide 04 / 12</span>
        </div>
        <div class="p-6 space-y-4">
            <div class="text-xs font-black uppercase tracking-wider text-blue-700">MOTHERBOARD WIRING</div>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                <div class="bg-sky-100 rounded-2xl border border-sky-200 p-6 space-y-3">
                    <i class="fas fa-arrows-up-down-left-right text-slate-700 text-xl"></i>
                    <h3 class="font-bold text-slate-900 text-base">Stepper Motors</h3>
                </div>
                <div class="bg-sky-100 rounded-2xl border border-sky-200 p-6 space-y-3">
                    <i class="fas fa-thermometer-half text-slate-700 text-xl"></i>
                    <h3 class="font-bold text-slate-900 text-base">Thermistors</h3>
                </div>
                <div class="bg-sky-100 rounded-2xl border border-sky-200 p-6 space-y-3">
                    <i class="fas fa-fire text-rose-500 text-xl"></i>
                    <h3 class="font-bold text-slate-900 text-base">Heaters</h3>
                </div>
                <div class="bg-sky-100 rounded-2xl border border-sky-200 p-6 space-y-3">
                    <img src="assets/images/lessons/module-06/page4_img6_150x150.png" alt="End stop switches" class="w-8 h-8 object-contain">
                    <h3 class="font-bold text-slate-900 text-base">End stop switches</h3>
                </div>
                <div class="bg-sky-100 rounded-2xl border border-sky-200 p-6 space-y-3">
                    <img src="assets/images/lessons/module-06/page4_img7_107x107.png" alt="Cooling Fans" class="w-8 h-8 object-contain">
                    <h3 class="font-bold text-slate-900 text-base">Cooling Fans</h3>
                </div>
            </div>
        </div>
    </div>

    <!-- Slide 5 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">LEVELING THE BED</h2>
            <span class="text-xs font-mono text-slate-300">Slide 05 / 12</span>
        </div>
        <div class="p-6 grid grid-cols-1 md:grid-cols-2 gap-4">
            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-2">
                <div class="flex items-center gap-3">
                    <span class="w-7 h-7 rounded-full bg-slate-100 text-slate-700 font-bold text-xs flex items-center justify-center">1</span>
                    <h3 class="font-bold text-slate-900 text-base">Heating</h3>
                </div>
                <p class="text-sm text-slate-700">Heat the nozzle to 200°C and the bed to 60°C.</p>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-2">
                <div class="flex items-center gap-3">
                    <span class="w-7 h-7 rounded-full bg-slate-100 text-slate-700 font-bold text-xs flex items-center justify-center">2</span>
                    <h3 class="font-bold text-slate-900 text-base">Auto Home</h3>
                </div>
                <p class="text-sm text-slate-700">Perform an ''Auto Home'' and disable the steppers.</p>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-2">
                <div class="flex items-center gap-3">
                    <span class="w-7 h-7 rounded-full bg-slate-100 text-slate-700 font-bold text-xs flex items-center justify-center">3</span>
                    <h3 class="font-bold text-slate-900 text-base">Paper Examination</h3>
                </div>
                <p class="text-sm text-slate-700">Move the paper around until you feel a slight scratch.</p>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 p-5 space-y-2">
                <div class="flex items-center gap-3">
                    <span class="w-7 h-7 rounded-full bg-slate-100 text-slate-700 font-bold text-xs flex items-center justify-center">4</span>
                    <h3 class="font-bold text-slate-900 text-base">All 4 corners</h3>
                </div>
                <p class="text-sm text-slate-700">Check and verify all 4 items, each twice.</p>
            </div>
        </div>
    </div>

    <!-- Slide 6 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">PRINT BED TYPES</h2>
            <span class="text-xs font-mono text-slate-300">Slide 06 / 12</span>
        </div>
        <div class="p-6 grid grid-cols-1 md:grid-cols-3 gap-4">
            <div class="bg-white rounded-2xl border border-slate-200 p-6 space-y-3">
                <h3 class="font-black text-slate-900 text-base text-center">G10 / GAROLITE</h3>
                <div class="text-sm font-bold text-rose-600">Advantages</div>
                <ul class="list-disc pl-5 space-y-1 text-sm text-slate-700">
                    <li>Excellent Adhesion</li>
                    <li>Self-Releasing Parts</li>
                    <li>Low Mass (Lightweight)</li>
                    <li>High Durability</li>
                    <li>Smooth Bottom Finish</li>
                    <li>Flexibility</li>
                    <li>Easy Maintenance</li>
                </ul>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 p-6 space-y-3">
                <h3 class="font-black text-slate-900 text-base text-center">GLASS BED</h3>
                <div class="text-sm font-bold text-rose-600">Advantages</div>
                <ul class="list-disc pl-5 space-y-1 text-sm text-slate-700">
                    <li>Perfect Flatness</li>
                    <li>Mirror-Like Bottom</li>
                    <li>Finish Easy Release on</li>
                    <li>Cooling High Durability</li>
                    <li>Thermal Stability</li>
                    <li>Simple Cleaning</li>
                </ul>
            </div>
            <div class="bg-white rounded-2xl border border-slate-200 p-6 space-y-3">
                <h3 class="font-black text-slate-900 text-base text-center">PEI SHEET</h3>
                <div class="text-sm font-bold text-rose-600">Advantages</div>
                <ul class="list-disc pl-5 space-y-1 text-sm text-slate-700">
                    <li>Lightweight</li>
                    <li>Magnetic</li>
                    <li>Mounting Durability</li>
                    <li>Simple Cleaning</li>
                </ul>
            </div>
        </div>
    </div>

    <!-- Slide 7 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">HEATING</h2>
            <span class="text-xs font-mono text-slate-300">Slide 07 / 12</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7 bg-white rounded-2xl border border-slate-200 p-6 space-y-4 text-sm text-slate-700">
                <div>
                    <h3 class="font-bold text-slate-900 text-base mb-2">1. Hot end Assembly (Melts Filament)</h3>
                    <ul class="list-disc pl-5 space-y-1.5">
                        <li><strong>Heater Cartridge (24V, 40W):</strong> Thick red wires; generates heat.</li>
                        <li><strong>Thermistor (NTC 100K):</strong> Thin white wires; measures temperature.</li>
                        <li><strong>Check:</strong> Heats to 200°C in 1-2 mins</li>
                    </ul>
                </div>
                <div>
                    <h3 class="font-bold text-slate-900 text-base mb-2">2. Heated Bed System (Prevents Warping)</h3>
                    <ul class="list-disc pl-5 space-y-1.5">
                        <li><strong>Heating Element (220W):</strong> Attached under the aluminium plate; heats the bed.</li>
                        <li><strong>Bed Thermistor:</strong> Temperature sensor taped under the bed''s center.(50 or 60°C)</li>
                        <li><strong>Glass Bed Note:</strong> Takes 3-5 extra minutes to fully absorb heat after the screen shows the target temperature.</li>
                    </ul>
                </div>
            </div>
            <div class="lg:col-span-5">
                <img src="assets/images/lessons/module-06/page7_img1_776x346.jpg" alt="Hotend Assembly Components" class="w-full rounded-2xl border border-slate-200 shadow-sm bg-white">
            </div>
        </div>
    </div>

    <!-- Slide 8 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">EXTRUDER AND BED TENSION ADJUSTMENT</h2>
            <span class="text-xs font-mono text-slate-300">Slide 08 / 12</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7 bg-white rounded-2xl border border-slate-200 p-6 space-y-4 text-sm text-slate-700">
                <div>
                    <h3 class="font-bold text-slate-900">1. Fully Lower the Bed:</h3>
                    <p class="mt-1">Turn on the machine and select <strong>Prepare &gt; Disable Steppers</strong> on the LCD screen. Turn the 4 leveling knobs under the bed clockwise to fully compress the springs. The bed is now at its maximum lowest limit.</p>
                </div>
                <div>
                    <h3 class="font-bold text-slate-900">2. Bring the Nozzle to the Glass Level:</h3>
                    <p class="mt-1">Slowly push the X-axis gantry (the crossbeam with the print head) downwards by hand. Stop when the nozzle tip is about 1mm to 2mm above the new glass plate, ensuring it does not touch the surface.</p>
                </div>
                <div>
                    <h3 class="font-bold text-slate-900">3. Raise and Tighten the Limit Switch:</h3>
                    <p class="mt-1">Slowly slide the loosened Z-limit switch upwards. Stop exactly at the point where you hear the switch “Click" against the metal bracket of the X-axis, and firmly tighten the two screws.</p>
                </div>
            </div>
            <div class="lg:col-span-5 space-y-3">
                <img src="assets/images/lessons/module-06/page8_img4_413x256.jpg" alt="Leveling Knob Adjustment" class="w-full rounded-xl border border-slate-200 shadow-sm">
                <img src="assets/images/lessons/module-06/page8_img6_553x317.jpg" alt="Nozzle Glass Level" class="w-full rounded-xl border border-slate-200 shadow-sm">
                <img src="assets/images/lessons/module-06/page8_img8_477x293.jpg" alt="Z-Limit Switch" class="w-full rounded-xl border border-slate-200 shadow-sm bg-white">
            </div>
        </div>
    </div>

    <!-- Slide 9 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">HEATING THE BED AND NOZZLE</h2>
            <span class="text-xs font-mono text-slate-300">Slide 09 / 12</span>
        </div>
        <div class="p-6 space-y-6">
            <div class="bg-white rounded-2xl border border-slate-200 p-6 text-sm text-slate-700 leading-relaxed">
                <strong>Setting the Temperature :</strong> Because metal expands when heated, the machine must be brought to its normal printing temperature before levelling. On the LCD screen, select <strong>Prepare &gt; Preheat PLA</strong> and allow the nozzle to heat to 200°C and the bed to 60°C.
            </div>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 items-center">
                <img src="assets/images/lessons/module-06/page9_img4_592x444.jpg" alt="LCD Prepare Menu" class="w-full max-h-72 object-contain rounded-2xl border border-slate-200 bg-black p-2">
                <img src="assets/images/lessons/module-06/page9_img3_415x739.jpg" alt="Ender-3 Ready Temperature Display" class="w-full max-h-72 object-contain rounded-2xl border border-slate-200 bg-black p-2">
            </div>
        </div>
    </div>

    <!-- Slide 10 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">AUTO HOME FUNCTION</h2>
            <span class="text-xs font-mono text-slate-300">Slide 10 / 12</span>
        </div>
        <div class="p-6 space-y-6">
            <div class="bg-white rounded-2xl border border-slate-200 p-6 space-y-3 text-sm text-slate-700">
                <h3 class="font-bold text-slate-900">Testing the Auto Home Function:</h3>
                <ul class="list-disc pl-5 space-y-2">
                    <li>Select <strong>Prepare &gt; Auto Home</strong> from the LCD screen. Carefully observe the print head as the machine moves downward. Keep your hand near the power switch so you can turn it off immediately if necessary.</li>
                </ul>
                <p class="pt-1">
                    <strong>NOTE:</strong> The nozzle should safely stop just slightly above the glass, without touching it. Once this process is complete, since the Z-axis height is now adjusted for the new glass bed, use an A4 paper to level all 4 corners of the bed from scratch, just as you normally would.
                </p>
            </div>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <img src="assets/images/lessons/module-06/page10_img3_1090x820.jpg" alt="LCD Auto Home Menu" class="w-full h-60 object-cover rounded-2xl border border-slate-200 shadow-sm">
                <img src="assets/images/lessons/module-06/page10_img4_739x415.jpg" alt="Nozzle Over Glass Bed" class="w-full h-60 object-cover rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 11 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">MANUAL BED LEVELING</h2>
            <span class="text-xs font-mono text-slate-300">Slide 11 / 12</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6 space-y-3 text-sm text-slate-700">
                <ul class="list-disc pl-5 space-y-2">
                    <li>Insert a piece of A4 paper between the nozzle and the bed. Slide the paper back and forth while turning the levelling knob underneath the bed. Adjust the knob until you feel a slight drag (scratching) from the nozzle on the paper as you pull it.</li>
                </ul>
                <p><strong>NOTE:</strong> You should be able to move the paper back and forth with slight resistance, without it tearing.</p>
            </div>
            <div class="lg:col-span-6">
                <img src="assets/images/lessons/module-06/page11_img3_870x650.jpg" alt="Manual Bed Leveling With A4 Paper" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 12 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">ELECTRICAL CONTINUITY TESTING</h2>
            <span class="text-xs font-mono text-slate-300">Slide 12 / 12</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-base font-medium text-slate-800">
                <li>Ground Test</li>
                <li>Short Circuit Check</li>
                <li>Heating Check</li>
            </ul>
        </div>
    </div>
</div>', 30, 1),

(6, 6, 1, 'Technical Data Recording & Safety Compliance Checks', 'documentation-safety-compliance', 'Recording calibration logs, SOP records, and verifying thermal/electrical safety compliance.', 
'<div class="space-y-8 not-prose">
    <div class="p-5 rounded-2xl bg-[#0A2540] text-white border border-slate-800">
        <div class="text-xs font-mono text-amber-400 uppercase tracking-wider">MODULE 06 &bull; DOCUMENTATION &amp; SAFETY</div>
        <div class="text-lg font-black tracking-tight mt-0.5">Project Documentation, Technical Data Recording &amp; Safety Compliance (Slides 1 – 8)</div>
    </div>

    <!-- Slide 1 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">INTRODUCTION</h2>
            <span class="text-xs font-mono text-slate-300">Slide 01 / 08</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6">
                <ul class="list-disc pl-5 space-y-3 text-sm sm:text-base text-slate-700">
                    <li>Project documentation keeps important information organized and easy to find.</li>
                    <li>Safety compliance checks help prevent accidents and equipment damage.</li>
                    <li>These practices support safe and efficient 3D printing.</li>
                </ul>
            </div>
            <div class="lg:col-span-6">
                <img src="assets/images/lessons/module-06-docs/page1_img1_1427x805.jpg" alt="3D Printer Printing Calibration Test" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 2 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">PROJECT OBJECTIVES</h2>
            <span class="text-xs font-mono text-slate-300">Slide 02 / 08</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm sm:text-base text-slate-700">
                <li>Understand the importance of project records.</li>
                <li>Maintain design, printing and maintenance documents.</li>
                <li>Follow safety rules before, during and after printing.</li>
                <li>Improve work quality and reduce operational risks.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 3 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">PROJECT DOCUMENTATION</h2>
            <span class="text-xs font-mono text-slate-300">Slide 03 / 08</span>
        </div>
        <div class="p-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-3 text-sm sm:text-base text-slate-700">
                <li>Project plans and progress reports.</li>
                <li>3D design files (STL).</li>
                <li>Slicing and printer files (G-code).</li>
                <li>Printer settings and printing instructions.</li>
                <li>Maintenance and safety inspection records.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 4 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">DOCUMENTATION EXAMPLES</h2>
            <span class="text-xs font-mono text-slate-300">Slide 04 / 08</span>
        </div>
        <div class="p-6 space-y-6">
            <ul class="bg-white rounded-2xl border border-slate-200 p-6 list-disc pl-9 space-y-2.5 text-sm sm:text-base text-slate-700">
                <li>Project progress report – records completed work and issues.</li>
                <li>STL file – stores the 3D model design.</li>
                <li>G-code file – contains instructions for the printer.</li>
                <li>Maintenance log – records cleaning and servicing.</li>
                <li>Safety checklist – records inspection results.</li>
            </ul>
            <div class="bg-white rounded-2xl border border-slate-200 p-3 shadow-sm overflow-x-auto">
                <img src="assets/images/lessons/module-06-docs/page4_img2_943x174.png" alt="Print Log Documentation Spreadsheet" class="w-full rounded-xl">
            </div>
        </div>
    </div>

    <!-- Slide 5 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">IMPORTANT TECHNICAL DATA</h2>
            <span class="text-xs font-mono text-slate-300">Slide 05 / 08</span>
        </div>
        <div class="p-6 space-y-5">
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                <div class="bg-slate-200/80 border border-slate-300 rounded-2xl p-5 text-center space-y-1">
                    <div class="text-xs font-semibold text-slate-800">Filament Type</div>
                    <div class="text-xl font-bold text-sky-700">PLA/PETG</div>
                </div>
                <div class="bg-slate-200/80 border border-slate-300 rounded-2xl p-5 text-center space-y-1">
                    <div class="text-xs font-semibold text-slate-800">Nozzle Temperature</div>
                    <div class="text-xl font-bold text-sky-700">200°C - 210°C</div>
                </div>
                <div class="bg-slate-200/80 border border-slate-300 rounded-2xl p-5 text-center space-y-1">
                    <div class="text-xs font-semibold text-slate-800">Bed Temperature</div>
                    <div class="text-xl font-bold text-sky-700">50°C-60°C</div>
                </div>
                <div class="bg-slate-200/80 border border-slate-300 rounded-2xl p-5 text-center space-y-1">
                    <div class="text-xs font-semibold text-slate-800">Printing Speed</div>
                    <div class="text-xl font-bold text-sky-700">50 mm/s-60 mm/s</div>
                </div>
                <div class="bg-slate-200/80 border border-slate-300 rounded-2xl p-5 text-center space-y-1">
                    <div class="text-xs font-semibold text-slate-800">Layer Height</div>
                    <div class="text-xl font-bold text-sky-700">0.5 mm</div>
                </div>
            </div>
            <p class="text-sm text-slate-700 font-medium">
                Always follow the filament and printer manufacturer''s recommended settings.
            </p>
        </div>
    </div>

    <!-- Slide 6 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">3D PRINTING WORKFLOW</h2>
            <span class="text-xs font-mono text-slate-300">Slide 06 / 08</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 bg-white rounded-2xl border border-slate-200 p-6">
                <ul class="list-disc pl-5 space-y-2.5 text-sm sm:text-base text-slate-700">
                    <li>Create or select a 3D model.</li>
                    <li>Export the model as an STL file.</li>
                    <li>Set print parameters in slicing software.</li>
                    <li>Generate the G-code file.</li>
                    <li>Print the object and inspect the result.</li>
                    <li>Save the final settings and project records.</li>
                </ul>
            </div>
            <div class="lg:col-span-6">
                <img src="assets/images/lessons/module-06-docs/page6_img2_971x648.jpg" alt="STL to Slicer Software to G-code to 3D Printer Workflow" class="w-full rounded-2xl border border-slate-200 shadow-sm bg-white">
            </div>
        </div>
    </div>

    <!-- Slide 7 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">SAFETY REQUIREMENTS</h2>
            <span class="text-xs font-mono text-slate-300">Slide 07 / 08</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7 bg-white rounded-2xl border border-slate-200 p-6">
                <ul class="list-disc pl-5 space-y-2.5 text-sm sm:text-base text-slate-700">
                    <li>Do not touch the hot nozzle or heated bed.</li>
                    <li>Check power cables and electrical connections.</li>
                    <li>Keep the printer in a clean, well-ventilated area.</li>
                    <li>Keep loose objects away from moving parts.</li>
                    <li>Use suitable personal protective equipment (PPE) when required.</li>
                </ul>
            </div>
            <div class="lg:col-span-5">
                <img src="assets/images/lessons/module-06-docs/page7_img1_820x547.jpg" alt="3D Printing Safety and Inspection Bench" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 8 -->
    <div class="rounded-3xl border border-slate-200 bg-slate-50 overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">SAFETY COMPLIANCE CHECKLIST</h2>
            <span class="text-xs font-mono text-slate-300">Slide 08 / 08</span>
        </div>
        <div class="p-6 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7 bg-white rounded-2xl border border-slate-200 p-6">
                <ul class="list-disc pl-5 space-y-2.5 text-sm sm:text-base text-slate-700">
                    <li>Inspect power cables and plug connections.</li>
                    <li>Check the nozzle, fan and printer frame.</li>
                    <li>Confirm the print bed is clean and level.</li>
                    <li>Check the filament path and spool.</li>
                    <li>Keep the work area tidy.</li>
                    <li>Clean and switch off the printer after use, following the operating procedure.</li>
                </ul>
            </div>
            <div class="lg:col-span-5">
                <img src="assets/images/lessons/module-06-docs/page8_img1_833x467.jpg" alt="Bed Leveling and Safety Compliance Check" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>
</div>', 25, 1),

(7, 7, 1, 'Test Printing Monitoring & Quality Inspection Reporting', 'test-printing-quality-reporting', 'Monitoring 20mm test cube extrusion, first-layer squish, and recording caliper QA measurements.', 
'<div class="space-y-8 not-prose">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 p-5 rounded-2xl bg-[#0A2540] text-white border border-slate-800">
        <div>
            <div class="text-xs font-mono text-amber-400 uppercase tracking-wider">SRI LANKA AIR FORCE | TECHNICAL TRAINING</div>
            <div class="text-lg font-black tracking-tight mt-0.5 text-[#FFD700]" style="color: #FFD700;">Understanding 3D Test Printing — Small Prints That Prevent Big Failures (Slides 1 – 9)</div>
        </div>
    </div>

    <!-- Slide 1 -->
    <div class="relative rounded-3xl overflow-hidden border border-slate-800 shadow-lg bg-slate-900">
        <img src="assets/images/lessons/module-07/obj5_2666x1499.jpg" alt="Technical Drawing Background" class="absolute inset-0 w-full h-full object-cover opacity-35">
        <div class="relative z-10 p-6 sm:p-10 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-6 flex justify-center">
                <img src="assets/images/lessons/module-07/page1_ender3.png" alt="Creality Ender-3 3D Printer" class="max-h-96 w-auto object-contain drop-shadow-2xl">
            </div>
            <div class="lg:col-span-6 bg-[#141414]/95 rounded-2xl p-8 border border-slate-700/80 shadow-xl space-y-4">
                <div class="flex items-center justify-between">
                    <span class="text-xs font-mono text-amber-400 uppercase tracking-widest">Test Printing Guide</span>
                    <span class="text-xs font-mono text-slate-400">Slide 01 / 09</span>
                </div>
                <h2 class="text-3xl sm:text-4xl font-black tracking-tight leading-tight text-[#FFD700]" style="color: #FFD700;">Understanding 3D Test Printing</h2>
                <div class="w-full h-0.5 bg-amber-500"></div>
                <p class="text-sm sm:text-base font-bold uppercase tracking-widest text-white">SMALL PRINTS THAT PREVENT BIG FAILURES.</p>
            </div>
        </div>
    </div>

    <!-- Slide 2 -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">What is a Test Print?</h2>
            <span class="text-xs font-mono text-slate-300">Slide 02 / 09</span>
        </div>
        <div class="p-6 sm:p-8 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7">
                <ul class="list-disc pl-5 space-y-3 text-base sm:text-lg text-slate-800 leading-relaxed">
                    <li>A test print is a small, quick 3D model printed before starting a big project.</li>
                    <li>It acts like a "health check" for the 3D printer.</li>
                    <li>It helps us spot and fix problems early without wasting time or plastic filament.</li>
                </ul>
            </div>
            <div class="lg:col-span-5 grid grid-cols-2 gap-3 items-center">
                <img src="assets/images/lessons/module-07/obj27_412x423.jpg" alt="Ender-3 Ready LCD Status" class="w-full rounded-xl border border-slate-200 shadow-sm col-span-2 max-h-44 object-contain bg-slate-950 p-1">
                <img src="assets/images/lessons/module-07/page2_lcd_menu.png" alt="Ender-3 LCD Info Menu" class="w-full rounded-xl border border-slate-200 shadow-sm object-contain bg-white p-1">
                <img src="assets/images/lessons/module-07/obj24_553x361.jpg" alt="Bed Leveling Spring and Knob" class="w-full rounded-xl border border-slate-200 shadow-sm object-cover">
            </div>
        </div>
    </div>

    <!-- Slide 3 -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Why Do We Need Test Prints?</h2>
            <span class="text-xs font-mono text-slate-300">Slide 03 / 09</span>
        </div>
        <div class="p-6 sm:p-8 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7">
                <ul class="list-disc pl-5 space-y-3 text-base sm:text-lg text-slate-800 leading-relaxed">
                    <li><strong>Saves Material:</strong> Prevents wasting an entire roll of plastic on a failed 10-hour print.</li>
                    <li><strong>Checks Accuracy:</strong> Makes sure parts will fit together properly.</li>
                    <li><strong>Tests Settings:</strong> Confirms your heat, speed, and bed level are set correctly.</li>
                    <li><strong>Builds Confidence:</strong> Gives you peace of mind before printing large objects.</li>
                </ul>
            </div>
            <div class="lg:col-span-5">
                <img src="assets/images/lessons/module-07/obj30_739x415.jpg" alt="Hotend Nozzle and Bed Leveling Check" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 4 -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">The Bed Leveling Test</h2>
            <span class="text-xs font-mono text-slate-300">Slide 04 / 09</span>
        </div>
        <div class="p-6 sm:p-8 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7">
                <ul class="list-disc pl-5 space-y-3 text-base sm:text-lg text-slate-800 leading-relaxed">
                    <li>The most important test for any 3D printer.</li>
                    <li>Prints thin squares or lines across the corners and center of the print bed.</li>
                    <li><strong>What to look for:</strong> The plastic should stick smoothly to the bed—not too squished and not peeling away</li>
                </ul>
            </div>
            <div class="lg:col-span-5">
                <img src="assets/images/lessons/module-07/obj30_739x415.jpg" alt="Nozzle Clearance Check Above Print Bed" class="w-full rounded-2xl border border-slate-200 shadow-sm">
            </div>
        </div>
    </div>

    <!-- Slide 5 -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">The Temperature Tower</h2>
            <span class="text-xs font-mono text-slate-300">Slide 05 / 09</span>
        </div>
        <div class="p-6 sm:p-8 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
            <div class="lg:col-span-7">
                <ul class="list-disc pl-5 space-y-3 text-base sm:text-lg text-slate-800 leading-relaxed">
                    <li>Different brands and colors of plastic melt best at different temperatures.</li>
                    <li>A temperature tower prints several stacked sections, changing the nozzle heat at each level.</li>
                    <li><strong>What to look for:</strong> The section with the smoothest walls and cleanest bridges shows your ideal printing temperature.</li>
                </ul>
            </div>
            <div class="lg:col-span-5 flex justify-center">
                <img src="assets/images/lessons/module-07/page5_lcd_ready.png" alt="Ender-3 LCD Temperature Readout" class="max-h-64 w-auto object-contain drop-shadow-md">
            </div>
        </div>
    </div>

    <!-- Slide 6 -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">The Stringing &amp; Retraction Test</h2>
            <span class="text-xs font-mono text-slate-300">Slide 06 / 09</span>
        </div>
        <div class="p-6 sm:p-8">
            <ul class="list-disc pl-5 space-y-3 text-base sm:text-lg text-slate-800 leading-relaxed">
                <li>Tests how well the extruder motor pulls plastic back when moving across empty spaces.</li>
                <li>Usually looks like two thin pillars standing side by side.</li>
                <li><strong>What to look for:</strong> Clean air between the pillars, with no thin "spiderwebs" of melted plastic stretching across.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 7 -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Overhang &amp; Bridging Tests</h2>
            <span class="text-xs font-mono text-slate-300">Slide 07 / 09</span>
        </div>
        <div class="p-6 sm:p-8">
            <ul class="list-disc pl-5 space-y-3 text-base sm:text-lg text-slate-800 leading-relaxed">
                <li><strong>Overhangs:</strong> Printing angled walls that lean outward into mid-air.</li>
                <li><strong>Bridging:</strong> Stretching melted plastic across a flat gap between two pillars without support.</li>
                <li><strong>What to look for:</strong> Smooth undersides without drooping or sagging plastic loops.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 8 -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Quick Troubleshooting Guide</h2>
            <span class="text-xs font-mono text-slate-300">Slide 08 / 09</span>
        </div>
        <div class="p-6 sm:p-8">
            <ul class="list-disc pl-5 space-y-3 text-base sm:text-lg text-slate-800 leading-relaxed">
                <li><strong>Print won''t stick to the bed?</strong> &rarr; Re-level the bed and clean the surface.</li>
                <li><strong>Cobwebs between parts?</strong> &rarr; Increase retraction distance or slightly lower nozzle heat.</li>
                <li><strong>Layers look messy or droopy?</strong> &rarr; Turn up the cooling fan speed or slow down the print speed.</li>
            </ul>
        </div>
    </div>

    <!-- Slide 9 -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black tracking-tight text-[#FFD700]" style="color: #FFD700;">Summary</h2>
            <span class="text-xs font-mono text-slate-300">Slide 09 / 09</span>
        </div>
        <div class="p-6 sm:p-8">
            <ul class="list-disc pl-5 space-y-3 text-base sm:text-lg text-slate-800 leading-relaxed">
                <li>Always run a quick test print when changing filament rolls or moving your printer.</li>
                <li>Start simple: check <strong>Bed Leveling</strong> first, then <strong>Temperature</strong>, then <strong>Benchmarks</strong>.</li>
                <li>A 20-minute test print today saves hours of frustration tomorrow!</li>
            </ul>
        </div>
    </div>
</div>', 30, 1),

(8, 8, 1, 'Compiling the Creality Ender-3 Pro User Manual', 'creating-the-user-manual', 'Structuring operator SOPs, 4-corner bed leveling instructions, and troubleshooting charts.', 
'<div class="space-y-8 not-prose">
    <!-- Top Banner with Download User Manual PDF Button (Only for this manual) -->
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 p-6 rounded-2xl bg-[#0A2540] text-white border border-slate-800 shadow-lg">
        <div>
            <div class="text-xs font-mono text-amber-400 uppercase tracking-wider">CREALITY ENDER-3 PRO FUSED DEPOSITION MODELING (FDM) 3D PRINTER</div>
            <div class="text-xl sm:text-2xl font-black tracking-tight mt-1 text-[#FFD700]" style="color: #FFD700;">USER MANUAL — Complete Reference Guide</div>
        </div>
        <a href="assets/downloads/Creality_Ender_3_Pro_User_Manual.pdf"
           download="Creality_Ender_3_Pro_User_Manual.pdf"
           class="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl bg-blue-600 hover:bg-blue-500 text-white font-bold text-xs sm:text-sm shadow-md transition shrink-0">
            <i class="fas fa-file-pdf"></i>
            <span>Download User Manual (PDF)</span>
        </a>
    </div>

    <!-- Page 2: Table of Contents -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">TABLE OF CONTENTS</h2>
            <span class="text-xs font-mono text-slate-300">Page 1</span>
        </div>
        <div class="p-6 sm:p-8">
            <ol class="space-y-2.5 text-sm sm:text-base text-slate-800 font-medium">
                <li class="flex items-center justify-between border-b border-dotted border-slate-300 pb-1.5"><span>1. INTRODUCTION &amp; PROJECT PURPOSE</span><span class="font-mono text-slate-500">2</span></li>
                <li class="flex items-center justify-between border-b border-dotted border-slate-300 pb-1.5"><span>2. KEY FEATURES OF THE ENDER-3 PRO</span><span class="font-mono text-slate-500">2</span></li>
                <li class="flex items-center justify-between border-b border-dotted border-slate-300 pb-1.5"><span>3. TECHNICAL SPECIFICATION</span><span class="font-mono text-slate-500">3</span></li>
                <li class="flex items-center justify-between border-b border-dotted border-slate-300 pb-1.5"><span>4. PRODUCT OVERVIEW &amp; KEY COMPONENTS</span><span class="font-mono text-slate-500">5</span></li>
                <li class="flex items-center justify-between border-b border-dotted border-slate-300 pb-1.5"><span>5. SAFETY GUIDELINES</span><span class="font-mono text-slate-500">6</span></li>
                <li class="flex items-center justify-between border-b border-dotted border-slate-300 pb-1.5"><span>6. 3D MODELING TO PRINTING WORKFLOW</span><span class="font-mono text-slate-500">7</span></li>
                <li class="flex items-center justify-between border-b border-dotted border-slate-300 pb-1.5"><span>7. SETUP, BED LEVELING &amp; CALIBRATION</span><span class="font-mono text-slate-500">8</span></li>
                <li class="flex items-center justify-between pb-1"><span>8. TROUBLESHOOTING &amp; ROUTINE MAINTENANCE</span><span class="font-mono text-slate-500">10</span></li>
            </ol>
        </div>
    </div>

    <!-- Section 1 & 2 (Pages 3 - 4) -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">1. INTRODUCTION &amp; PROJECT PURPOSE</h2>
            <span class="text-xs font-mono text-slate-300">Page 2</span>
        </div>
        <div class="p-6 sm:p-8 space-y-6">
            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-center">
                <div class="lg:col-span-7 space-y-4 text-sm sm:text-base text-slate-700 leading-relaxed">
                    <p>Welcome to your hands-on 3D printing manual. This manual is tailored to the <strong>Creality Ender-3 Pro</strong> acquired for our project.</p>
                    <p>Rather than treating the printer solely as a production line, this project uses the Ender-3 Pro as a practical learning platform to build capability across three core areas:</p>
                    <ul class="list-disc pl-5 space-y-2.5">
                        <li><strong>3D Modeling:</strong> Translating ideas and measurements into clean, printable digital models (CAD/mesh design, wall thickness, overhangs, and tolerances).</li>
                        <li><strong>3D Printing Operation:</strong> Slicing models into G-code, configuring print parameters, and producing reliable physical parts.</li>
                        <li><strong>3D Printer Knowledge:</strong> Understanding how FDM mechanics, motion systems, heating elements, firmware, and calibration work together and how to diagnose issues when something goes wrong.</li>
                    </ul>
                </div>
                <div class="lg:col-span-5 text-center space-y-2">
                    <img src="assets/images/lessons/module-08-manual/fig1_overview.png" alt="Figure 1: Overview of 3D printer" class="max-h-80 w-auto mx-auto object-contain">
                    <div class="text-xs italic font-bold text-slate-700">Figure 1: Overview of 3D printer</div>
                </div>
            </div>
        </div>
    </div>

    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">2. KEY FEATURES OF THE ENDER-3 PRO</h2>
            <span class="text-xs font-mono text-slate-300">Pages 2 – 3</span>
        </div>
        <div class="p-6 sm:p-8">
            <ul class="list-disc pl-5 space-y-3 text-sm sm:text-base text-slate-700 leading-relaxed">
                <li><strong>Practical Build Volume:</strong> <strong>220 &times; 220 &times; 250 mm</strong> build volume suitable for prototypes, educational models, enclosures, and test pieces.</li>
                <li><strong>Layer Resolution:</strong> Supports layer heights typically from <strong>0.1 mm to 0.4 mm</strong>, letting you balance fine surface detail against faster print times.</li>
                <li><strong>Removable Magnetic Build Surface:</strong> Flexible C-MAG magnetic print surface helps parts adhere during printing and makes part removal easier once cooled.</li>
                <li><strong>Sturdy V-Slot Aluminum Frame:</strong> 40&times;40 mm Y-axis extrusion and V-wheel motion system provide solid stability for learning motion mechanics and print tuning.</li>
                <li><strong>Heated Build Plate:</strong> Reaches up to <strong>100–110 &deg;C</strong> to improve first-layer adhesion and support materials beyond basic PLA (such as PETG, with appropriate care).</li>
                <li><strong>Power Loss Recovery:</strong> Allows resuming a print after an unexpected power interruption (subject to firmware/SD print state).</li>
                <li><strong>Open-Source Ecosystem:</strong> Runs Marlin-based firmware and works with widely used slicers such as UltiMaker Cura, PrusaSlicer, and Creality Slicer.</li>
                <li><strong>Offline &amp; Connected Printing:</strong> Prints directly from a microSD/TF card or via USB connection to a computer.</li>
            </ul>
        </div>
    </div>

    <!-- Section 3: Technical Specification + Figure 2 -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">3. TECHNICAL SPECIFICATION</h2>
            <span class="text-xs font-mono text-slate-300">Pages 3 – 4</span>
        </div>
        <div class="p-6 sm:p-8 space-y-8">
            <div class="overflow-x-auto rounded-2xl border border-slate-300">
                <table class="w-full text-left border-collapse text-xs sm:text-sm">
                    <thead>
                        <tr class="bg-slate-100 text-slate-900 border-b border-slate-300">
                            <th class="py-3 px-4 font-bold border-r border-slate-300">S/No</th>
                            <th class="py-3 px-4 font-bold border-r border-slate-300">Parameter / Module</th>
                            <th class="py-3 px-4 font-bold">Specification</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-200 text-slate-800">
                        <tr><td class="py-2.5 px-4 font-mono border-r border-slate-200">1</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Printer Model</td><td class="py-2.5 px-4">Creality Ender-3 Pro</td></tr>
                        <tr class="bg-slate-50/70"><td class="py-2.5 px-4 font-mono border-r border-slate-200">2</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Printing Technology</td><td class="py-2.5 px-4">Fused Deposition Modeling (FDM)</td></tr>
                        <tr><td class="py-2.5 px-4 font-mono border-r border-slate-200">3</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Build Volume</td><td class="py-2.5 px-4">220 &times; 220 &times; 250 mm</td></tr>
                        <tr class="bg-slate-50/70"><td class="py-2.5 px-4 font-mono border-r border-slate-200">4</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Layer Resolution</td><td class="py-2.5 px-4">0.1 mm – 0.4 mm (typical positioning precision &plusmn;0.1 mm)</td></tr>
                        <tr><td class="py-2.5 px-4 font-mono border-r border-slate-200">5</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Standard Nozzle Diameter</td><td class="py-2.5 px-4">0.4 mm (MK-style brass nozzle; interchangeable sizes available)</td></tr>
                        <tr class="bg-slate-50/70"><td class="py-2.5 px-4 font-mono border-r border-slate-200">6</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Filament Diameter</td><td class="py-2.5 px-4">1.75 mm</td></tr>
                        <tr><td class="py-2.5 px-4 font-mono border-r border-slate-200">7</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Supported Filaments</td><td class="py-2.5 px-4">Primary focus: PLA; also, PETG and (with care/tuning) TPU or ABS</td></tr>
                        <tr class="bg-slate-50/70"><td class="py-2.5 px-4 font-mono border-r border-slate-200">8</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Max Hot end Temperature</td><td class="py-2.5 px-4">Up to ~250–260 &deg;C (model/firmware dependent; stay within safe material limits)</td></tr>
                        <tr><td class="py-2.5 px-4 font-mono border-r border-slate-200">9</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Max Heated Bed Temperature</td><td class="py-2.5 px-4">Up to 100–110 &deg;C</td></tr>
                        <tr class="bg-slate-50/70"><td class="py-2.5 px-4 font-mono border-r border-slate-200">10</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Power Supply</td><td class="py-2.5 px-4">24V DC output (rated around 270W–350W depending on PSU revision); AC input selectable (e.g., 230V/115V, 50/60Hz)</td></tr>
                        <tr><td class="py-2.5 px-4 font-mono border-r border-slate-200">11</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Frame &amp; Motion System</td><td class="py-2.5 px-4">Aluminum extrusion frame with V-slot rollers and belt-driven X/Y/Z axes</td></tr>
                        <tr class="bg-slate-50/70"><td class="py-2.5 px-4 font-mono border-r border-slate-200">12</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Connectivity &amp; Media</td><td class="py-2.5 px-4">microSD/TF card (offline) and USB port</td></tr>
                        <tr><td class="py-2.5 px-4 font-mono border-r border-slate-200">13</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Supported Model / Print Formats</td><td class="py-2.5 px-4">STL, OBJ, AMF (in slicer) &rarr; G-code (.gcode) for printing</td></tr>
                        <tr class="bg-slate-50/70"><td class="py-2.5 px-4 font-mono border-r border-slate-200">14</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Slicing Software</td><td class="py-2.5 px-4">UltiMaker Cura, PrusaSlicer, Creality Slicer, etc.</td></tr>
                        <tr><td class="py-2.5 px-4 font-mono border-r border-slate-200">15</td><td class="py-2.5 px-4 font-semibold border-r border-slate-200">Firmware</td><td class="py-2.5 px-4">Marlin-based firmware</td></tr>
                    </tbody>
                </table>
                <div class="text-center text-xs italic font-bold text-slate-700 py-2 bg-slate-50 border-t border-slate-200">Table 1: Specification of the Product</div>
            </div>

            <div class="text-center space-y-2">
                <img src="assets/images/lessons/module-08-manual/obj60_1105x960.jpg" alt="Figure 2: Key Component of the printer" class="max-h-[440px] w-auto mx-auto rounded-2xl border border-slate-200 shadow-sm">
                <div class="text-xs italic font-bold text-slate-700">Figure 2: Key Component of the printer</div>
            </div>
        </div>
    </div>

    <!-- Section 4: Product Overview & Key Components (Page 6) -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">4. PRODUCT OVERVIEW &amp; KEY COMPONENTS</h2>
            <span class="text-xs font-mono text-slate-300">Page 5</span>
        </div>
        <div class="p-6 sm:p-8 space-y-6">
            <p class="text-sm sm:text-base text-slate-700">Understanding each sub-assembly makes operation, calibration, and troubleshooting much easier:</p>
            <ul class="list-disc pl-5 space-y-2.5 text-sm sm:text-base text-slate-700 leading-relaxed">
                <li><strong>Gantry &amp; Frame:</strong> Vertical aluminum extrusions supporting the X-axis carriage and Z-axis lead screw.</li>
                <li><strong>Print Head (Hotend Assembly):</strong> Contains the cooling fan (heat-break cooling), heat sink, heater block, thermistor, part-cooling fan, and brass nozzle.</li>
                <li><strong>Extruder Assembly:</strong> Mounted on the X-gantry/frame side with a drive gear and tension arm that pushes 1.75 mm filament through the Bowden tube toward the hotend.</li>
                <li><strong>Heated Bed &amp; Magnetic Build Surface:</strong> Moves along the Y-axis; leveled via four corner thumbwheels/springs and topped with a removable magnetic sheet.</li>
                <li><strong>Control Box &amp; Rotary Knob Display:</strong> Houses the mainboard and provides menus for motion (Auto Home, Move Axis, Disable Steppers), temperature control, and printing from the TF/SD card.</li>
                <li><strong>Power Supply Unit (PSU):</strong> Converts mains AC power to 24V DC. <strong>Always verify the mains voltage selector switch matches your local wall voltage before powering on.</strong></li>
            </ul>
            <div class="grid grid-cols-1 md:grid-cols-12 gap-6 items-center pt-2">
                <div class="md:col-span-5 text-center space-y-2 bg-slate-50 rounded-2xl p-4 border border-slate-200">
                    <div class="flex items-center justify-center gap-4">
                        <img src="assets/images/lessons/module-08-manual/fig3_printer_side.png" alt="Printer Heated Bed Location" class="h-44 w-auto object-contain">
                        <div class="p-2 rounded-full border-4 border-rose-600 bg-white shadow-sm">
                            <img src="assets/images/lessons/module-08-manual/obj64_97x89.jpg" alt="Heated Bed Detail" class="w-20 h-20 rounded-full object-cover">
                        </div>
                    </div>
                    <div class="text-xs italic font-bold text-slate-700">Figure 3: Heated Bed</div>
                </div>
                <div class="md:col-span-7 text-center space-y-2">
                    <img src="assets/images/lessons/module-08-manual/obj67_732x487.jpg" alt="Figure 4: Axis movement of the printer" class="max-h-64 w-auto mx-auto rounded-2xl border border-slate-200 shadow-sm">
                    <div class="text-xs italic font-bold text-slate-700">Figure 4: Axis movement of the printer</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Section 5: Safety Guidelines (Page 7) -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">5. SAFETY GUIDELINES</h2>
            <span class="text-xs font-mono text-slate-300">Page 6</span>
        </div>
        <div class="p-6 sm:p-8 space-y-6">
            <ul class="list-disc pl-5 space-y-2.5 text-sm sm:text-base text-slate-700 leading-relaxed">
                <li><strong>Mains Voltage Check:</strong> Before plugging in the power cord, verify the PSU voltage switch is set correctly for your local power supply (e.g., 230V vs. 115V) and use a grounded outlet/surge protector.</li>
                <li><strong>Hot Surfaces:</strong> The nozzle and heated bed reach temperatures capable of causing severe burns. Never touch them while heating or printing, and allow them to cool before handling parts or tools.</li>
                <li><strong>Moving Parts:</strong> Keep fingers, loose clothing, hair, and cables clear of moving belts, pulleys, lead screws, and the print bed.</li>
                <li><strong>Active Supervision &amp; Fire Safety:</strong> Do not leave prints unattended for long periods—especially first layers or new calibration runs. Keep the workspace clear of flammable items, ensure thermal runaway protection is active in firmware, and keep a smoke detector/fire extinguisher nearby.</li>
                <li><strong>Workspace &amp; Filament Care:</strong> Place the printer on a sturdy, level surface in a well-ventilated area. Store spools (especially moisture-sensitive filaments) in a dry place or sealed bag with desiccant.</li>
            </ul>
            <div class="text-center space-y-2">
                <img src="assets/images/lessons/module-08-manual/obj71_1033x492.jpg" alt="Figure 5: Safety guidelines" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                <div class="text-xs italic font-bold text-slate-700">Figure 5: Safety guidelines</div>
            </div>
        </div>
    </div>

    <!-- Section 6: 3D Modeling to Printing Workflow (Page 8) -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">6. 3D MODELING TO PRINTING WORKFLOW</h2>
            <span class="text-xs font-mono text-slate-300">Page 7</span>
        </div>
        <div class="p-6 sm:p-8 space-y-6">
            <p class="text-sm sm:text-base text-slate-700">Because this project focuses on <strong>3D modeling, printing, and printer knowledge</strong>, follow this end-to-end workflow for each model you create or test:</p>
            <ol class="list-decimal pl-5 space-y-2.5 text-sm sm:text-base text-slate-700 leading-relaxed">
                <li><strong>3D Modeling (CAD / Mesh Design):</strong> Design your part in your chosen 3D modeling software. Keep FDM constraints in mind such as minimum wall thickness, overhangs (typically &gt;45&deg; may need support), and clearance/tolerances for fitting parts together.</li>
                <li><strong>Exporting the Mesh:</strong> Export the completed 3D model as an <strong>STL</strong> or <strong>OBJ</strong> file (using millimeters as the unit).</li>
            </ol>
            <div class="space-y-2">
                <p class="text-sm sm:text-base text-slate-800"><strong>Slicing (G-code Generation):</strong> Import the mesh into your slicer (such as Cura or PrusaSlicer, Repetier-Host)</p>
                <ol class="list-decimal pl-5 space-y-2.5 text-sm sm:text-base text-slate-700 leading-relaxed">
                    <li>Select the <strong>Ender-3 Pro</strong> profile, orient the part for strength and minimal supports, choose layer height, infill percentage/pattern, and temperatures, then slice and export the <strong>.gcode</strong> file.</li>
                    <li><strong>Transfer &amp; Print:</strong> Save the .gcode file to the TF/SD card (or send via supported host/USB), verify bed readiness, start the print, and observe the first layer.</li>
                    <li><strong>Post-Processing &amp; Learning Review:</strong> Remove the cooled part, clean up brim/supports if used, measure dimensions with calipers if needed, and log what worked well or what to adjust in the next model iteration.</li>
                </ol>
            </div>
            <div class="text-center space-y-2">
                <img src="assets/images/lessons/module-08-manual/obj77_1091x474.jpg" alt="Figure 6: Printing operational workflow" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                <div class="text-xs italic font-bold text-slate-700">Figure 6: Printing operational workflow</div>
            </div>
        </div>
    </div>

    <!-- Section 7: Setup, Bed Leveling & Calibration (Pages 9 - 10) -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">7. SETUP, BED LEVELING &amp; CALIBRATION</h2>
            <span class="text-xs font-mono text-slate-300">Pages 8 – 9</span>
        </div>
        <div class="p-6 sm:p-8 space-y-8">
            <!-- 7.1 -->
            <div class="space-y-4">
                <h3 class="text-base sm:text-lg font-bold text-slate-900">7.1 Loading Filament</h3>
                <ul class="list-disc pl-5 space-y-2 text-sm sm:text-base text-slate-700 leading-relaxed">
                    <li>Cut the end of a fresh filament strand cleanly at roughly a <strong>45&deg; angle</strong> to help it feed smoothly.</li>
                    <li>Mount the spool on the spool holder so filament unwinds smoothly without tangling.</li>
                    <li>Preheat the hotend to the target temperature for your filament (for example, around <strong>200 &deg;C</strong> for PLA).</li>
                    <li>Squeeze the extruder lever, feed the filament past the drive gear into the Bowden tube, and push gently until you feel slight resistance at the hotend.</li>
                    <li>Use the control menu to extrude a small amount (e.g., 10–20 mm) and confirm steady flow from the nozzle.</li>
                </ul>
                <div class="text-center space-y-2">
                    <img src="assets/images/lessons/module-08-manual/obj79_1246x650.jpg" alt="Figure 7: Filament loading process" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                    <div class="text-xs italic font-bold text-slate-700">Figure 7: Filament loading process</div>
                </div>
            </div>

            <!-- 7.2 -->
            <div class="space-y-4 pt-4 border-t border-slate-200">
                <h3 class="text-base sm:text-lg font-bold text-slate-900">7.2 Manual Bed Levelling (Tramming)</h3>
                <ul class="list-disc pl-5 space-y-2 text-sm sm:text-base text-slate-700 leading-relaxed">
                    <li>A level bed is essential for first-layer adhesion and accurate prints:</li>
                    <li>Ensure the build surface is clean and free of debris.</li>
                    <li>Select <strong>Auto Home</strong> on the control screen so the nozzle moves to its home reference position.</li>
                    <li>Use <strong>Disable Steppers</strong> (or move axis controls carefully) so you can position the print head and bed smoothly.</li>
                    <li>Place a standard sheet of <strong>A4/printer paper</strong> between the nozzle and the bed at one corner.</li>
                    <li>Turn that corner''s leveling wheel until the nozzle lightly touches the paper—you should feel gentle, consistent friction when sliding the paper back and forth without tearing or binding.</li>
                    <li>Repeat at all four corners and go around a second time because adjusting one corner slightly affects adjacent corners.</li>
                </ul>
                <div class="text-center space-y-2">
                    <img src="assets/images/lessons/module-08-manual/obj81_1290x636.jpg" alt="Figure 8: Bed leveling process" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                    <div class="text-xs italic font-bold text-slate-700">Figure 8: Bed leveling process</div>
                </div>
            </div>

            <!-- 7.3 -->
            <div class="space-y-4 pt-4 border-t border-slate-200">
                <h3 class="text-base sm:text-lg font-bold text-slate-900">7.3 First Layer &amp; Calibration Tests</h3>
                <ul class="list-disc pl-5 space-y-2 text-sm sm:text-base text-slate-700 leading-relaxed">
                    <li><strong>First Layer Check:</strong> Print a simple first-layer test or calibration cube. Adjacent lines should bond cleanly into a smooth sheet without gaps or severe nozzle scraping.</li>
                    <li><strong>Helpful Learning Calibrations:</strong> As you build deeper printer knowledge, run small test prints for <strong>temperature</strong> (temperature tower), <strong>extrusion steps/mm</strong> (measuring commanded vs. actual filament fed), <strong>flow rate</strong>, and <strong>retraction</strong> (to reduce stringing).</li>
                </ul>
                <div class="text-center space-y-2">
                    <img src="assets/images/lessons/module-08-manual/obj82_1248x601.jpg" alt="Figure 9: Bed calibration" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                    <div class="text-xs italic font-bold text-slate-700">Figure 9: Bed calibration</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Section 8: Troubleshooting & Routine Maintenance (Page 11) -->
    <div class="rounded-3xl border border-slate-200 bg-white overflow-hidden shadow-sm">
        <div class="bg-[#0A2540] text-white px-6 py-3 flex items-center justify-between">
            <h2 class="text-base sm:text-lg font-black uppercase tracking-tight text-[#FFD700]" style="color: #FFD700;">8. TROUBLESHOOTING &amp; ROUTINE MAINTENANCE</h2>
            <span class="text-xs font-mono text-slate-300">Page 10</span>
        </div>
        <div class="p-6 sm:p-8 space-y-8">
            <div class="space-y-4">
                <h3 class="text-base sm:text-lg font-bold text-slate-900">8.1 Common Issues &amp; Fixes</h3>
                <ul class="list-disc pl-5 space-y-2.5 text-sm sm:text-base text-slate-700 leading-relaxed">
                    <li><strong>Poor First-Layer Adhesion / Warping:</strong> Re-level the bed, clean the print surface (avoid fingerprints/oil), check bed and nozzle temperatures, and add a brim or skirt in the slicer if needed.</li>
                    <li><strong>Under-Extrusion or Clogged Nozzle:</strong> Check for filament tangles, verify extruder gear grip/tension, check for heat creep/clogging, clean or replace the nozzle when cooled/heated safely, and confirm filament diameter is set to <strong>1.75 mm</strong> in the slicer.</li>
                    <li><strong>Stringing or Blobs:</strong> Tune retraction distance/speed and print temperature, and keep filament dry.</li>
                    <li><strong>Layer Shifting:</strong> Check that X and Y belts have firm, proper tension (not overly tight or slack), pulleys are secure on motor shafts, and print speeds/accelerations match the Ender-3 Pro''s capabilities.</li>
                    <li><strong>Heating Errors / Not Reaching Temperature:</strong> Inspect power/thermistor/heater connections, confirm target temperatures in the slicer/firmware, and stop use immediately if any wiring smells hot or looks damaged.</li>
                </ul>
                <div class="text-center space-y-2">
                    <img src="assets/images/lessons/module-08-manual/obj84_1255x597.jpg" alt="Figure 10: Troubleshoot process" class="w-full rounded-2xl border border-slate-200 shadow-sm">
                    <div class="text-xs italic font-bold text-slate-700">Figure 10: Troubleshoot process</div>
                </div>
            </div>

            <div class="space-y-4 pt-4 border-t border-slate-200">
                <h3 class="text-base sm:text-lg font-bold text-slate-900">8.2 Routine Maintenance Checklist</h3>
                <ul class="list-disc pl-5 space-y-2.5 text-sm sm:text-base text-slate-700 leading-relaxed">
                    <li><strong>Before Every Print:</strong> Wipe dust/residue off the build plate and verify no leftover plastic is stuck to the nozzle tip.</li>
                    <li><strong>Weekly / Every Few Prints:</strong> Check belt tension, inspect V-rollers for dust/wear, and clear debris around the extruder gear and fans.</li>
                    <li><strong>Periodically:</strong> Inspect lead screw cleanliness/lubrication, check cable strain relief, and verify firmware/slicer profiles stay backed up.</li>
                </ul>
            </div>
        </div>
    </div>
</div>', 25, 1),

(9, 9, 1, 'Developing & Hosting the Project Web Portal', 'developing-hosting-project-website', 'Building and deploying the PHP/MySQL training portal with interactive tools and documentation.', 
'<p>Architecting the web application, database schema, interactive slicing &amp; checklist tools, and hosting on an Apache/MySQL server environment.</p>', 35, 1);

-- 6. Printer Components Database
INSERT INTO printer_components (id, category, name, slug, subtitle, working_principle, function_description, technical_specs, common_problems, maintenance_tips, safety_notes, image_url, sort_order, is_featured) VALUES
(1, 'Extrusion System', 'MK8 Hotend Assembly (255°C PTFE-Lined)', 'hotend-assembly', 'Ender-3 Pro thermal melting chamber & 0.4mm brass nozzle', 
'Conducts thermal energy from a 24V 40W ceramic cartridge heater into an aluminum MK8 heater block with NTC 100K thermistor feedback, melting 1.75mm filament cleanly.',
'Maintains a controlled melt zone while the 4010 axial heatsink fan isolates the upper cold zone to prevent premature filament softening.',
'<ul><li>Heater Cartridge: 24V 40W Ceramic</li><li>Thermistor: NTC 100K 3950</li><li>Nozzle: 0.4mm Brass M6 MK8</li><li>Max Temperature: 255°C (PTFE-Lined Throat)</li><li>Cooling: Dual 4010 Fans (Heatsink + Part Duct)</li></ul>',
'<ul><li>Bowden gap clog if PTFE tube backs out of coupler</li><li>Heat creep if 4010 heatsink fan slows down</li><li>Filament leakage around nozzle threads from cold tightening</li></ul>',
'<ul><li>Always tighten/swap MK8 nozzles hot at 235°C</li><li>Cut PTFE tube completely square when re-seating against nozzle</li><li>Inspect silicone heat sock for wear</li></ul>',
'Hotend reaches 255°C. Never touch bare metal when powered. Allow 15 minutes cool-down before servicing.',
'assets/images/components/ender3-hotend.jpg', 1, 1),

(2, 'Mechanical', 'NEMA 17 Stepper Motors (42-34 & 42-40)', 'nema-17-stepper-motors', 'Precision 1.8° brushless positioning actuators', 
'Converts electrical step/dir pulse trains from the V4.2.2 board into discrete 1.8° angular shaft rotations for X, Y, Z, and E axes.',
'Drives the GT2 timing belts (X/Y), T8 Z-axis lead screw, and MK8 extruder gear with repeatable ±0.10mm positional accuracy.',
'<ul><li>Step Angle: 1.8° (200 full steps/rev)</li><li>Axis Motors: 3× Creality 42-34 (X, Y, Z)</li><li>Extruder Motor: 1× Creality 42-40 High-Torque</li><li>Pulley: 20-Tooth GT2 Aluminum</li><li>Connectors: 4-Pin JST-XH</li></ul>',
'<ul><li>Skipped steps due to over-tight eccentric nuts or belt slip</li><li>Loose GT2 pulley grub screws on X/Y motor shafts</li><li>Disconnected 4-pin JST plug during gantry travel</li></ul>',
'<ul><li>Verify GT2 pulley set screws sit firmly on the D-flat shaft</li><li>Keep motor casing temperatures below 65°C</li><li>Ensure endstop microswitches click cleanly during G28 homing</li></ul>',
'Motors can warm up to 60°C during long prints. Avoid touching motor casings during operation.',
'assets/images/components/ender3-stepper.jpg', 2, 1),

(3, 'Electronics & Power', 'Creality V4.2.2 32-Bit Board & MeanWell 350W PSU', '32bit-control-board', 'STM32 32-bit motion controller & UL-certified 24V PSU', 
'Executes Marlin 2.0/2.1 G-code motion planning on an STM32F103RET6 32-bit ARM processor powered by the Ender-3 Pro MeanWell LRS-350-24 (24V 350W) power supply.',
'Controls stepper motion, closed-loop PID heater MOSFETs, 12864 monochrome LCD rotary menu, MicroSD printing, and Thermal Runaway Protection.',
'<ul><li>Mainboard: Creality V4.2.2 32-Bit (STM32F103RET6)</li><li>PSU: MeanWell LRS-350-24 (24V DC / 350W / 14.6A)</li><li>Display: 12864 LCD Screen + Rotary Encoder</li><li>Safety: Marlin Thermal Runaway Protection &amp; Power-Loss Resume</li><li>Input: MicroSD Card &amp; Mini-USB</li></ul>',
'<ul><li>PSU voltage selector switch set wrong (115V vs 230V)</li><li>Loose high-current screw terminals on heated bed lines</li><li>Corrupted MicroSD filenames preventing print start</li></ul>',
'<ul><li>Verify PSU AC switch matches 230V mains before power-on</li><li>Check green screw terminals and XT60 bed plug periodically</li><li>Keep electronics enclosure cooling fan clean of dust</li></ul>',
'Disconnect AC mains power before opening the Ender-3 Pro electronics box or MeanWell PSU cover.',
'assets/images/components/ender3-mainboard.jpg', 3, 1),

(4, 'Thermal & Heated Bed', 'Magnetic C-MAG Build Plate & 24V Heated Bed', 'heated-build-platform', '235×235mm flexible magnetic bed & 4-corner manual leveling', 
'Heats a 24V 220W aluminum PCB plate evenly while the removable magnetic C-MAG surface holds the first layer flat and flexes off effortlessly once cooled.',
'Provides 220×220mm printable area with 4 large rotary leveling knobs and compression springs for fast paper-test bed tramming.',
'<ul><li>Printable Area: 220 × 220 mm (235 × 235 mm Plate)</li><li>Power Rating: 24V DC / 220W Aluminum PCB</li><li>Surface: Removable Magnetic C-MAG Textured Sheet</li><li>Max Temp: 110°C (Keep C-MAG ≤ 80°C for magnet longevity)</li><li>Heating Time: 25°C to 60°C in ~2.5 minutes</li></ul>',
'<ul><li>Adhesion loss from skin oils on C-MAG sheet</li><li>Leveling drift from weak stock springs</li><li>C-MAG demagnetization if operated repeatedly above 85°C</li></ul>',
'<ul><li>Clean C-MAG surface with 99% IPA before every print</li><li>Perform 4-corner manual paper leveling at 60°C bed temp</li><li>Upgrade to yellow die springs for longer leveling stability</li></ul>',
'Heated bed reaches up to 110°C. Allow bed to cool below 35°C before removing C-MAG sheet.',
'assets/images/components/ender3-heatbed.jpg', 4, 1),

(5, 'Mechanical', '40×40 Y-Axis V-Slot Frame & T8 Z-Axis Lead Screw', 'dual-z-axis-leadscrew', 'Rigid Ender-3 Pro Y-rail chassis & vertical Z drive', 
'Upgraded 40×40mm Y-axis V-slot aluminum extrusion eliminates bed wobble while POM V-slot roller wheels and a single T8×8 lead screw guide smooth XZ motion.',
'Maintains orthogonal rigidity across the Ender-3 Pro gantry and translates Z-motor rotation into 0.10mm–0.28mm layer steps.',
'<ul><li>Y-Axis Base Rail: 40 × 40 mm V-Slot Extrusion (Pro Upgrade)</li><li>Gantry Extrusions: 20 × 40 mm Aluminum Profiles</li><li>Z Lead Screw: Single T8 × 8 (2mm pitch, 8mm lead)</li><li>Rollers: POM V-Wheels with Eccentric Spacer Nuts</li></ul>',
'<ul><li>Y-bed or X-gantry play from loose eccentric nuts</li><li>Z-binding caused by over-tightened brass lead screw nut</li><li>Layer shifts from slack X or Y GT2 timing belts</li></ul>',
'<ul><li>Tune eccentric nuts so wheels turn with finger resistance and zero wobble</li><li>Clean T8 lead screw and lubricate lightly with PTFE dry lube</li><li>Keep Z-axis brass nut screws 1/4 turn loose for self-alignment</li></ul>',
'Keep fingers clear of V-slot roller tracks and T8 lead screw during G28 auto-homing.',
'assets/images/components/ender3-frame-z.jpg', 5, 1),

(6, 'Extrusion System', 'MK8 Bowden Extruder & PTFE Feed Tube', 'direct-drive-extruder', 'Frame-mounted filament drive & lightweight carriage feed', 
'A 42-40 NEMA 17 motor turns a brass hobbed drive gear against a spring-loaded idler bearing, pushing 1.75mm filament through a 4mm OD PTFE Bowden tube to the hotend.',
'Reduces moving X-carriage weight for crisp corners while delivering reliable extrusion with calibrated 93 steps/mm E-steps.',
'<ul><li>Drive Ratio: 1:1 Direct Gear (Default 93 steps/mm)</li><li>Feed Gear: Brass MK8 40-Tooth Hobbed Gear</li><li>Bowden Tube: 4mm OD / 2mm ID PTFE + PC4 Couplers</li><li>Retraction: 5.0 – 6.5 mm @ 45 mm/s (PLA/PETG)</li></ul>',
'<ul><li>Filament slipping or clicking from partial nozzle clog</li><li>PTFE tube shifting inside pneumatic couplers during retraction</li><li>Hairline crack on stock plastic extruder tension arm</li></ul>',
'<ul><li>Lock blue retention clips on both Bowden pneumatic couplers</li><li>Brush brass drive teeth clean every 50 print hours</li><li>Calibrate E-steps (M92 E) via 100mm feed measurement</li></ul>',
'Keep fingers away from MK8 drive gear during filament load/purge operations.',
'assets/images/components/ender3-extruder.jpg', 6, 1);

-- 7. Printing Materials Database
INSERT INTO printing_materials (id, name, slug, code, material_type, description, print_temp_nozzle, print_temp_bed, print_speed, bed_adhesion, cooling_fan, tensile_strength, density, flexural_modulus, pros, cons, applications, storage_notes, safety_notes, sort_order) VALUES
(1, 'Polylactic Acid (PLA)', 'polylactic-acid-pla', 'PLA', 'Biodegradable Thermoplastic Polyester', 
'The premier training and rapid prototyping filament derived from renewable starches. Exceptional ease of printing with virtually zero warping.',
'190 – 215 °C', '45 – 60 °C', '50 – 100 mm/s', 'Smooth PEI, Glass with PVA glue, Painters tape', '100% (Continuous Forced Convection)',
'50 – 65 MPa', '1.24 g/cm³', '3.5 – 3.8 GPa',
'<ul><li>Extremely easy to print with minimal thermal warping</li><li>Crisp feature definition and excellent dimensional accuracy</li><li>Biodegradable and emits non-toxic sweet odor during extrusion</li><li>Low printing energy requirements (no high-temp bed needed)</li></ul>',
'<ul><li>Low heat deflection temperature ($T_g \approx 55^\circ\text{C}$); deforms in hot vehicles</li><li>Brittle under high impact and cyclic shock loads</li><li>Susceptible to UV degradation over long outdoor exposure</li></ul>',
'<ul><li>Educational proof-of-concept models and visual training aids</li><li>Architectural scale models and dimensional fit check gauges</li><li>Non-load-bearing prototype casings and conceptual mockups</li></ul>',
'Store in vacuum-sealed bags with desiccant silica gel. Relative humidity should remain below 20% to prevent brittle filament snapping.',
'Emits minimal lactide vapors. Ensure normal classroom/workshop ambient ventilation.', 1),

(2, 'Polyethylene Terephthalate Glycol (PETG)', 'petg-filament', 'PETG', 'Glycol-Modified Thermoplastic Co-Polyester', 
'Combines the ease of printing of PLA with the functional durability, chemical resistance, and thermal tolerance of ABS.',
'230 – 250 °C', '70 – 85 °C', '40 – 60 mm/s', 'Textured PEI sheet, Kapton tape (Avoid bare smooth glass)', '30 – 50% (Low to Moderate)',
'45 – 55 MPa', '1.27 g/cm³', '2.1 – 2.4 GPa',
'<ul><li>Superior inter-layer bonding strength and high tensile ductility</li><li>Excellent chemical resistance to acids, alkalis, and oils</li><li>Higher thermal resistance ($T_g \approx 80^\circ\text{C}$) than PLA</li><li>Low shrinkage and warping allows printing without enclosed chambers</li></ul>',
'<ul><li>Prone to stringing and oozing; requires meticulous retraction tuning</li><li>Adheres too aggressively to smooth glass, risking surface gouging</li><li>Hygroscopic; absorbs moisture rapidly from ambient air</li></ul>',
'<ul><li>Functional mechanical brackets, drone mounts, and robotic chassis</li><li>Water-resistant liquid containers and fluid conduit prototypes</li><li>Outdoor enclosures exposed to solar radiation and weather</li></ul>',
'Highly hygroscopic. Dry in a filament dehydrator at 65°C for 4–6 hours if popping/hissing noises occur during extrusion.',
'Non-toxic emissions. Ensure standard workshop ventilation.', 2),

(3, 'Acrylonitrile Butadiene Styrene (ABS)', 'abs-filament', 'ABS', 'Impact-Resistant Terpolymer', 
'A true engineering thermoplastic widely used in automotive and industrial housings. Offers outstanding impact resistance, machinability, and post-processing polish.',
'235 – 255 °C', '95 – 110 °C', '40 – 60 mm/s', 'Smooth PEI with ABS Slurry / Dimafix, Kapton Tape', '0% (Disabled completely to prevent cracking)',
'40 – 50 MPa', '1.04 g/cm³', '2.2 – 2.5 GPa',
'<ul><li>High temperature resistance ($T_g \approx 105^\circ\text{C}$)</li><li>High impact toughness and fatigue resistance</li><li>Easily sanded, drilled, tapped, and smoothed using acetone vapor</li><li>Lower density than PLA/PETG, producing lighter components</li></ul>',
'<ul><li>Severe thermal shrinkage (~0.8%) causes severe warping and split layers</li><li>Requires a fully enclosed thermal chamber ($40^\circ\text{C}\text{–}50^\circ\text{C}$)</li><li>Emits pungent styrene fumes during extrusion</li></ul>',
'<ul><li>Under-hood automotive components and drone protective bumpers</li><li>High-temperature electronic enclosures and snap-fit mechanisms</li><li>Tool handles, jigs, fixtures, and end-use mechanical prototypes</li></ul>',
'Store in airtight containers with dry desiccant packs. Pre-dry at 75°C for 4 hours prior to critical structural prints.',
'Emits Styrene vapors (VOCs). Mandates printing inside an enclosure with activated carbon filtration or direct exhaust ventilation.', 3),

(4, 'Thermoplastic Polyurethane (TPU 95A)', 'tpu-flexible-filament', 'TPU', 'Elastomeric Polyurethane Polymer', 
'A flexible, rubber-like filament engineered for extreme impact absorption, vibration dampening, and abrasion resistance.',
'215 – 235 °C', '40 – 60 °C', '20 – 35 mm/s', 'Blue Painters Tape, Textured PEI, Glue Stick barrier', '50 – 100% (High Part Cooling)',
'30 – 40 MPa (Shore 95A)', '1.21 g/cm³', 'Elongation at Break > 450%',
'<ul><li>Exceptional elasticity, shock absorption, and high impact damping</li><li>Outstanding resistance to grease, oils, abrasion, and industrial wear</li><li>Virtually unbreakable along layer lines due to phenomenal layer adhesion</li><li>Remains flexible at sub-zero temperatures</li></ul>',
'<ul><li>Difficult to print on Bowden setups; requires Direct Drive extruder</li><li>Slow print speeds mandatory (20–35 mm/s) to prevent filament buckling</li><li>Retraction must be minimal to avoid gear jamming</li></ul>',
'<ul><li>Vibration isolation mounts for drone avionics and sensitive sensors</li><li>Gaskets, O-rings, protective bumper boots, and flexible duct couplings</li><li>Robotic gripper fingers, ergonomic tool grips, and custom tread wheels</li></ul>',
'Extremely hygroscopic. Moisture creates micro-bubbles and severe stringing. Dry at 55°C for 6 hours before printing.',
'Zero toxic fumes emitted. Safe for open laboratory operation.', 4);

-- 8. Troubleshooting Matrix Database
INSERT INTO troubleshooting_issues (id, category, title, slug, symptom, image_url, severity, likely_causes, inspection_steps, corrective_actions, prevention_guidelines, sort_order) VALUES
(1, 'Adhesion & Warping', '1. Poor Bed Adhesion (First Layer Not Sticking)', 'poor-bed-adhesion-first-layer',
'This is the most common issue encountered in 3D printing.', 'assets/images/troubleshooting/poor-bed-adhesion.jpg', 'High',
'<ul><li>The print bed is not properly leveled (the gap between the nozzle and bed is too wide).</li><li>Dust, debris, or skin oils/fingerprints are on the build surface.</li><li>The bed temperature is too low.</li></ul>',
'',
'<ul><li><strong>Bed Leveling:</strong> Use a standard piece of A4 paper to level all four corners and the center of the bed. Adjust the knobs until you feel slight friction/resistance when sliding the paper under the nozzle.</li><li><strong>Cleaning:</strong> Wipe the bed down with Isopropyl Alcohol (IPA) or wash it with warm soapy water before printing.</li><li><strong>Temperature:</strong> Set the bed temperature to 55°C – 60°C for PLA filament.</li><li><strong>Slicer Settings:</strong> Enable a Brim or Raft in your slicer (such as UltiMaker Cura). If adhesion issues persist, apply a thin layer of standard glue stick to the bed.</li></ul>',
'', 1),

(2, 'Extrusion & Flow', '2. Nozzle Clogging / Under-Extrusion', 'nozzle-clogging-under-extrusion',
'Signs include missing layers, gaps in the print, very thin wispy strands of plastic, or no filament coming out at all.', 'assets/images/troubleshooting/nozzle-clogging.jpg', 'High',
'<ul><li>Burnt or degraded filament stuck inside the hotend.</li><li>A gap between the white Bowden (PTFE) tube and the nozzle inside the hotend (a very common Ender 3 issue).</li><li>A hairline crack underneath the stock black plastic extruder arm (often invisible from the top).</li><li>The nozzle temperature is too low.</li></ul>',
'',
'<ul><li><strong>Clean the Nozzle:</strong> Heat the nozzle to around 200°C and use a 0.4mm acupuncture/cleaning needle to clear debris, or perform a Cold Pull.</li><li><strong>Check the Bowden Tube:</strong> Ensure the end of the PTFE tube is cut completely flat/flush and pushed firmly down against the top of the nozzle inside the hotend.</li><li><strong>Inspect the Extruder Arm:</strong> Disassemble the extruder lever and inspect the underside for cracks. Upgrading to an all-metal extruder is recommended for long-term reliability.</li><li><strong>Temperature:</strong> Keep the nozzle temperature between 200°C – 210°C for PLA.</li></ul>',
'', 2),

(3, 'Adhesion & Warping', '3. Warping / Curling Corners', 'warping-curling-corners',
'The bottom corners of the print lift and curl upward away from the bed mid-print.', 'assets/images/troubleshooting/warping-corners.jpg', 'High',
'<ul><li>Rapid cooling causes the extruded plastic to shrink and pull upward.</li><li>Drafts or cool airflow hitting the printer (from open windows, fans, or A/C vents).</li></ul>',
'',
'<ul><li>Add a Brim in your slicer settings to anchor the corners down.</li><li>Keep the Part Cooling Fan at 0% (Off) for the first 2–3 layers.</li><li>Move the printer away from drafts and direct airflow.</li></ul>',
'', 3),

(4, 'Layer Quality & Surface', '4. Stringing / Oozing', 'stringing-oozing',
'Thin, cobweb-like strands of plastic are left behind as the nozzle travels between different parts of the print.', 'assets/images/troubleshooting/stringing-oozing.jpg', 'Medium',
'<ul><li>Incorrect retraction settings.</li><li>Nozzle temperature is too high.</li><li>The filament has absorbed moisture from the air.</li></ul>',
'',
'<ul><li><strong>Retraction Settings (Bowden setup):</strong> Set Retraction Distance to 5mm – 6.5mm and Retraction Speed to 40mm/s – 45mm/s in your slicer.</li><li><strong>Temperature:</strong> Lower your printing temperature by 5°C – 10°C.</li><li><strong>Dry Your Filament:</strong> If you hear faint popping or crackling sounds while printing, the filament is wet. Dry it using a filament dryer or a low-temperature dehydrator.</li></ul>',
'', 4),

(5, 'Mechanical & Motion', '5. Layer Shifting', 'layer-shifting',
'The print suddenly shifts sideways along the X or Y axis, creating a stair-step misalignment partway through the model.', 'assets/images/troubleshooting/layer-shifting.jpg', 'Critical',
'<ul><li>Loose X-axis or Y-axis belts.</li><li>Loose grub screws on the stepper motor pulleys.</li><li>Print speed or travel acceleration is too high.</li></ul>',
'',
'<ul><li><strong>Tighten Belts:</strong> Tension both the X-axis (print head) and Y-axis (bed) belts until they produce a low, guitar-string-like twang when plucked.</li><li><strong>Print Speed:</strong> Keep standard print speeds around 50mm/s – 60mm/s.</li><li>Check that no cables are snagging on the frame or bed during movement.</li></ul>',
'', 5),

(6, 'Layer Quality & Surface', '6. Z-Banding / Uneven Layer Lines', 'z-banding-uneven-layer-lines',
'The outer walls of the print look wavy, ribbed, or inconsistent rather than smooth.', 'assets/images/troubleshooting/z-banding.jpg', 'Medium',
'<ul><li>Dirt, debris, or slight bending in the Z-axis lead screw.</li><li>Loose or overly tight Eccentric Nuts on the V-slot roller wheels.</li></ul>',
'',
'<ul><li><strong>Adjust Eccentric Nuts:</strong> Check the wheels on the print head carriage, under the bed, and on both sides of the Z-axis gantry. Adjust the eccentric nuts so the wheels have no wobble, yet can still be turned gently by hand.</li><li><strong>Clean the Z-Rod:</strong> Wipe down the Z-axis lead screw thoroughly and apply a light coat of PTFE grease or white lithium grease.</li></ul>',
'', 6),

(7, 'Extrusion & Flow', '7. Brittle Filament (Snapping)', 'brittle-filament-snapping',
'Filament snaps on its own while loaded into the printer or sitting on the spool.', 'assets/images/troubleshooting/brittle-filament.jpg', 'Medium',
'<ul><li>High ambient humidity causes PLA filament to absorb moisture, making it stiff and brittle.</li></ul>',
'',
'<ul><li>Store unused filament spools in an airtight bag or dry box along with several silica gel packets.</li></ul>',
'', 7);

-- 9. 13-Stage Project Development Journey
INSERT INTO project_development_stages (id, stage_number, title, slug, phase_name, summary, detailed_description, key_challenges, solutions_implemented, outcomes, image_url, sort_order) VALUES
(1, 1, 'Stage 01: Concept Generation & Ender-3 Pro Selection', 'stage-01-concept-generation', 'Conceptualization', 
'Selecting the Creality Ender-3 Pro modular FDM 3D printer as the standardized technical training unit.',
'Initiated to address the lack of practical additive manufacturing training equipment in technical institutions. Selected the open-architecture Creality Ender-3 Pro (220×220×250 mm) for its 40×40 Y-axis stability, MeanWell 350W PSU, and transparent serviceability.',
'Identifying an affordable, serviceable FDM platform with high instructional visibility and wide spare-part availability.',
'Evaluated entry and mid-tier Cartesian printers, standardizing on the Creality Ender-3 Pro with V4.2.2 32-bit controller and magnetic C-MAG build plate.',
'Established formal engineering requirements specification (ERS) and Ender-3 Pro training roadmap.', 'assets/images/development/stage-01.jpg', 1),

(2, 2, 'Stage 02: Kinematic & Structural CAD Engineering', 'stage-02-cad-engineering', 'Design & Simulation', 
'Complete 3D parametric modeling of structural frame, motion assemblies, and extrusion brackets in SolidWorks/Fusion 360.',
'Developed full digital assembly with over 180 individual components. Conducted finite element analysis (FEA) on gantry brackets to prevent deflection under high-speed toolpath accelerations.',
'Eliminating cantilever flex on the X-axis gantry while maintaining minimal moving mass for high responsiveness.',
'Integrated dual Z-axis lead screws coupled to synchronized NEMA 17 steppers and designed modular 3D-printed PETG bracket mounts with internal ribbing.',
'Generated verified digital master assembly, Bill of Materials (BOM), and 2D engineering fabrication drawings.', 'assets/images/development/stage-02.jpg', 2),

(3, 3, 'Stage 03: Component Selection & BOM Procurement', 'stage-03-component-procurement', 'Procurement & QA', 
'Rigorous selection of aerospace-grade aluminum extrusions, precision ground lead screws, genuine MeanWell PSU, and 32-bit controller.',
'Procured 2020 and 2040 V-Slot aluminum extrusions, POM V-wheels with ABEC-5 bearings, NEMA 17 high-torque steppers, TMC2209 silent drivers, and custom CNC milled aluminum bed plate.',
'Ensuring dimensional tolerance uniformity on V-slot profiles and verifying electrical ripple ratings on power conversion components.',
'Conducted bench testing on power supplies and motor inductance measurements prior to mechanical assembly integration.',
'Complete verified component inventory with 100% QA pass rate.', 'assets/images/development/stage-03.jpg', 3),

(4, 4, 'Stage 04: Frame Fabrication & Mechanical Alignment', 'stage-04-frame-fabrication', 'Mechanical Assembly', 
'Precision cutting, tapping, and orthogonal assembly of the heavy-duty aluminum extrusion chassis.',
'Assembled base frame and vertical gantry towers using precision cast aluminum 90° corner brackets, steel T-nuts, and M5 high-tensile button head screws. Verified perpendicularity using precision engineer squares.',
'Achieving exact 90.0° orthogonality across X, Y, and Z planes to eliminate trapezoidal geometric distortion during printing.',
'Utilized precision machinist granite square reference tables and torque-calibrated tightening sequences to ensure structural squareness within ±0.05°.',
'Rigid, vibration-damped structural chassis with zero mechanical play.', 'assets/images/development/stage-04.jpg', 4),

(5, 5, 'Stage 05: Linear Motion & Gantry Integration', 'stage-05-linear-motion-gantry', 'Motion Assembly', 
'Installation of GT2 timing belts, smooth idler pulleys, eccentric spacer nuts, and dual Z lead screws.',
'Mounted V-slot POM wheel assemblies onto X carriage, Y bed plate, and dual Z gantry plates. Tuned eccentric nuts to eliminate carriage wobble while ensuring smooth, binding-free glide along extrusion tracks.',
'Balancing V-wheel pre-load tension: loose wheels cause gantry wobble, while over-tight wheels develop flat spots.',
'Tuned eccentric spacers using rotational tactile resistance checks and tensioned GT2 fiberglass-reinforced belts to 80 Hz resonant frequency.',
'Smooth, low-friction linear travel along all three orthogonal Cartesian axes.', 'assets/images/development/stage-05.jpg', 5),

(6, 6, 'Stage 06: Extruder & Hotend System Assembly', 'stage-06-extruder-hotend-assembly', 'Extrusion Integration', 
'Integration of dual-gear direct drive extruder, all-metal hotend, 40W ceramic cartridge heater, and part cooling duct.',
'Assembled extruder motor, dual hardened steel hobbed gears, V6 heat sink, bi-metallic heat break, brass heater block, and custom CFD-optimized part cooling blower duct.',
'Minimizing total toolhead moving mass to allow high printing acceleration without inducing frame resonance.',
'Employed a compact high-torque pancake stepper motor with 3:1 planetary gearing to minimize carriage weight.',
'High-precision extrusion toolhead capable of processing both rigid (PLA/ABS) and flexible (TPU) filaments.', 'assets/images/development/stage-06.jpg', 6),

(7, 7, 'Stage 07: Electrical Wiring & Safety Harnessing', 'stage-07-electrical-wiring-safety', 'Electrical Systems', 
'Routing high-current power cables, stepper signals, sensor lines, and implementing safety grounding.',
'Wired MeanWell 24V PSU, 32-bit control board, mechanical endstops, thermistors, and heaters. Crimped all wire terminations with insulated bootlace ferrules. Bundled wiring into protective spiral wrap and flexible drag chains.',
'Preventing electrical noise interference from high-current PWM heater lines coupling into sensitive low-voltage thermistor signals.',
'Implemented physical spatial separation between high-power AC/DC lines and signal cables, and star-grounded all metal chassis elements.',
'Clean, robust, industrial-grade wiring loom meeting technical safety codes.', 'assets/images/development/stage-07.jpg', 7),

(8, 8, 'Stage 08: Firmware Compilation & Kinematic Configuration', 'stage-08-firmware-configuration', 'Embedded Software', 
'Configured and compiled open-source Marlin 2.1.x firmware with custom kinematic parameters and thermal protections.',
'Defined motherboard hardware pins, enabled TMC2209 UART serial mode, tuned microstepping interpolation (1/256), enabled junction deviation, S-Curve acceleration, and activated multi-stage Thermal Runaway Protection.',
'Preventing firmware bugs and ensuring instant emergency shutdown if temperature sensors disconnect or malfunction.',
'Conducted simulated thermistor disconnect fault injections in software to verify automatic 5-second shutdown interlock.',
'Rock-solid firmware binary flashed onto 32-bit controller.', 'assets/images/development/stage-08.jpg', 8),

(9, 9, 'Stage 09: PID Tuning & Thermal System Calibration', 'stage-09-pid-thermal-calibration', 'Thermal Calibration', 
'Running automated Proportional-Integral-Derivative (PID) autotune cycles on both hotend and heated bed.',
'Executed $M303$ automated PID calibration across hotend ($210^\circ\text{C}$ and $245^\circ\text{C}$) and heated bed ($60^\circ\text{C}$ and $90^\circ\text{C}$) with part cooling fan active at 100% to simulate real-world thermal load.',
'Eliminating temperature overshoot and oscillation that cause inconsistent extrusion width and layer banding.',
'Calculated optimal Kp, Ki, and Kd coefficients and stored them directly into non-volatile EEPROM ($M500$).',
'Stable temperature control within $\pm 0.3^\circ\text{C}$ of setpoint during continuous printing.', 'assets/images/development/stage-09.jpg', 9),

(10, 10, 'Stage 10: Extruder Steps & Dimensional Calibration', 'stage-10-esteps-calibration', 'Precision Calibration', 
'Calibrating extruder rotational distance (E-steps/mm) and X/Y/Z dimensional scaling factors.',
'Measured 100mm filament feed lengths with digital calipers and corrected $M92 E$ steps/mm value. Printed 20mm XYZ precision test cubes and calibrated axis scaling to ensure nominal dimensional accuracy.',
'Achieving tight engineering tolerances ($\pm 0.05\text{ mm}$) on printed mechanical assemblies.',
'Fine-tuned linear advance ($K\text{-factor} = 0.04$) to eliminate corner bulging during directional acceleration transitions.',
'Confirmed dimensional accuracy within $\pm 0.04\text{ mm}$ across 100mm test specimens.', 'assets/images/development/stage-10.jpg', 10),

(11, 11, 'Stage 11: Benchmark Printing Trials & Stress Testing', 'stage-11-benchmark-printing', 'Testing & Verification', 
'Fabricating standard 3DBenchy, overhang stress tests, stringing towers, and 48-hour continuous endurance runs.',
'Subjected printer to rigorous continuous multi-day printing cycles using PLA, PETG, and TPU materials. Evaluated bridge spans up to 60mm and unsupported overhangs up to 65°.',
'Verifying long-term thermal stability of electronics enclosure and stepper drivers during 24+ hour uninterrupted runs.',
'Logged thermal camera telemetry on stepper drivers; peak temperature stabilized at a safe $48^\circ\text{C}$ under full continuous load.',
'Flawless surface quality and 100% completion rate across all benchmark print trials.', 'assets/images/development/stage-11.jpg', 11),

(12, 12, 'Stage 12: Technical Evaluation & Curriculum Integration', 'stage-12-evaluation-curriculum', 'Evaluation', 
'Reviewing educational efficacy with technical instructors, engineering officers, and trainees.',
'Conducted structured workshop trial sessions where student trainees built assemblies, performed bed leveling, generated G-codes, and diagnosed deliberate machine faults under instructor supervision.',
'Designing clear pedagogical documentation and intuitive diagnostic charts that translate advanced engineering theory into actionable trainee learning.',
'Developed visual 19-step SOP manuals, diagnostic matrices, and digital quiz assessments.',
'Overwhelmingly positive trainee comprehension ratings and rapid skill acquisition demonstrated.', 'assets/images/development/stage-12.jpg', 12),

(13, 13, 'Stage 13: Technical Training Portal Deployment', 'stage-13-portal-deployment', 'Portal Launch', 
'Full release of the dedicated database-driven digital learning portal for institutional technical education.',
'Deployed the complete PHP 8.2+ MySQL technical training web platform with interactive training modules, component explorer, material guides, video center, troubleshooting matrix, and administrative CMS.',
'Ensuring high-speed responsive delivery across desktop, tablet, and mobile devices in workshop and classroom environments.',
'Implemented lightweight modern Tailwind CSS and Alpine.js frontend with robust MVC PHP backend architecture.',
'A permanent, comprehensive digital training and knowledge asset supporting ongoing additive manufacturing education.', 'assets/images/development/stage-13.jpg', 13);

-- 11. Videos Learning Repository
INSERT INTO videos (id, category, title, slug, description, video_source, video_url, duration_seconds, thumbnail_url, is_featured, sort_order) VALUES
(1, 'FDM Fundamentals', 'Introduction to FDM 3D Printing & Machine Anatomy', 'video-intro-fdm-anatomy', 'Comprehensive video walkthrough of FDM technology, Cartesian gantry kinematics, and component functions.', 'youtube', 'https://www.youtube.com/watch?v=vxWw9b7-bX4', 740, 'assets/images/videos/thumb-fdm-anatomy.jpg', 1, 1),
(2, 'Calibration & Setup', 'Step-by-Step Bed Leveling & Z-Offset Calibration', 'video-bed-leveling-zoffset', 'Learn how to calibrate the build plate using the standard 4-corner paper friction test and fine-tune Z-babystepping.', 'youtube', 'https://www.youtube.com/watch?v=RZRY6kun9Jg', 580, 'assets/images/videos/thumb-bed-leveling.jpg', 1, 2),
(3, 'Slicing Mastery', 'UltiMaker Cura: Essential Slicing Settings for Strong Functional Parts', 'video-cura-slicing-mastery', 'Deep dive into walls vs infill, layer heights, support overhang angles, and optimizing print orientation.', 'youtube', 'https://www.youtube.com/watch?v=6b8nUa8F-p8', 1120, 'assets/images/videos/thumb-slicing-cura.jpg', 1, 3),
(4, 'Maintenance & Care', 'Hotend Disassembly, Nozzle Cleaning & Heat Break Maintenance', 'video-hotend-maintenance', 'Practical guide to resolving clogs, executing atomic cold pulls, and hot-tightening nozzles safely at 240°C.', 'youtube', 'https://www.youtube.com/watch?v=r32s4uN0F5U', 860, 'assets/images/videos/thumb-hotend-maint.jpg', 0, 4);

-- 12. Gallery Images
INSERT INTO gallery_images (id, album_id, title, description, image_url, category, stage_tag, sort_order) VALUES
(1, NULL, 'Creality Ender-3 Pro Workshop Setup (Front View)', 'Assembled Creality Ender-3 Pro in the technical workshop with top-mounted eSUN PLA+ filament spool, glass bed, and 12864 LCD controller.', 'assets/images/gallery/workshop-ender3-front.jpg', 'Printer Fabrication', 'Setup', 1),
(2, NULL, 'Ender-3 Pro Test Print — 20mm Calibration Cube', 'Completed black PLA 20mm XYZ calibration cube printed on the Creality Ender-3 Pro to verify dimensional accuracy and layer bonding.', 'assets/images/gallery/workshop-test-cube.jpg', 'Printed Objects', 'Test Print', 2),
(3, NULL, 'Creality Ender-3 Pro 24V Power Supply & Z-Axis View', 'Side-angle view showing the 24V power supply unit, vertical Z-axis T8 lead screw, extruder feed path, and filament spool mount.', 'assets/images/gallery/workshop-ender3-side.jpg', 'Assembly & Wiring', 'Hardware', 3),
(4, NULL, 'eSUN PLA+ 1.75mm Black Filament Spool Mount', 'Top-mounted 1.75mm eSUN PLA+ Black filament spool feeding smoothly into the Creality Ender-3 Pro extruder assembly.', 'assets/images/gallery/workshop-filament-spool.jpg', 'Components', 'Filament', 4),
(5, NULL, 'SLAF Project Team — Ender-3 Pro Mechanical Frame Assembly', 'Project team members collaboratively assembling the aluminum gantry frame, Z-axis extrusions, and 24V power supply unit during the workshop session.', 'assets/images/gallery/workshop-team-assembly.jpg', 'Training Sessions', 'Team Assembly', 5),
(6, NULL, 'XYZ Calibration Cube on Ender-3 Pro Print Bed', 'Completed 20mm XYZ test calibration cube seated cleanly with its skirt on the Ender-3 Pro build plate immediately after printing.', 'assets/images/gallery/workshop-xyz-cube-bed.jpg', 'Printing Process', 'Calibration', 6);

-- 13. Downloadable Resources
INSERT INTO learning_resources (id, title, slug, category, file_type, file_size_mb, download_url, description, is_active, downloads_count) VALUES
(1, 'FDM 3D Printer Standard Operating Procedure (SOP) Checklist', 'fdm-printer-sop-checklist', 'SOP & Checklists', 'PDF', 1.85, 'assets/downloads/FDM_Printer_SOP_Checklist.pdf', 'Complete 19-step laminated workshop checklist covering pre-flight, print start, monitoring, and post-clean procedures.', 1, 245),
(2, 'Comprehensive 3D Printing Diagnostic & Troubleshooting Guide', 'troubleshooting-matrix-handbook', 'Technical Manuals', 'PDF', 4.20, 'assets/downloads/3D_Printing_Diagnostic_Handbook.pdf', 'Detailed visual reference handbook illustrating 20+ common print defects with root causes and corrective actions.', 1, 189),
(3, 'Essential G-Code Reference Quick-Sheet for Technical Trainees', 'gcode-quick-reference-sheet', 'Cheat Sheets', 'PDF', 0.95, 'assets/downloads/GCode_Quick_Reference.pdf', 'Comprehensive reference guide for standard G0-G4 motion, M104-M190 thermal, and M92-M500 EEPROM machine commands.', 1, 312);

-- 14. Quizzes & Interactive Assessment
INSERT INTO quizzes (id, title, slug, category, description, duration_mins, passing_score, is_active) VALUES
(1, 'FDM 3D Printing Fundamentals & Theory Assessment', 'fdm-fundamentals-quiz', 'Fundamentals', 'Test your knowledge on additive manufacturing principles, FDM mechanics, and material behaviors.', 15, 70, 1),
(2, 'Printer Operation, Slicing & Workshop Safety Quiz', 'operation-safety-quiz', 'Operation & Safety', 'Assess your competence in standard operating procedures, slicer optimization, and laboratory safety protocols.', 15, 75, 1);

-- Questions for Quiz 1
INSERT INTO quiz_questions (id, quiz_id, question_text, explanation, points, sort_order) VALUES
(1, 1, 'Which component maintains the thermal barrier between the hot heater block and the cold filament intake zone?', 
'The heat break (or throat) features thin metal walls and low thermal conductivity to create a steep thermal gradient, preventing filament from premature softening in the cold zone.', 10, 1),
(2, 1, 'What is the primary factor providing the highest mechanical strength in an FDM 3D printed component?', 
'Increasing perimeter wall count (shells) provides significantly greater tensile and flexural strength than simply increasing internal infill percentage.', 10, 2),
(3, 1, 'What critical temperature threshold must not be exceeded if PLA is used in warm engineering environments?', 
'PLA has a low glass transition temperature (Tg) of approximately 55°C–60°C, above which the polymer softens and loses its structural rigidity.', 10, 3),
(4, 1, 'Which infill pattern provides uniform, isotropic mechanical strength equally across all three axes (X, Y, Z)?', 
'The Gyroid infill pattern features a triply periodic minimal surface geometry that distributes mechanical stresses evenly in all directions without internal shear lines.', 10, 4),
(5, 1, 'What happens when volumetric flow rate exceeds the hotend heating capacity?', 
'When the extruder pushes filament faster than the heater cartridge can transfer thermal energy into the polymer, the plastic remains too viscous, causing extruder motor skipping and severe under-extrusion.', 10, 5);

INSERT INTO quiz_answers (id, question_id, answer_text, is_correct, sort_order) VALUES
(1, 1, 'The Heat Break (Throat)', 1, 1),
(2, 1, 'The Heater Cartridge', 0, 2),
(3, 1, 'The Part Cooling Fan', 0, 3),
(4, 1, 'The Stepper Motor Driver', 0, 4),

(5, 2, 'Increasing the number of perimeter walls (shells)', 1, 1),
(6, 2, 'Increasing print speed to 100 mm/s', 0, 2),
(7, 2, 'Using a lower nozzle temperature', 0, 3),
(8, 2, 'Disabling the heated bed', 0, 4),

(9, 3, 'Glass Transition Temperature (Tg ≈ 55°C–60°C)', 1, 1),
(10, 3, 'Melting Temperature (Tm ≈ 210°C)', 0, 2),
(11, 3, 'Room Temperature (25°C)', 0, 3),
(12, 3, 'Boiling Point of Water (100°C)', 0, 4),

(13, 4, 'Gyroid', 1, 1),
(14, 4, 'Grid', 0, 2),
(15, 4, 'Lines', 0, 3),
(16, 4, 'Concentric', 0, 4),

(17, 5, 'Under-extrusion and extruder stepper motor skipping/clicking', 1, 1),
(18, 5, 'Over-extrusion and dimensional bulging', 0, 2),
(19, 5, 'Excessive part cooling fan speed', 0, 3),
(20, 5, 'Immediate bed detachment', 0, 4);

-- Questions for Quiz 2
INSERT INTO quiz_questions (id, quiz_id, question_text, explanation, points, sort_order) VALUES
(6, 2, 'At what temperature should a nozzle replacement or tightening always be performed to prevent leakage?', 
'Hot tightening must always be conducted at ~240°C–250°C because thermal expansion differences between the aluminum heater block and brass nozzle create gaps if tightened cold.', 10, 1),
(7, 2, 'What is the primary cause of corner warping when printing large ABS components?', 
'High thermal shrinkage (~0.8%) combined with rapid cooling from ambient room drafts creates intense contraction forces that overcome bed adhesion.', 10, 2),
(8, 2, 'Why is it dangerous to cut main AC power to the printer immediately after a print finishes?', 
'Cutting power abruptly stops the hotend heat sink fan while the heater block is still at 200°C+, causing thermal heat creep to climb up into the cold end and cause a severe permanent jam.', 10, 3);

INSERT INTO quiz_answers (id, question_id, answer_text, is_correct, sort_order) VALUES
(21, 6, 'At operational hot temperature (~240°C – 250°C)', 1, 1),
(22, 6, 'At room temperature (25°C)', 0, 2),
(23, 6, 'When submerged in cold water', 0, 3),
(24, 6, 'Only when the power cord is disconnected', 0, 4),

(25, 7, 'Uneven thermal contraction stresses caused by cool ambient drafts', 1, 1),
(26, 7, 'Printing too slowly', 0, 2),
(27, 7, 'Using too many wall perimeters', 0, 3),
(28, 7, 'Setting infill density to Gyroid', 0, 4),

(29, 8, 'It stops the heat sink cooling fan, causing heat creep and cold-end jamming', 1, 1),
(30, 8, 'It burns out the stepper drivers', 0, 2),
(31, 8, 'It corrupts the slicer file on the computer', 0, 3),
(32, 8, 'It causes the heated bed to shatter', 0, 4);

-- 15. A-Z Glossary Terms
INSERT INTO glossary_terms (id, term, slug, letter, short_definition, detailed_explanation, category, related_terms) VALUES
(1, 'Additive Manufacturing', 'additive-manufacturing', 'A', 'Process of joining materials to make parts from 3D model data, usually layer upon layer.', 
'The standardized industrial term for technologies that build 3D objects by adding layer-upon-layer of material, whether the material is plastic liquid, filament, powder, or metal wire.', 'Fundamentals', '3D Printing, Subtractive Manufacturing, Rapid Prototyping'),

(2, 'Bed Adhesion', 'bed-adhesion', 'B', 'The ability of the first extruded layer of molten plastic to bond securely to the build platform.', 
'Crucial for print success. Without sufficient bed adhesion, thermal contraction forces cause the part to warp, detach, and collide with the moving nozzle.', 'Operation', 'Warping, Brim, Raft, PEI Sheet'),

(3, 'Brim', 'brim', 'B', 'Single-layer concentric rings extending outwards from the base of the part to increase contact area.', 
'A slicing feature that adds a wide skirt directly attached to the edges of the part, multiplying bed surface contact area to prevent corner warping.', 'Slicing', 'Raft, Skirt, Warping'),

(4, 'CAD (Computer-Aided Design)', 'computer-aided-design', 'C', 'Software utilized by engineers to generate precise 2D and 3D parametric geometric models.', 
'Digital modeling software such as SolidWorks, Autodesk Fusion 360, or FreeCAD used to create mathematically defined boundary representations of engineering components.', 'Design', 'STL, 3MF, Mesh'),

(5, 'Extruder', 'extruder', 'E', 'The mechanical drive mechanism responsible for pushing and retracting filament into the hotend.', 
'Consists of a stepper motor, hobbed drive gears, and an idler tensioner. Categorized as either Direct Drive (mounted on toolhead) or Bowden (remote mounted).', 'Components', 'Hotend, Stepper Motor, Direct Drive'),

(6, 'FDM (Fused Deposition Modeling)', 'fused-deposition-modeling', 'F', 'Additive manufacturing technology that extrudes heated thermoplastic filament layer by layer.', 
'An extrusion-based 3D printing technology patented by S. Scott Crump in 1989. Also designated FFF (Fused Filament Fabrication) in open-source engineering standards.', 'Fundamentals', 'Additive Manufacturing, Thermoplastic, Extrusion'),

(7, 'G-Code', 'g-code', 'G', 'The standard numerical control programming language used to instruct CNC machines and 3D printers.', 
'Human-readable plain text machine instructions specifying coordinates (G0/G1 X Y Z E), feed rates (F), temperatures (M104/M140), and fan speeds (M106).', 'Software', 'Slicer, Firmware, Marlin'),

(8, 'Hotend', 'hotend', 'H', 'The high-temperature assembly that melts solid filament and forces it through a calibrated nozzle.', 
'Comprises a cold heat sink, heat break, heater block with embedded ceramic heating element, thermistor sensor, and nozzle orifice.', 'Components', 'Extruder, Nozzle, Heat Break'),

(9, 'Infill', 'infill', 'I', 'The internal geometric lattice structure printed inside the solid outer perimeters of a 3D part.', 
'Allows engineers to optimize strength-to-weight ratios and print duration by adjusting internal volume density (0% to 100%) and pattern geometry (Gyroid, Honeycomb, Grid).', 'Slicing', 'Gyroid, Perimeters, Density'),

(10, 'Layer Height', 'layer-height', 'L', 'The vertical thickness of each individual slice of extruded plastic deposited along the Z-axis.', 
'Determines vertical surface resolution. Standard 0.4mm nozzles typically operate between 0.12mm (fine detail) and 0.28mm (fast roughing).', 'Slicing', 'Resolution, Nozzle Diameter, Z-Axis'),

(11, 'Nozzle', 'nozzle', 'N', 'The precision machined orifice at the tip of the hotend through which molten polymer is extruded.', 
'Commonly manufactured from brass (high thermal conductivity), hardened steel (abrasive filaments), or plated copper. Standard diameter is 0.4mm.', 'Components', 'Hotend, Extrusion Width, Brass'),

(12, 'PID Tuning', 'pid-tuning', 'P', 'Algorithmic calibration of Proportional, Integral, and Derivative coefficients for temperature stability.', 
'A control loop feedback mechanism used in 3D printer firmware to maintain target hotend and bed temperatures within ±0.3°C under varying convective cooling loads.', 'Calibration', 'M303, Thermistor, Heater Cartridge'),

(13, 'Retraction', 'retraction', 'R', 'The brief pulling back of filament by the extruder motor during non-extrusion travel moves.', 
'Relieves hydraulic pressure inside the molten hotend chamber to prevent melted plastic from drooling or stringing between separate printed features.', 'Slicing', 'Stringing, Extruder, Direct Drive'),

(14, 'STL (Stereolithography)', 'stl-file-format', 'S', 'The standard triangular facet mesh file format utilized by 3D slicers.', 
'Represents 3D surface geometry using an unstructured triangulated mesh of Cartesian coordinates and surface unit normal vectors.', 'Software', 'CAD, 3MF, Slicer'),

(15, 'Thermal Runaway Protection', 'thermal-runaway-protection', 'T', 'A critical safety firmware feature that halts power if temperature sensors fail to detect expected heating.', 
'Prevents electrical fire hazards. If a thermistor falls out of the heater block or shorts, the firmware immediately detects the decoupling and shuts off power.', 'Safety', 'Marlin, Firmware, Thermistor'),

(16, 'Warping', 'warping', 'W', 'Dimensional distortion where lower corners of a print shrink and lift off the build platform.', 
'Caused by thermal contraction as higher layers cool and shrink, pulling upwards against the bonded base layers.', 'Troubleshooting', 'Bed Adhesion, Heated Bed, Brim');

-- 16. FAQs Database
INSERT INTO faqs (id, category, question, answer, sort_order, is_published) VALUES
(1, 'General & FDM', 'What are the main advantages of FDM 3D printing compared to resin (SLA) printing for technical training?', 
'<p>FDM printing is the premier choice for mechanical and technical engineering training because:</p>
<ul>
    <li><strong>Mechanical Durability:</strong> FDM uses genuine engineering thermoplastics (PLA, PETG, ABS, Nylon, TPU) capable of withstanding functional mechanical loads, impact, and chemical exposure.</li>
    <li><strong>Safety & Usability:</strong> Unlike SLA resin, FDM requires no hazardous liquid chemicals, toxic fumes, or isopropyl alcohol solvent wash baths.</li>
    <li><strong>Transparent Mechanics:</strong> The exposed kinematic gantry, steppers, belts, and electronics provide immediate pedagogical insights into automation and machine design.</li>
</ul>', 1, 1),

(2, 'Operation & Calibration', 'How often should the 3D printer bed be leveled, and how do I know it is calibrated correctly?', 
'<p>Bed leveling should be checked whenever the printer is physically relocated, after scraping off stubborn prints, or if the first layer shows uneven line thickness. A properly leveled bed displays consistent, flattened bead lines (approx. 120%–150% of nozzle width) that fuse together seamlessly without gaps or nozzle gouging.</p>', 2, 1),

(3, 'Materials & Storage', 'Why do PLA and PETG filaments become brittle and pop during printing?', 
'<p>Both polymers are <strong>hygroscopic</strong>, meaning they actively absorb ambient water vapor from the atmosphere. When wet filament enters the 200°C+ hotend, moisture flash-boils into steam bubbles, causing microscopic voids, popping noises, severe stringing, and weak inter-layer bonding. Always store filament in dry boxes with desiccant and dry in a filament oven before critical prints.</p>', 3, 1),

(4, 'Slicing & Engineering', 'When should I increase infill percentage versus adding more perimeter walls for part strength?', 
'<p>In engineering FDM parts, <strong>perimeter walls provide over 75% of overall tensile and bending strength</strong>. For load-bearing parts, increasing wall perimeters to 4–6 layers (1.6mm–2.4mm) with 25%–35% Gyroid infill yields far higher strength and stiffness than printing 80% infill with only 2 perimeter walls.</p>', 4, 1),

(5, 'Safety & Maintenance', 'What standard safety precautions must be followed on the Creality Ender-3 Pro?', 
'<p>Key protocols include: Never touching the MK8 hotend (up to 255°C) or heated bed (up to 110°C) during operation; confirming the MeanWell PSU AC switch is set to 230V; ensuring Marlin Thermal Runaway Protection is active; ventilating ABS prints; and keeping the C-MAG plate under 85°C while cleaning with 99% IPA when powered down.</p>', 5, 1);

SET FOREIGN_KEY_CHECKS = 1;
