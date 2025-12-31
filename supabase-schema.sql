-- Create blocks table
CREATE TABLE IF NOT EXISTS blocks (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  type TEXT NOT NULL CHECK (type IN ('human', 'ai')),
  content TEXT NOT NULL,
  "order" INTEGER NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE blocks ENABLE ROW LEVEL SECURITY;

-- Create policy: users can only see their own blocks
-- For now, allow all reads/writes (can be restricted with auth later)
CREATE POLICY "Allow all operations" ON blocks
  FOR ALL
  USING (true)
  WITH CHECK (true);

-- Create index for ordering
CREATE INDEX IF NOT EXISTS idx_blocks_order ON blocks ("order");

-- Create index for type filtering
CREATE INDEX IF NOT EXISTS idx_blocks_type ON blocks (type);

