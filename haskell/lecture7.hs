data Point = Point Float Float deriving (Show)

data Shape
  = Circle Point Float
  | Rectangle Point Point
  deriving (Show)

-- 問1

area :: Shape -> Float
area (Circle _ r) = pi * r * r
area (Rectangle (Point x1 y1) (Point x2 y2)) = abs (x2 - x1) * abs (y2 - y1)

-- 問2

nudge :: Shape -> Float -> Float -> Shape
nudge (Circle (Point x y) r) dx dy = Circle (Point (x + dx) (y + dy)) r
nudge (Rectangle (Point x1 y1) (Point x2 y2)) dx dy = Rectangle (Point (x1 + dx) (y1 + dy)) (Point (x2 + dx) (y2 + dy))

-- 問3

data Vector a = Vector a a a deriving (Show)

vplus :: (Num a) => Vector a -> Vector a -> Vector a
vplus (Vector x1 y1 z1) (Vector x2 y2 z2) = Vector (x1 + x2) (y1 + y2) (z1 + z2)

dotProd :: (Num a) => Vector a -> Vector a -> a
dotProd (Vector x1 y1 z1) (Vector x2 y2 z2) = x1 * x2 + y1 * y2 + z1 * z2

vmult :: (Num a) => Vector a -> a -> Vector a
vmult (Vector x y z) scalar = Vector (x * scalar) (y * scalar) (z * scalar)

-- 問4

data Interval = Interval Int Int deriving (Show)

(+!) :: Interval -> Interval -> Interval
(Interval a_l a_u) +! (Interval b_l b_u) = Interval (a_l + b_l) (a_u + b_u)

(-!) :: Interval -> Interval -> Interval
(Interval a_l a_u) -! (Interval b_l b_u) = Interval (a_l - b_u) (a_u - b_l)

-- 問5

data Interval' a = Interval' a a deriving (Show)

(+!) :: (Num a) => Interval' a -> Interval' a -> Interval' a
(Interval' a_l a_u) +! (Interval' b_l b_u) = Interval' (a_l + b_l) (a_u + b_u)

(-!) :: (Num a) => Interval' a -> Interval' a -> Interval' a
(Interval' a_l a_u) -! (Interval' b_l b_u) = Interval' (a_l - b_u) (a_u - b_l)
