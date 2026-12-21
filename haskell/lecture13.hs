-- class Functor f where fmap :: (a -> b) -> f a -> f b

-- class (Functor f) => Applicative f where
--   pure :: a -> f a
--   (<*>) :: f (a -> b) -> f a -> f b

-- (>>=) :: (Monad m) => m a -> (a -> m b) -> m b
-- これがやりたいこと

-- !!! 問1 !!!
-- ここからfilterまで

-- Maybeはモナド。Maybeについて、上の関数を書いてみよう
applyMaybe :: Maybe a -> (a -> Maybe b) -> Maybe b
applyMaybe Nothing _ = Nothing
applyMaybe (Just x) f = f x

-- Maybeでフィルタする

even :: Int -> Maybe Int
even x =
  if mod x 2 == 0
    then Just x
    else Nothing

greaterThanTen :: Int -> Maybe Int
greaterThanTen x =
  if x > 10
    then Just x
    else Nothing

lessThanHundred :: Int -> Maybe Int
lessThanHundred x =
  if x < 100
    then Just x
    else Nothing

filter :: Int -> Maybe Int
filter x =
  Just x
    `applyMaybe` even
    `applyMaybe` greaterThanTen
    `applyMaybe` lessThanHundred

-- モナドの型クラス

class Monad' m where
  return :: a -> m a

  (>>=) :: m a -> (a -> m b) -> m b

  (>>) :: m a -> m b -> m b
  x >> y = x >>= \_ -> y

  fail :: String -> m a
  fail msg = error msg

-- !!! 問2 !!!
-- Maybe (Maybe') にモナドを実装してみよう

data Maybe' a = Nothing' | Just' a

instance Monad Maybe' where
  return = Just'
  (>>=) Nothing' _ = Nothing'
  (>>=) (Just' x) f = f x
  fail = Nothing'

-- モナド流の書き方

filter' :: Int -> Maybe Int
filter' x =
  return x
    >>= even
    >>= greaterThanTen
    >>= lessThanHundred

-- do記法

filterDo :: Int -> Maybe Int
filterDo x = do
  y <- even x
  z <- greaterThanTen y
  lessThanHundred z

-- バインド演算子に書き下すと

filterDo' :: Int -> Maybe Int
filterDo' x =
  even x
    >>= \y ->
      greaterThanTen y
        >>= \z ->
          lessThanHundred z

-- モナドを使わないとどうなるか

filterNoMonad :: Int -> Maybe Int
filterNoMonad x =
  case even x of
    Nothing -> Nothing
    Just y ->
      case greaterThanTen y of
        Nothing -> Nothing
        Just z ->
          case lessThanHundred z of
            Nothing -> Nothing
            Just w -> Just w

-- IOモナドで使っていたdo記法をおさらい

printName :: IO ()
printName = do
  putStrLn "名前を入力してください: "
  name <- getLine
  putStrLn ("こんにちは、" ++ name ++ "さん！")

-- 書き下すと

printName' :: IO ()
printName' =
  putStrLn "名前を入力してください: "
    >> getLine
    >>= \name ->
      putStrLn ("こんにちは、" ++ name ++ "さん！")

-- <- (バインディング) は、モナドの中で値を取り出す

-- >> は前の関数の返り値を投げ捨てる (Then)
-- 文脈"だけ"を残すので、結果を使わないときに便利
(>>) :: m a -> m b -> m b
x >> y = x >>= \_ -> y

-- Thenを使わなかったときの丁寧な書き方
printNameWoThen :: IO ()
printNameWoThen = do
  _ <- putStrLn "名前を入力してください: "
  name <- getLine
  _ <- putStrLn ("こんにちは、" ++ name ++ "さん！")

printNameWoThen' :: IO ()
printNameWoThen' =
  putStrLn "名前を入力してください: "
    -- ここが省略できる！doで _ <- を書かないのと同じこと
    >>= \_ ->
      getLine
        >>= \name ->
          putStrLn ("こんにちは、" ++ name ++ "さん！")

-- do記法パターンマッチと失敗 (先輩のスライドより)

-- 圏論 基本のキ (手書き資料)

-- !!! 問3 !!!
-- 圏論的なモナドの型クラスを実装してみよう
-- ① fmapとjoinを使って、(>>=)を実装する
-- ② Maybeのjoinを実装する
-- ③ (余力があれば！) >>=を使ってfmapとjoinを実装する
--    (授業の最後で先生が言っていた、Haskell的なモナドと圏論的なモナドが同値だ、ということを示す一部)

class (Functor f) => CatMonad m where
  return :: a -> m a
  join :: m (m a) -> m a
  (>>=) :: m a -> (a -> m b) -> m b
  (>>=) = join . fmap

instance CatMonad Maybe where
  return x = Just' x
  join Nothing = Nothing
  join (Just Nothing) = Nothing
  join (Just (Just x)) = Just x

class (CatMonad m) => InvMonad m where
  fmap :: (a -> b) -> m a -> m b
  fmap f x = x >>= (return . f)
  join :: m (m a) -> m a
  join x = x >>= id
