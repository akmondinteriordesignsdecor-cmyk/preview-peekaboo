DROP POLICY IF EXISTS "Members read NFT media" ON storage.objects;
CREATE POLICY "Members read NFT media" ON storage.objects FOR SELECT TO authenticated
USING (bucket_id = 'nft-media' AND (
  public.has_role(auth.uid(), 'admin')
  OR EXISTS (SELECT 1 FROM public.nfts n WHERE n.active AND (n.image_url = storage.objects.name OR n.model_url = storage.objects.name))
));