-- 問1

main = putStrLn "Hello, Haskell!"

-- 問2

main = do
  putStrLn "1行目です"
  putStrLn "2行目です"

-- 問3

main = do
  putStrLn "パスワードを入力してください: "
  inputPass <- getLine

  if inputPass == "Haskell+2681042"
    then
      putStrLn "ログイン成功！"
    else
      putStrLn "パスワードが違います"

-- 問4

main = do
  putStrLn "あなたの年齢は？"
  ageString <- getLine
  let age = read ageString :: Int

  if age >= 20
    then
      putStrLn "あなたは大人です"
    else
      return ()
