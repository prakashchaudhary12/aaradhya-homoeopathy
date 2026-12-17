-- Register the two clinic doctors with their supplied contact details.
-- Run once in Supabase SQL Editor.
-- This updates doctor directory records only; it does NOT create Auth login users
-- or set/change any doctor passwords.

alter table public.doctors
  add column if not exists email text;

update public.doctors
set
  full_name = 'Dr. Reshma Singh',
  phone = '9473854481',
  email = 'rhreshma@gmail.com',
  qualification = 'MD (Hom) Kolkata',
  active = true
where doctor_code = 'reshma';

update public.doctors
set
  full_name = 'Dr. O.P. Singh',
  phone = '7839318990',
  email = 'dr.opsingh10@gmail.com',
  qualification = 'MD (Hom) Kolkata',
  active = true
where doctor_code = 'op';

-- Verify both rows were updated.
select doctor_code, full_name, phone, email, qualification, active
from public.doctors
where doctor_code in ('reshma', 'op')
order by doctor_code;
