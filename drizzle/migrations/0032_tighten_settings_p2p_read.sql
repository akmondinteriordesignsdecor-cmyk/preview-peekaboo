DROP POLICY IF EXISTS "read settings" ON public.settings;
CREATE POLICY "read settings" ON public.settings FOR SELECT TO authenticated USING (auth.uid() IS NOT NULL);
REVOKE SELECT ON public.settings FROM anon;
DROP POLICY IF EXISTS "read open listings" ON public.p2p_listings;
CREATE POLICY "read open listings" ON public.p2p_listings FOR SELECT TO authenticated
USING (status = 'open' OR user_id = auth.uid() OR public.has_role(auth.uid(), 'admin'));