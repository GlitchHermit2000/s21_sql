COMMENT ON TABLE person_discounts IS 'Table for storing personal discounts for customers in specific pizzerias';
COMMENT ON COLUMN person_discounts.id IS 'Primary key for the discounts table';
COMMENT ON COLUMN person_discounts.person_id IS 'Customer ID (foreign key to person table)';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Pizzeria ID (foreign key to pizzeria table)';
COMMENT ON COLUMN person_discounts.discount IS 'Personal discount percentage (0-100), calculated based on order history';