ALTER TABLE installment_plans
  MODIFY COLUMN term_months TINYINT(4) NOT NULL
  CHECK (term_months IN (1, 3, 6, 9, 12));
