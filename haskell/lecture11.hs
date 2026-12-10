import GHC.Internal.Functor.ZipList (ZipList (ZipList), getZipList)

-- 問1

data Maybe_ a = Nothing_ | Just_ a

instance Functor Maybe_ where
  fmap :: (a -> b) -> Maybe_ a -> Maybe_ b
  fmap f (Just_ x) = Just_ (f x)
  fmap _ Nothing_ = Nothing_

-- 問2

tmp :: [Int]
tmp = getZipList $ (-) <$> ZipList [12, 12, 12] <*> ZipList [3, 4, 5]

-- 問3

tmp2 :: (Fractional a) => [a]
tmp2 = [(+) 2, (-) 3, (*) 4, (/) 5] <*> [6, 7, 8, 9, 10]

-- 問4

-- アプリカティブ・ファンクターならばファンクター が真
