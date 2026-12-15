
-- Migration: 003_add_employee_department_fk.sql

-- Step 1: Add department_id to employees
ALTER TABLE public.employees
ADD COLUMN IF NOT EXISTS department_id BIGINT;

-- Step 2: Add foreign key constraint
ALTER TABLE public.employees
ADD CONSTRAINT fk_employees_departments
FOREIGN KEY (department_id)
REFERENCES public.departments(department_id)
ON UPDATE CASCADE
ON DELETE RESTRICT;

-- Step 3: Create index
CREATE INDEX IF NOT EXISTS idx_employees_department_id
ON public.employees(department_id);
