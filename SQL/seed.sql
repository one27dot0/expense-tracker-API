INSERT INTO categories (name) VALUES ('Food');
INSERT INTO categories (name) VALUES ('Transport');
INSERT INTO categories (name) VALUES ('Bills');
INSERT INTO categories (name) VALUES ('Shopping');
INSERT INTO categories (name) VALUES ('Entertainment');
INSERT INTO categories (name) VALUES ('Health');
INSERT INTO categories (name) VALUES ('Others');


-- SELECT 
--     categories.name,
--     expenses.amount,
--     expenses.date
-- FROM expenses
-- INNER JOIN categories
-- ON expenses.category_id = categories.id;

INSERT INTO expenses (category_id, amount, date, note) VALUES
    ((SELECT id FROM categories WHERE name = 'Shopping'), 4500.00,  '2026-09-01', 'Groceries and household staples'),
    ((SELECT id FROM categories WHERE name = 'Transport'), 1800.00,  '2026-09-03', 'Local transit fare'),
    ((SELECT id FROM categories WHERE name = 'Food'), 6500.00,  '2026-09-05', 'Lunch with study partner'),
    ((SELECT id FROM categories WHERE name = 'Bills'), 12000.00, '2026-09-08', 'Mobile data bundle top-up'),
    ((SELECT id FROM categories WHERE name = 'Food'), 3200.00,  '2026-09-11', 'Coffee and snacks while coding'),
    ((SELECT id FROM categories WHERE name = 'Bills'), 15000.00, '2026-09-14', 'Electricity unit recharge'),
    ((SELECT id FROM categories WHERE name = 'Food'), 5400.00,  '2026-09-25', 'Fresh vegetables and fruit'),
    ((SELECT id FROM categories WHERE name = 'Transport'), 2500.00,  '2026-09-25', 'Ride-hailing trip across town'),
    ((SELECT id FROM categories WHERE name = 'Health'), 8900.00,  '2026-09-25', 'Pharmacy and basic vitamins'),
    ((SELECT id FROM categories WHERE name = 'Food'), 4200.00,  '2026-09-25', 'Evening takeout dinner'),
    ((SELECT id FROM categories WHERE name = 'Bills'), 22000.00, '2026-09-28', 'Monthly internet subscription'),
    ((SELECT id FROM categories WHERE name = 'Others'), 3100.00,  '2026-10-01', 'Printing and stationery'),
    ((SELECT id FROM categories WHERE name = 'Shopping'), 7600.00,  '2026-10-01', 'Weekend market food run'),
    ((SELECT id FROM categories WHERE name = 'Transport'), 1950.00,  '2026-10-07', 'Bus fare to campus/office'),
    ((SELECT id FROM categories WHERE name = 'Others'), 11000.00, '2026-10-10', 'Hardware components for prototyping'),
    ((SELECT id FROM categories WHERE name = 'Food'), 4800.00,  '2026-10-13', 'Shawarma and drinks'),
    ((SELECT id FROM categories WHERE name = 'Others'), 6200.00,  '2026-10-16', 'Laundry and pressing'),
    ((SELECT id FROM categories WHERE name = 'Bills'), 16500.00, '2026-10-19', 'Power/inverter fuel top-up'),
    ((SELECT id FROM categories WHERE name = 'Food'), 3750.00,  '2026-10-22', 'Breakfast and pastries'),
    ((SELECT id FROM categories WHERE name = 'Bills'), 9400.00,  '2026-10-25', 'Cloud/domain or dev tool renewal'),
    ((SELECT id FROM categories WHERE name = 'Transport'), 2800.00,  '2026-10-31', 'Inter-district commute'),
    ((SELECT id FROM categories WHERE name = 'Bills'), 8300.00,  '2026-10-31', 'Pantry restock at end of October'),
    ((SELECT id FROM categories WHERE name = 'Food'), 5100.00,  '2026-11-03', 'Noodles, eggs, and pantry items'),
    ((SELECT id FROM categories WHERE name = 'Food'), 3400.00,  '2026-11-06', 'Afternoon snack and juice'),
    ((SELECT id FROM categories WHERE name = 'Bills'), 14000.00, '2026-11-09', 'Utility bill payment'),
    ((SELECT id FROM categories WHERE name = 'Transport'), 2300.00,  '2026-11-11', 'Short bike/cab trip'),
    ((SELECT id FROM categories WHERE name = 'Food'), 7200.00,  '2026-11-13', 'Dinner out with friends'),
    ((SELECT id FROM categories WHERE name = 'Shopping'), 4600.00,  '2026-11-15', 'Cooking oil and spices'),
    ((SELECT id FROM categories WHERE name = 'Others'), 9800.00,  '2026-11-17', 'Notebook, cables, and desk accessories'),
    ((SELECT id FROM categories WHERE name = 'Shopping'), 5900.00,  '2026-11-18', 'Mid-week groceries and water');


