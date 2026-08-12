CREATE POLICY "Allow public read access" ON locations
FOR SELECT
USING (true);