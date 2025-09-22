
SET @cat_elec   = (SELECT category_id FROM categories WHERE name='Electronics' LIMIT 1);
SET @cat_books  = (SELECT category_id FROM categories WHERE name='Books'       LIMIT 1);
SET @cat_supply = (SELECT category_id FROM categories WHERE name='Supply'      LIMIT 1);
SET @cat_swim   = (SELECT category_id FROM categories WHERE name='Swim'        LIMIT 1);
SELECT @cat_elec AS elec, @cat_books AS books, @cat_supply AS supply, @cat_swim AS swim;
INSERT INTO products (name, description, price, stock, category_id) VALUES

('Smartphone',          '6.5" display, 128GB storage',         399.99, 25, @cat_elec),
('Laptop',              '14-inch, 16GB RAM, 512GB SSD',         999.00, 12, @cat_elec),
('Wireless Earbuds',    'Noise cancelling Bluetooth buds',       79.90, 60, @cat_elec),
('Smart TV 55"',        'Ultra HD HDR, streaming apps',         549.00, 10, @cat_elec),
('Gaming Mouse',        'RGB, 8 buttons, 16K DPI',               39.99, 80, @cat_elec),
('Mechanical Keyboard', 'Blue switches, backlit',                59.99, 40, @cat_elec),
('Portable SSD 1TB',    'USB-C, 1TB external drive',            109.00, 35, @cat_elec),
('Action Camera',       'Waterproof, image stabilization',      129.00, 22, @cat_elec),
('Smartwatch',          'Fitness + notifications',               89.00, 30, @cat_elec),
('USB-C Charger',       'Fast charging adapter',                 29.50,100, @cat_elec),
('SQL for Beginners',       'Step-by-step SQL guide',            19.99, 50, @cat_books),
('Learning Python',         'Intro to Python programming',       34.90, 40, @cat_books),
('Clean Code',              'Writing maintainable software',     32.00, 25, @cat_books),
('Algorithms Illustrated',  'Visual data structures',            27.50, 30, @cat_books),
('Web Dev with JS',         'Modern frontend basics',            24.00, 45, @cat_books),
('Docker in Practice',      'Containers & workflows',            31.00, 20, @cat_books),
('Git Essentials',          'Version control handbook',          18.00, 60, @cat_books),
('Linux Pocket Guide',      'Everyday commands',                 16.50, 55, @cat_books),
('Data Analysis with SQL',  'Queries & analytics',               28.00, 35, @cat_books),
('Systems Design Notes',    'Scalable systems concepts',         29.99, 28, @cat_books),
('A4 Notebook',             '200 pages, ruled',                   3.20,120, @cat_supply),
('Ballpoint Pens (10pk)',   'Blue ink',                           2.80,150, @cat_supply),
('Highlighters (6pk)',      'Assorted colors',                    4.50, 90, @cat_supply),
('Stapler',                 'Standard size',                      5.90, 40, @cat_supply),
('Paper Clips (100)',       'Metal clips',                        1.20,200, @cat_supply),
('Desk Organizer',          'Multi-compartment',                  8.50, 35, @cat_supply),
('Sticky Notes (12pk)',     '3x3 in.',                            6.00,110, @cat_supply),
('Printer Paper (500)',     '80 gsm',                             6.90, 70, @cat_supply),
('Whiteboard Markers',      'Low-odor (4pk)',                     3.80, 85, @cat_supply),
('USB Flash 32GB',          'Portable storage',                   6.50, 60, @cat_supply),
('Swim Goggles',            'Anti-fog UV protection',            12.90, 50, @cat_swim),
('Swim Cap',                'Silicone, adult size',               7.50, 70, @cat_swim),
('Men''s Swimsuit',         'Chlorine-resistant',                19.90, 35, @cat_swim),
('Women''s Swimsuit',       'One-piece training',                24.90, 30, @cat_swim),
('Kickboard',               'Training aid',                      14.00, 25, @cat_swim),
('Pull Buoy',               'Upper-body training',               11.00, 20, @cat_swim),
('Swim Fins',               'Short-blade',                       29.00, 18, @cat_swim),
('Microfiber Towel',        'Quick-dry',                         10.50, 45, @cat_swim),
('Mesh Gear Bag',           'Wet kit bag',                        9.90, 32, @cat_swim),
('Waterproof Earplugs',     'Re-usable pair',                     5.00, 80, @cat_swim);
