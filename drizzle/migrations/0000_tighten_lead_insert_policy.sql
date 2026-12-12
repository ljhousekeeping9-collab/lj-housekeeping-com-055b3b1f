DROP POLICY IF EXISTS "Anyone can submit a lead" ON public.leads;
CREATE POLICY "Anyone can submit a valid lead" ON public.leads
FOR INSERT TO anon, authenticated
WITH CHECK (
  status = 'New'::lead_status
  AND char_length(btrim(full_name)) BETWEEN 1 AND 120
  AND char_length(btrim(phone)) BETWEEN 7 AND 30
  AND char_length(email) BETWEEN 3 AND 255 AND email LIKE '%@%'
  AND char_length(btrim(property_address)) BETWEEN 1 AND 300
  AND char_length(btrim(property_type)) BETWEEN 1 AND 80
  AND char_length(btrim(service_requested)) BETWEEN 1 AND 120
  AND (additional_details IS NULL OR char_length(additional_details) <= 3000)
  AND created_at > now() - interval '5 minutes'
  AND updated_at > now() - interval '5 minutes'
);