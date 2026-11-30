import Data.Map qualified as Map

-- 問1

type Name = String

type PhoneNumber = String

type PhoneBook = [(Name, PhoneNumber)]

inPhoneBook :: Name -> PhoneNumber -> PhoneBook -> Bool
inPhoneBook = error "unimplemented"

-- 問2

data LockerState = Taken | Free deriving (Show, Eq)

type Code = String

type LockerMap = Map.Map Int (LockerState, Code)

lockers :: LockerMap
lockers =
  Map.fromList
    [ (100, (Taken, "ZD39I")),
      (101, (Free, "JAH3I")),
      (103, (Free, "IQSA9")),
      (105, (Free, "QOTSA")),
      (109, (Taken, "893JJ")),
      (110, (Taken, "99292"))
    ]

lockerLookup :: Int -> LockerMap -> Either String Code
lockerLookup number lockers =
  case Map.lookup number lockers of
    Nothing -> Left ("Locker number " ++ show number ++ " doesn't exist!")
    Just (Taken, _) -> Left ("Locker " ++ show number ++ " is already taken!")
    Just (Free, code) -> Right code

-- 問3

data Tree a
  = EmptyTree
  | Node a (Tree a) (Tree a)
  deriving (Show)

singleton :: a -> Tree a
singleton x = Node x EmptyTree EmptyTree

treeInsert :: (Ord a) => a -> Tree a -> Tree a
treeInsert x EmptyTree = singleton x
treeInsert x (Node a left right)
  | x == a = Node a left right
  | x < a = Node a (treeInsert x left) right
  | x > a = Node a left (treeInsert x right)

treeElem :: (Ord a) => a -> Tree a -> Bool
treeElem x EmptyTree = False
treeElem x (Node a left right)
  | x == a = True
  | x < a = treeElem x left
  | x > a = treeElem x right

-- 問4

instance Functor (Map.Map k) where
  fmap = Map.map
